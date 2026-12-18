using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Net.Mail;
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

        private static bool IsValidEmail(string email)
        {
            try
            {
                var addr = new MailAddress(email);
                return string.Equals(addr.Address, email, StringComparison.OrdinalIgnoreCase);
            }
            catch { return false; }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtFirstName.Text) ||
                string.IsNullOrWhiteSpace(txtLastName.Text) ||
                string.IsNullOrWhiteSpace(ddlGender.SelectedValue) ||
                string.IsNullOrWhiteSpace(txtDOB.Text) ||
                string.IsNullOrWhiteSpace(txtNationality.Text) ||
                string.IsNullOrWhiteSpace(txtEthnicity.Text) ||
                string.IsNullOrWhiteSpace(txtPersonalEmail.Text) ||
                string.IsNullOrWhiteSpace(txtWorkEmail.Text) ||
                string.IsNullOrWhiteSpace(txtPersonalPhone.Text) ||
                string.IsNullOrWhiteSpace(ddlMarital.SelectedValue) ||
                string.IsNullOrWhiteSpace(txtAddress.Text) ||
                string.IsNullOrWhiteSpace(ddlProfileStatus.SelectedValue))
            {
                ShowAlert("All personal information fields are required.");
                return;
            }

            if (!IsValidEmail(txtPersonalEmail.Text.Trim()) || !IsValidEmail(txtWorkEmail.Text.Trim()))
            {
                ShowAlert("Please enter valid Personal Email and Work Email addresses.");
                return;
            }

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
            else if (string.IsNullOrEmpty(profilePicPath))
            {
                ShowAlert("Profile Picture URL or uploaded image file is required.");
                return;
            }
            else if (!ValidationHelper.IsValidImageUrl(profilePicPath))
            {
                ShowAlert("Invalid profile picture URL. MP3/MP4 files are not allowed and the URL must be valid.");
                return;
            }

            try
            {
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
                    new SqlParameter("@DOB", parsedDob),
                    new SqlParameter("@Nationality", txtNationality.Text.Trim()),
                    new SqlParameter("@Ethnicity", txtEthnicity.Text.Trim()),
                    new SqlParameter("@PEmail", txtPersonalEmail.Text.Trim()),
                    new SqlParameter("@WEmail", txtWorkEmail.Text.Trim()),
                    new SqlParameter("@Phone", txtPersonalPhone.Text.Trim()),
                    new SqlParameter("@Address", txtAddress.Text.Trim()),
                    new SqlParameter("@Id", EmpId)
                });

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

                DatabaseHelper.ExecuteNonQuery(
                    "INSERT INTO activity_logs (user_id, employee_id, action_type, description, ip_address) VALUES (@UId, @EId, 'Update Employee', @Desc, @IP)",
                    new[] {
                        new SqlParameter("@UId", AuthHelper.UserId),
                        new SqlParameter("@EId", EmpId),
                        new SqlParameter("@Desc", $"Updated personal info for employee: {EmpId}"),
                        new SqlParameter("@IP", Request.UserHostAddress)
                    });

                LoadData();

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Personal info updated.', confirmButtonColor:'#d97706', heightAuto:false, scrollbarPadding:false});", true);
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