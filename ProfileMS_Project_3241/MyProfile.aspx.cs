using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BophaKhmer
{
    public partial class MyProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireLogin(this);
            if (Session["EmployeeId"] == null) { Response.Redirect("EmployeeHome.aspx"); return; }

            if (!IsPostBack)
            {
                LoadProfile();
            }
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

        private void LoadProfile()
        {
            string empId = Session["EmployeeId"].ToString();
            DataTable dt = DatabaseHelper.ExecuteQuery("SELECT * FROM employees WHERE employee_id = @Id",
                new[] { new SqlParameter("@Id", empId) });

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                lblName.Text = $"{row["first_name"]} {row["last_name"]}";
                lblEmpId.Text = row["employee_id"].ToString();
                lblGender.Text = row["gender"].ToString();
                lblDOB.Text = row["date_of_birth"] != DBNull.Value ? Convert.ToDateTime(row["date_of_birth"]).ToString("dd MMM yyyy") : "N/A";
                lblNationality.Text = row["nationality"].ToString();
                lblPEmail.Text = row["personal_email"].ToString();
                lblWEmail.Text = row["work_email"].ToString();
                lblPhone.Text = row["personal_phone"].ToString();
                lblMarital.Text = row["marital_status"].ToString();
                lblAddress.Text = row["current_address"].ToString();

                if (row["profile_picture"] != DBNull.Value && !string.IsNullOrEmpty(row["profile_picture"].ToString()))
                {
                    imgProfile.Src = ResolveUrl(row["profile_picture"].ToString());
                }

                // Pre-fill Edit Controls (inside modal)
                SetDropdownSafe(ddlGender, row["gender"].ToString());
                txtDOB.Text = row["date_of_birth"] != DBNull.Value ? Convert.ToDateTime(row["date_of_birth"]).ToString("yyyy-MM-dd") : "";
                txtNationality.Text = row["nationality"].ToString();
                txtPEmail.Text = row["personal_email"].ToString();
                txtPhone.Text = row["personal_phone"].ToString();
                SetDropdownSafe(ddlMarital, row["marital_status"].ToString());
                txtAddress.Text = row["current_address"].ToString();
                txtPicUrl.Text = row["profile_picture"] != DBNull.Value ? row["profile_picture"].ToString() : "";
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string empId = Session["EmployeeId"].ToString();

            // 1. Validate Date of Birth (must be >= 18 years old if provided)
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
                    ShowAlert("Date of Birth must show an age of at least 18 years old.");
                    return;
                }
                dobValue = parsedDob;
            }

            // 2. Validate Profile Picture Upload or URL (block MP3, MP4, and non-image files)
            string picUrl = txtPicUrl.Text.Trim();

            if (fuProfile.HasFile)
            {
                string contentType = (fuProfile.PostedFile.ContentType ?? string.Empty).ToLower();
                if (ValidationHelper.IsBlockedMediaFile(fuProfile.FileName, contentType) ||
                    !ValidationHelper.IsValidImageFile(fuProfile.FileName, contentType))
                {
                    ShowAlert("Invalid file type. Only image files (JPG, JPEG, PNG, GIF, WEBP) are allowed. MP3 and MP4 files are not supported.");
                    return;
                }

                string ext = Path.GetExtension(fuProfile.FileName).ToLower();
                string fileName = "emp_" + empId + "_" + DateTime.Now.Ticks + ext;
                string uploadDir = Server.MapPath("~/Uploads/");
                if (!Directory.Exists(uploadDir)) Directory.CreateDirectory(uploadDir);

                fuProfile.SaveAs(Path.Combine(uploadDir, fileName));
                picUrl = "~/Uploads/" + fileName;
                Session["ProfilePic"] = ResolveUrl(picUrl);
            }
            else if (!string.IsNullOrEmpty(picUrl))
            {
                if (!ValidationHelper.IsValidImageUrl(picUrl))
                {
                    ShowAlert("Invalid profile picture URL. MP3 and MP4 files are not supported.");
                    return;
                }
                Session["ProfilePic"] = picUrl.StartsWith("~/") ? ResolveUrl(picUrl) : picUrl;
            }
            else
            {
                picUrl = "https://cdn-icons-png.flaticon.com/512/3135/3135715.png";
            }

            string query = @"
                UPDATE employees SET 
                    gender = @Gender, date_of_birth = @DOB, nationality = @Nat, 
                    personal_email = @PEmail, personal_phone = @Phone, marital_status = @Marital, 
                    current_address = @Address, profile_picture = @Pic, updated_at = GETDATE()
                WHERE employee_id = @Id";

            SqlParameter[] p = {
                new SqlParameter("@Gender", ddlGender.SelectedValue),
                new SqlParameter("@DOB", dobValue.HasValue ? (object)dobValue.Value : DBNull.Value),
                new SqlParameter("@Nat", txtNationality.Text.Trim()),
                new SqlParameter("@PEmail", txtPEmail.Text.Trim()),
                new SqlParameter("@Phone", txtPhone.Text.Trim()),
                new SqlParameter("@Marital", ddlMarital.SelectedValue),
                new SqlParameter("@Address", txtAddress.Text.Trim()),
                new SqlParameter("@Pic", picUrl),
                new SqlParameter("@Id", empId)
            };

            try
            {
                DatabaseHelper.ExecuteNonQuery(query, p);
                DatabaseHelper.ExecuteNonQuery(
                    "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Update Profile', 'Employee updated own personal information')",
                    new[] { new SqlParameter("@UId", AuthHelper.UserId), new SqlParameter("@EId", empId) });

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Profile updated successfully.', confirmButtonColor:'#2563eb', heightAuto:false, scrollbarPadding:false}).then(()=>{ window.location.href='MyProfile.aspx'; });", true);
            }
            catch (Exception ex)
            {
                ShowAlert(ex.Message);
            }
        }

        private void ShowAlert(string msg)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                $"Swal.fire({{icon:'error', title:'Error', text:{new JavaScriptSerializer().Serialize(msg)}, heightAuto:false, scrollbarPadding:false}});", true);
        }
    }
}