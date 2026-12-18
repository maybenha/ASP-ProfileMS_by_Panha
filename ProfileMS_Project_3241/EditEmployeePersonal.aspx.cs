using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BophaKhmer
{
    public partial class EditEmployeePersonal : System.Web.UI.Page
    {
        private string EmpId { get { return Request.QueryString["id"]; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (string.IsNullOrEmpty(EmpId)) { Response.Redirect("EmployeeList.aspx"); return; }

            if (!IsPostBack) { LoadData(); }
        }

        private void SetDropdownSafe(DropDownList ddl, string value)
        {
            if (string.IsNullOrWhiteSpace(value)) return;
            ListItem item = ddl.Items.FindByValue(value.Trim());
            if (item != null)
            {
                ddl.SelectedValue = item.Value;
            }
            else
            {
                ddl.Items.Add(new ListItem(value.Trim(), value.Trim()));
                ddl.SelectedValue = value.Trim();
            }
        }

        private void LoadData()
        {
            DataTable dt = DatabaseHelper.ExecuteQuery("SELECT * FROM employees WHERE employee_id = @Id", new[] { new SqlParameter("@Id", EmpId) });
            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                txtFirstName.Text = r["first_name"].ToString();
                txtLastName.Text = r["last_name"].ToString();
                txtProfilePic.Text = r["profile_picture"].ToString();
                txtDOB.Text = r["date_of_birth"] != DBNull.Value ? Convert.ToDateTime(r["date_of_birth"]).ToString("yyyy-MM-dd") : "";
                txtNationality.Text = r["nationality"].ToString();
                txtEthnicity.Text = r["ethnicity"].ToString();
                txtPersonalEmail.Text = r["personal_email"].ToString();
                txtWorkEmail.Text = r["work_email"].ToString();
                txtPersonalPhone.Text = r["personal_phone"].ToString();
                txtAddress.Text = r["current_address"].ToString();

                SetDropdownSafe(ddlGender, r["gender"].ToString());
                SetDropdownSafe(ddlMarital, r["marital_status"].ToString());
                SetDropdownSafe(ddlProfileStatus, r["profile_status"].ToString());
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtFirstName.Text) || string.IsNullOrWhiteSpace(txtLastName.Text))
            {
                ShowAlert("First Name and Last Name are required.");
                return;
            }

            // Validate Date of Birth (must be >= 18 years old if provided)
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

            // Validate Profile Picture (Upload or URL — block MP3/MP4 and non-image files)
            string profilePicPath = txtProfilePic.Text.Trim();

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

                string ext = Path.GetExtension(fuProfilePic.FileName).ToLower();
                string fileName = $"profile_{EmpId}_{DateTime.Now:yyyyMMddHHmmss}{ext}";
                string uploadDir = Server.MapPath("~/Uploads/");
                if (!Directory.Exists(uploadDir)) Directory.CreateDirectory(uploadDir);

                fuProfilePic.SaveAs(Path.Combine(uploadDir, fileName));
                profilePicPath = "~/Uploads/" + fileName;
                txtProfilePic.Text = profilePicPath;
            }
            else if (!string.IsNullOrEmpty(profilePicPath))
            {
                if (!ValidationHelper.IsValidImageUrl(profilePicPath))
                {
                    ShowAlert("Invalid profile picture URL. MP3/MP4 files are not allowed and the URL must be valid.");
                    return;
                }
            }
            else
            {
                profilePicPath = "https://cdn-icons-png.flaticon.com/512/3135/3135715.png";
            }

            try
            {
                // 1) Update the employees table (personal fields)
                string query = @"
                    UPDATE employees SET 
                        first_name = @FName, last_name = @LName, gender = @Gender, 
                        marital_status = @Marital, profile_picture = @Pic, profile_status = @PStatus, 
                        date_of_birth = @DOB, nationality = @Nationality, ethnicity = @Ethnicity,
                        personal_email = @PEmail, work_email = @WEmail, personal_phone = @Phone,
                        current_address = @Address, updated_at = GETDATE()
                    WHERE employee_id = @Id";

                DatabaseHelper.ExecuteNonQuery(query, new[] {
                    new SqlParameter("@FName", txtFirstName.Text.Trim()),
                    new SqlParameter("@LName", txtLastName.Text.Trim()),
                    new SqlParameter("@Gender", ddlGender.SelectedValue),
                    new SqlParameter("@Marital", ddlMarital.SelectedValue),
                    new SqlParameter("@Pic", profilePicPath),
                    new SqlParameter("@PStatus", ddlProfileStatus.SelectedValue),
                    new SqlParameter("@DOB", dobValue.HasValue ? (object)dobValue.Value : DBNull.Value),
                    new SqlParameter("@Nationality", string.IsNullOrEmpty(txtNationality.Text) ? (object)DBNull.Value : txtNationality.Text.Trim()),
                    new SqlParameter("@Ethnicity", string.IsNullOrEmpty(txtEthnicity.Text) ? (object)DBNull.Value : txtEthnicity.Text.Trim()),
                    new SqlParameter("@PEmail", string.IsNullOrEmpty(txtPersonalEmail.Text) ? (object)DBNull.Value : txtPersonalEmail.Text.Trim()),
                    new SqlParameter("@WEmail", string.IsNullOrEmpty(txtWorkEmail.Text) ? (object)DBNull.Value : txtWorkEmail.Text.Trim()),
                    new SqlParameter("@Phone", string.IsNullOrEmpty(txtPersonalPhone.Text) ? (object)DBNull.Value : txtPersonalPhone.Text.Trim()),
                    new SqlParameter("@Address", string.IsNullOrEmpty(txtAddress.Text) ? (object)DBNull.Value : txtAddress.Text.Trim()),
                    new SqlParameter("@Id", EmpId)
                });

                // 2) Keep employment_records in sync so EmployeeList shows the right status
                string mappedEmpStatus = MapProfileToEmploymentStatus(ddlProfileStatus.SelectedValue);

                DatabaseHelper.ExecuteNonQuery(@"
                    UPDATE employment_records SET
                        employment_status = @EmpStatus,
                        updated_at = GETDATE()
                    WHERE employee_id = @Id",
                    new[] {
                        new SqlParameter("@EmpStatus", mappedEmpStatus),
                        new SqlParameter("@Id", EmpId)
                    });

                // 3) Log Activity
                DatabaseHelper.ExecuteNonQuery(
                    "INSERT INTO activity_logs (user_id, employee_id, action_type, description, ip_address) VALUES (@UId, @EId, 'Update Employee', @Desc, @IP)",
                    new[] {
                        new SqlParameter("@UId", AuthHelper.UserId),
                        new SqlParameter("@EId", EmpId),
                        new SqlParameter("@Desc", $"Updated personal info for employee: {EmpId}"),
                        new SqlParameter("@IP", Request.UserHostAddress)
                    });

                // 4) Success popup
                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Personal info saved.', confirmButtonColor:'#d97706', heightAuto:false, scrollbarPadding:false}).then(()=>{ window.location='EmployeeList.aspx'; });", true);
            }
            catch (Exception ex)
            {
                ShowAlert(ex.Message);
            }
        }

        private void ShowAlert(string msg)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                $"Swal.fire({{icon:'error', title:'Error', text:'{msg.Replace("'", "\\'")}', heightAuto:false, scrollbarPadding:false}});", true);
        }

        private static string MapProfileToEmploymentStatus(string profileStatus)
        {
            if (string.IsNullOrEmpty(profileStatus)) return "Active";
            switch (profileStatus.Trim())
            {
                case "Active": return "Active";
                case "Inactive": return "Inactive";
                case "Suspended": return "Terminated";
                case "Graduated": return "Resigned";
                default: return "Active";
            }
        }
    }
}