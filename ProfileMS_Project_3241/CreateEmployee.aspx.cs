using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Net.Mail;
using System.Web.UI.WebControls;

namespace BophaKhmer
{
    public partial class CreateEmployee : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (!IsPostBack)
            {
                LoadDepartments();
                txtStartDate.Text = DateTime.Today.ToString("yyyy-MM-dd");
            }
        }

        private void LoadDepartments()
        {
            DataTable dt = DatabaseHelper.ExecuteQuery("SELECT department_name, department_code FROM departments WHERE department_status = 'Active' ORDER BY department_name");
            ddlDept.DataSource = dt;
            ddlDept.DataTextField = "department_name";
            ddlDept.DataValueField = "department_name";
            ddlDept.DataBind();
            ddlDept.Items.Insert(0, new ListItem("Select Department", ""));
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtFirstName.Text) || string.IsNullOrWhiteSpace(txtLastName.Text))
            {
                ShowAlert("First Name and Last Name are required.");
                return;
            }

            // Validate Work Email (required for Employee Login)
            string workEmail = txtWorkEmail.Text.Trim();
            if (string.IsNullOrWhiteSpace(workEmail))
            {
                ShowAlert("Work Email (Used for Employee Login) is required.");
                return;
            }

            try
            {
                MailAddress addr = new MailAddress(workEmail);
                if (!string.Equals(addr.Address, workEmail, StringComparison.OrdinalIgnoreCase))
                {
                    ShowAlert("Please enter a valid Work Email address.");
                    return;
                }
            }
            catch
            {
                ShowAlert("Please enter a valid Work Email address.");
                return;
            }

            // Validate Date of Birth (must be >= 18 years old)
            DateTime? dobValue = null;
            if (!string.IsNullOrWhiteSpace(txtDOB.Text))
            {
                if (!DateTime.TryParse(txtDOB.Text, out DateTime parsedDob))
                {
                    ShowAlert("Invalid Date of Birth format.");
                    return;
                }
                if (!ValidationHelper.IsAtLeastAge(parsedDob, 18))
                {
                    ShowAlert("Employee must be at least 18 years old.");
                    return;
                }
                dobValue = parsedDob;
            }

            // Employment validations
            if (string.IsNullOrWhiteSpace(txtPosition.Text))
            {
                ShowAlert("Position is required in the Employment tab.");
                return;
            }

            if (string.IsNullOrEmpty(ddlDept.SelectedValue))
            {
                ShowAlert("Department is required. Please assign a Department in the Employment tab.");
                return;
            }

            if (string.IsNullOrWhiteSpace(txtStartDate.Text) || !DateTime.TryParse(txtStartDate.Text, out DateTime startDateValue))
            {
                ShowAlert("A valid Start Date is required in the Employment tab.");
                return;
            }

            DateTime? endDateValue = null;
            if (!string.IsNullOrWhiteSpace(txtEndDate.Text))
            {
                if (!DateTime.TryParse(txtEndDate.Text, out DateTime parsedEnd))
                {
                    ShowAlert("Invalid Employment End Date format.");
                    return;
                }
                if (parsedEnd.Date < startDateValue.Date)
                {
                    ShowAlert("Employment End Date cannot be earlier than Start Date.");
                    return;
                }
                endDateValue = parsedEnd;
            }

            DateTime? contractEndValue = null;
            if (!string.IsNullOrWhiteSpace(txtContractEnd.Text))
            {
                if (!DateTime.TryParse(txtContractEnd.Text, out DateTime parsedContractEnd))
                {
                    ShowAlert("Invalid Contract End Date format.");
                    return;
                }
                if (parsedContractEnd.Date < startDateValue.Date)
                {
                    ShowAlert("Contract End Date cannot be earlier than Start Date.");
                    return;
                }
                contractEndValue = parsedContractEnd;
            }

            if (ddlEmpType.SelectedValue == "Contract" && !endDateValue.HasValue && !contractEndValue.HasValue)
            {
                ShowAlert("Contract employment requires selecting a Contract Year (1–5) or Contract End Date.");
                return;
            }

            // Validate Profile Picture (Upload or URL — block MP3/MP4 and non-image files)
            string profilePicUrl = txtProfilePicUrl.Text.Trim();
            string uploadedTempExt = null;

            if (fuProfilePic.HasFile)
            {
                string contentType = (fuProfilePic.PostedFile.ContentType ?? string.Empty).ToLower();
                if (!ValidationHelper.IsValidImageFile(fuProfilePic.FileName) ||
                    contentType.StartsWith("audio/") ||
                    contentType.StartsWith("video/"))
                {
                    ShowAlert("Invalid profile picture format. Only image files (JPG, JPEG, PNG, GIF, WEBP) are allowed. MP3 and MP4 files cannot be uploaded.");
                    return;
                }
                uploadedTempExt = Path.GetExtension(fuProfilePic.FileName).ToLower();
            }
            else if (!string.IsNullOrEmpty(profilePicUrl) && !ValidationHelper.IsValidImageUrl(profilePicUrl))
            {
                ShowAlert("Invalid profile picture URL. MP3/MP4 files are not allowed and the URL must be valid.");
                return;
            }

            using (SqlConnection conn = DatabaseHelper.GetConnection())
            {
                conn.Open();
                using (SqlTransaction trans = conn.BeginTransaction())
                {
                    try
                    {
                        // 0. Get Department Code & Generate Department-based Employee ID (e.g. DMT1)
                        SqlCommand cmdDept = new SqlCommand(
                            "SELECT department_code FROM departments WHERE department_name = @DeptName",
                            conn, trans);
                        cmdDept.Parameters.AddWithValue("@DeptName", ddlDept.SelectedValue);
                        object deptCodeObj = cmdDept.ExecuteScalar();

                        if (deptCodeObj == null || deptCodeObj == DBNull.Value || string.IsNullOrWhiteSpace(deptCodeObj.ToString()))
                        {
                            throw new Exception("Selected department does not have a valid department code.");
                        }

                        string deptCode = deptCodeObj.ToString().Trim().ToUpper();
                        string newEmpId = GenerateEmployeeIdByDepartment(deptCode, conn, trans);

                        if (uploadedTempExt != null)
                        {
                            string fileName = "profile_" + newEmpId + uploadedTempExt;
                            string uploadDir = Server.MapPath("~/Uploads/");
                            if (!Directory.Exists(uploadDir)) Directory.CreateDirectory(uploadDir);
                            fuProfilePic.SaveAs(Path.Combine(uploadDir, fileName));
                            profilePicUrl = "~/Uploads/" + fileName;
                        }
                        else if (string.IsNullOrEmpty(profilePicUrl))
                        {
                            profilePicUrl = "https://cdn-icons-png.flaticon.com/512/3135/3135715.png";
                        }

                        // 1. Insert Employee
                        string empQuery = @"
                            INSERT INTO employees (employee_id, first_name, last_name, gender, date_of_birth, nationality, ethnicity, 
                            current_address, personal_email, work_email, personal_phone, profile_picture, profile_status, marital_status, created_at, updated_at) 
                            VALUES (@Id, @FName, @LName, @Gender, @DOB, @Nationality, @Ethnicity, 
                            @Address, @PEmail, @WEmail, @Phone, @Pic, 'Active', @Marital, GETDATE(), GETDATE())";

                        SqlCommand cmd = new SqlCommand(empQuery, conn, trans);
                        cmd.Parameters.AddWithValue("@Id", newEmpId);
                        cmd.Parameters.AddWithValue("@FName", txtFirstName.Text.Trim());
                        cmd.Parameters.AddWithValue("@LName", txtLastName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Gender", string.IsNullOrEmpty(ddlGender.SelectedValue) ? (object)DBNull.Value : ddlGender.SelectedValue);
                        cmd.Parameters.AddWithValue("@DOB", dobValue.HasValue ? (object)dobValue.Value : DBNull.Value);
                        cmd.Parameters.AddWithValue("@Nationality", string.IsNullOrEmpty(txtNationality.Text) ? (object)DBNull.Value : txtNationality.Text.Trim());
                        cmd.Parameters.AddWithValue("@Ethnicity", string.IsNullOrEmpty(txtEthnicity.Text) ? (object)DBNull.Value : txtEthnicity.Text.Trim());
                        cmd.Parameters.AddWithValue("@Address", string.IsNullOrEmpty(txtAddress.Text) ? (object)DBNull.Value : txtAddress.Text.Trim());
                        cmd.Parameters.AddWithValue("@PEmail", string.IsNullOrEmpty(txtPersonalEmail.Text) ? (object)DBNull.Value : txtPersonalEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@WEmail", workEmail);
                        cmd.Parameters.AddWithValue("@Phone", string.IsNullOrEmpty(txtPersonalPhone.Text) ? (object)DBNull.Value : txtPersonalPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@Pic", profilePicUrl);
                        cmd.Parameters.AddWithValue("@Marital", string.IsNullOrEmpty(ddlMarital.SelectedValue) ? (object)DBNull.Value : ddlMarital.SelectedValue);
                        cmd.ExecuteNonQuery();

                        // 2. Insert Employment Record (mandatory)
                        string empRecQuery = @"
                            INSERT INTO employment_records (employee_id, position, department, employment_type, employment_status, 
                            start_date, end_date, contract_end_date, team, work_location, created_at, updated_at) 
                            VALUES (@EmpId, @Pos, @Dept, @Type, @Status, @StartDate, @EndDate, @ContractEnd, @Team, @Loc, GETDATE(), GETDATE())";

                        SqlCommand cmd2 = new SqlCommand(empRecQuery, conn, trans);
                        cmd2.Parameters.AddWithValue("@EmpId", newEmpId);
                        cmd2.Parameters.AddWithValue("@Pos", txtPosition.Text.Trim());
                        cmd2.Parameters.AddWithValue("@Dept", ddlDept.SelectedValue);
                        cmd2.Parameters.AddWithValue("@Type", ddlEmpType.SelectedValue);
                        cmd2.Parameters.AddWithValue("@Status", ddlEmpStatus.SelectedValue);
                        cmd2.Parameters.AddWithValue("@StartDate", startDateValue);
                        cmd2.Parameters.AddWithValue("@EndDate", endDateValue.HasValue ? (object)endDateValue.Value : DBNull.Value);
                        cmd2.Parameters.AddWithValue("@ContractEnd", contractEndValue.HasValue ? (object)contractEndValue.Value : DBNull.Value);
                        cmd2.Parameters.AddWithValue("@Team", string.IsNullOrEmpty(txtTeam.Text) ? (object)DBNull.Value : txtTeam.Text.Trim());
                        cmd2.Parameters.AddWithValue("@Loc", string.IsNullOrEmpty(txtWorkLocation.Text) ? (object)DBNull.Value : txtWorkLocation.Text.Trim());
                        cmd2.ExecuteNonQuery();

                        // 3. Family Members
                        int famCount = Convert.ToInt32(hfFamilyCount.Value);
                        for (int i = 0; i < famCount; i++)
                        {
                            string rel = Request.Form[$"fam_relationship_{i}"];
                            string name = Request.Form[$"fam_name_{i}"];
                            if (!string.IsNullOrEmpty(rel) && !string.IsNullOrEmpty(name))
                            {
                                string famQuery = @"INSERT INTO family_members (employee_id, relationship, full_name, date_of_birth, life_status, current_address, is_emergency_contact, created_at, updated_at) VALUES (@EmpId, @Rel, @Name, @DOB, @Status, @Address, @IsEmergency, GETDATE(), GETDATE())";
                                SqlCommand cmdF = new SqlCommand(famQuery, conn, trans);
                                cmdF.Parameters.AddWithValue("@EmpId", newEmpId);
                                cmdF.Parameters.AddWithValue("@Rel", rel);
                                cmdF.Parameters.AddWithValue("@Name", name);
                                string dob = Request.Form[$"fam_dob_{i}"];
                                cmdF.Parameters.AddWithValue("@DOB", string.IsNullOrEmpty(dob) ? (object)DBNull.Value : dob);
                                cmdF.Parameters.AddWithValue("@Status", Request.Form[$"fam_status_{i}"] ?? "Alive");
                                string addr = Request.Form[$"fam_address_{i}"];
                                cmdF.Parameters.AddWithValue("@Address", string.IsNullOrEmpty(addr) ? (object)DBNull.Value : addr);
                                cmdF.Parameters.AddWithValue("@IsEmergency", Request.Form[$"fam_emergency_{i}"] == "true");
                                cmdF.ExecuteNonQuery();
                            }
                        }

                        // 4. Work History
                        int workCount = Convert.ToInt32(hfWorkCount.Value);
                        for (int i = 0; i < workCount; i++)
                        {
                            string org = Request.Form[$"work_org_{i}"];
                            if (!string.IsNullOrEmpty(org))
                            {
                                string wQuery = @"INSERT INTO work_history (employee_id, organization_name, position, start_date, end_date, reason_for_leaving, created_at, updated_at) VALUES (@EmpId, @Org, @Pos, @Start, @End, @Reason, GETDATE(), GETDATE())";
                                SqlCommand cmdW = new SqlCommand(wQuery, conn, trans);
                                cmdW.Parameters.AddWithValue("@EmpId", newEmpId);
                                cmdW.Parameters.AddWithValue("@Org", org);
                                cmdW.Parameters.AddWithValue("@Pos", Request.Form[$"work_pos_{i}"] ?? "");
                                string start = Request.Form[$"work_start_{i}"];
                                string end = Request.Form[$"work_end_{i}"];
                                cmdW.Parameters.AddWithValue("@Start", string.IsNullOrEmpty(start) ? (object)DBNull.Value : start);
                                cmdW.Parameters.AddWithValue("@End", string.IsNullOrEmpty(end) ? (object)DBNull.Value : end);
                                cmdW.Parameters.AddWithValue("@Reason", Request.Form[$"work_reason_{i}"] ?? "");
                                cmdW.ExecuteNonQuery();
                            }
                        }

                        // 5. Education
                        int eduCount = Convert.ToInt32(hfEduCount.Value);
                        for (int i = 0; i < eduCount; i++)
                        {
                            string school = Request.Form[$"edu_school_{i}"];
                            if (!string.IsNullOrEmpty(school))
                            {
                                string eQuery = @"INSERT INTO education_history (employee_id, school_name, education_level, major, start_date, end_date, created_at, updated_at) VALUES (@EmpId, @School, @Level, @Major, @Start, @End, GETDATE(), GETDATE())";
                                SqlCommand cmdE = new SqlCommand(eQuery, conn, trans);
                                cmdE.Parameters.AddWithValue("@EmpId", newEmpId);
                                cmdE.Parameters.AddWithValue("@School", school);
                                cmdE.Parameters.AddWithValue("@Level", Request.Form[$"edu_level_{i}"] ?? "");
                                cmdE.Parameters.AddWithValue("@Major", Request.Form[$"edu_major_{i}"] ?? "");
                                string start = Request.Form[$"edu_start_{i}"];
                                string end = Request.Form[$"edu_end_{i}"];
                                cmdE.Parameters.AddWithValue("@Start", string.IsNullOrEmpty(start) ? (object)DBNull.Value : start);
                                cmdE.Parameters.AddWithValue("@End", string.IsNullOrEmpty(end) ? (object)DBNull.Value : end);
                                cmdE.ExecuteNonQuery();
                            }
                        }

                        // 6. Skills
                        int skillCount = Convert.ToInt32(hfSkillCount.Value);
                        for (int i = 0; i < skillCount; i++)
                        {
                            string sName = Request.Form[$"skill_name_{i}"];
                            if (!string.IsNullOrEmpty(sName))
                            {
                                string sQuery = @"INSERT INTO employee_skills (employee_id, skill_name, proficiency_level, years_of_experience, created_at, updated_at) VALUES (@EmpId, @Name, @Level, @Years, GETDATE(), GETDATE())";
                                SqlCommand cmdS = new SqlCommand(sQuery, conn, trans);
                                cmdS.Parameters.AddWithValue("@EmpId", newEmpId);
                                cmdS.Parameters.AddWithValue("@Name", sName);
                                cmdS.Parameters.AddWithValue("@Level", Request.Form[$"skill_level_{i}"] ?? "");
                                string years = Request.Form[$"skill_years_{i}"];
                                cmdS.Parameters.AddWithValue("@Years", string.IsNullOrEmpty(years) ? (object)DBNull.Value : Convert.ToInt32(years));
                                cmdS.ExecuteNonQuery();
                            }
                        }

                        // Log Activity
                        string logQuery = "INSERT INTO activity_logs (user_id, employee_id, action_type, description, ip_address) VALUES (@UserId, @EmpId, 'Create Employee', @Desc, @IP)";
                        SqlCommand logCmd = new SqlCommand(logQuery, conn, trans);
                        logCmd.Parameters.AddWithValue("@UserId", AuthHelper.UserId);
                        logCmd.Parameters.AddWithValue("@EmpId", newEmpId);
                        logCmd.Parameters.AddWithValue("@Desc", $"Created new employee profile: {newEmpId}");
                        logCmd.Parameters.AddWithValue("@IP", Request.UserHostAddress);
                        logCmd.ExecuteNonQuery();

                        trans.Commit();

                        ClientScript.RegisterStartupScript(this.GetType(), "success",
                            $"Swal.fire({{icon:'success', title:'Employee Created!', html:'Generated Employee ID: <b>{newEmpId}</b>', heightAuto:false, scrollbarPadding:false}}).then(() => {{ window.location.href = 'EmployeeDetails.aspx?id={newEmpId}'; }});", true);
                    }
                    catch (Exception ex)
                    {
                        trans.Rollback();
                        ShowAlert("Database Error: " + ex.Message);
                    }
                }
            }
        }

        private string GenerateEmployeeIdByDepartment(string deptCode, SqlConnection conn, SqlTransaction trans)
        {
            string query = "SELECT employee_id FROM employees WHERE employee_id LIKE @Prefix";
            SqlCommand cmd = new SqlCommand(query, conn, trans);
            cmd.Parameters.AddWithValue("@Prefix", deptCode + "%");

            int maxNum = 0;
            using (SqlDataReader reader = cmd.ExecuteReader())
            {
                while (reader.Read())
                {
                    string existingId = reader["employee_id"].ToString();
                    if (existingId.StartsWith(deptCode, StringComparison.OrdinalIgnoreCase))
                    {
                        string suffix = existingId.Substring(deptCode.Length);
                        if (int.TryParse(suffix, out int num) && num > maxNum)
                        {
                            maxNum = num;
                        }
                    }
                }
            }

            return deptCode + (maxNum + 1);
        }

        private void ShowAlert(string msg)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert",
                $"Swal.fire({{icon:'error', title:'Error', text:'{msg.Replace("'", "\\'")}', heightAuto:false, scrollbarPadding:false}});", true);
        }
    }
}