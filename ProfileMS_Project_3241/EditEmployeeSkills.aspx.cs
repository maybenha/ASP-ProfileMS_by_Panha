using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class EditEmployeeSkills : System.Web.UI.Page
    {
        private string EmpId { get { return Request.QueryString["id"]; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (string.IsNullOrEmpty(EmpId)) { Response.Redirect("EmployeeList.aspx"); return; }

            if (Page.Form != null)
            {
                Page.Form.Enctype = "multipart/form-data";
            }

            if (!IsPostBack)
            {
                LoadSkills();
            }
        }

        private void LoadSkills()
        {
            rptSkill.DataSource = DatabaseHelper.ExecuteQuery(
                "SELECT * FROM employee_skills WHERE employee_id = @Id ORDER BY skill_id ASC",
                new[] { new SqlParameter("@Id", EmpId) });
            rptSkill.DataBind();
        }

        protected string FormatDate(object dateObj)
        {
            if (dateObj == null || dateObj == DBNull.Value) return "";
            DateTime dt;
            return DateTime.TryParse(dateObj.ToString(), out dt) ? dt.ToString("yyyy-MM-dd") : "";
        }

        protected string GetCertUrl(object pathObj)
        {
            if (pathObj == null || pathObj == DBNull.Value) return "";
            string raw = pathObj.ToString().Trim();
            if (string.IsNullOrEmpty(raw)) return "";
            if (raw.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                raw.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
            {
                return raw;
            }
            if (!raw.StartsWith("~/")) raw = "~/" + raw.TrimStart('/');
            return ResolveUrl(raw);
        }

        private string SaveUploadedCertificate(HttpPostedFile file)
        {
            if (file == null || file.ContentLength == 0) return null;

            string ext = Path.GetExtension(file.FileName)?.ToLowerInvariant();
            string[] allowedExts = { ".jpg", ".jpeg", ".png", ".gif", ".webp" };
            if (Array.IndexOf(allowedExts, ext) < 0)
            {
                throw new InvalidOperationException("Only image files (.jpg, .jpeg, .png, .gif, .webp) are allowed for certificates.");
            }

            string folderRel = "~/Uploads/Certificates";
            string folderAbs = Server.MapPath(folderRel);
            if (!Directory.Exists(folderAbs))
            {
                Directory.CreateDirectory(folderAbs);
            }

            string fileName = $"{EmpId}_{Guid.NewGuid():N}{ext}";
            string fullPath = Path.Combine(folderAbs, fileName);
            file.SaveAs(fullPath);

            return $"{folderRel}/{fileName}";
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                List<string> formIds = GetSubmittedIds("skill");

                // Validate all submitted rows first
                foreach (string id in formIds)
                {
                    string name = Request.Form[$"skill_name_{id}"]?.Trim();
                    string level = Request.Form[$"skill_level_{id}"]?.Trim();
                    string years = Request.Form[$"skill_years_{id}"]?.Trim();
                    string certName = Request.Form[$"skill_cert_name_{id}"]?.Trim();
                    string certDate = Request.Form[$"skill_cert_date_{id}"]?.Trim();
                    string certExisting = Request.Form[$"skill_cert_existing_{id}"]?.Trim();
                    HttpPostedFile uploadedFile = Request.Files[$"skill_cert_img_{id}"];
                    bool hasUpload = uploadedFile != null && uploadedFile.ContentLength > 0;

                    if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(level) || string.IsNullOrEmpty(years) ||
                        string.IsNullOrEmpty(certName) || string.IsNullOrEmpty(certDate))
                    {
                        ShowAlert("All fields are required for every skill and certificate entry.");
                        return;
                    }

                    if (!int.TryParse(years, out int parsedYears) || parsedYears < 0)
                    {
                        ShowAlert("Years of experience must be a valid non-negative number.");
                        return;
                    }

                    if (!DateTime.TryParse(certDate, out _))
                    {
                        ShowAlert("Please provide a valid Certificate Issued Date.");
                        return;
                    }

                    if (string.IsNullOrEmpty(certExisting) && !hasUpload)
                    {
                        ShowAlert("Certificate Image is required for every skill entry.");
                        return;
                    }
                }

                DataTable existing = DatabaseHelper.ExecuteQuery(
                    "SELECT skill_id FROM employee_skills WHERE employee_id = @Id",
                    new[] { new SqlParameter("@Id", EmpId) });

                HashSet<string> existingIds = new HashSet<string>();
                foreach (DataRow row in existing.Rows) existingIds.Add(row["skill_id"].ToString());

                foreach (string id in existingIds)
                {
                    if (!formIds.Contains(id))
                    {
                        DatabaseHelper.ExecuteNonQuery(
                            "DELETE FROM employee_skills WHERE skill_id = @Id AND employee_id = @EmpId",
                            new[] { new SqlParameter("@Id", id), new SqlParameter("@EmpId", EmpId) });
                    }
                }

                foreach (string id in formIds)
                {
                    bool isNew = !existingIds.Contains(id);
                    string name = Request.Form[$"skill_name_{id}"].Trim();
                    string level = Request.Form[$"skill_level_{id}"].Trim();
                    int yearsVal = Convert.ToInt32(Request.Form[$"skill_years_{id}"].Trim());
                    string certName = Request.Form[$"skill_cert_name_{id}"].Trim();
                    DateTime certDateVal = DateTime.Parse(Request.Form[$"skill_cert_date_{id}"].Trim());
                    string certExisting = Request.Form[$"skill_cert_existing_{id}"]?.Trim();

                    HttpPostedFile uploadedFile = Request.Files[$"skill_cert_img_{id}"];
                    string certImgPath = SaveUploadedCertificate(uploadedFile) ?? certExisting;

                    if (isNew)
                    {
                        string query = @"
                            INSERT INTO employee_skills
                                (employee_id, skill_name, proficiency_level, years_of_experience,
                                 certificate_name, certificate_image_path, certificate_issued_date,
                                 created_at, updated_at)
                            VALUES
                                (@EmpId, @Name, @Level, @Years,
                                 @CertName, @CertImg, @CertDate,
                                 GETDATE(), GETDATE())";

                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@EmpId", EmpId),
                            new SqlParameter("@Name", name),
                            new SqlParameter("@Level", level),
                            new SqlParameter("@Years", yearsVal),
                            new SqlParameter("@CertName", certName),
                            new SqlParameter("@CertImg", certImgPath),
                            new SqlParameter("@CertDate", certDateVal)
                        });
                    }
                    else
                    {
                        string query = @"
                            UPDATE employee_skills SET
                                skill_name = @Name,
                                proficiency_level = @Level,
                                years_of_experience = @Years,
                                certificate_name = @CertName,
                                certificate_image_path = @CertImg,
                                certificate_issued_date = @CertDate,
                                updated_at = GETDATE()
                            WHERE skill_id = @Id AND employee_id = @EmpId";

                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@Name", name),
                            new SqlParameter("@Level", level),
                            new SqlParameter("@Years", yearsVal),
                            new SqlParameter("@CertName", certName),
                            new SqlParameter("@CertImg", certImgPath),
                            new SqlParameter("@CertDate", certDateVal),
                            new SqlParameter("@Id", id),
                            new SqlParameter("@EmpId", EmpId)
                        });
                    }
                }

                LoadSkills();

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Skills and certificates updated.', confirmButtonColor:'#e11d48', heightAuto:false, scrollbarPadding:false});", true);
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

        private List<string> GetSubmittedIds(string prefix)
        {
            List<string> ids = new List<string>();
            foreach (string key in Request.Form.AllKeys)
            {
                if (key != null && key.StartsWith(prefix + "_id_"))
                {
                    string id = key.Replace(prefix + "_id_", "");
                    if (!ids.Contains(id)) ids.Add(id);
                }
            }
            return ids;
        }
    }
}