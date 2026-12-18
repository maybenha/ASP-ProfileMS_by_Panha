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

            // Required so Request.Files receives dynamically added <input type="file"> controls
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
                DataTable existing = DatabaseHelper.ExecuteQuery(
                    "SELECT skill_id FROM employee_skills WHERE employee_id = @Id",
                    new[] { new SqlParameter("@Id", EmpId) });

                HashSet<string> existingIds = new HashSet<string>();
                foreach (DataRow row in existing.Rows) existingIds.Add(row["skill_id"].ToString());

                List<string> formIds = GetSubmittedIds("skill");

                // 1. Delete rows removed from the UI
                foreach (string id in existingIds)
                {
                    if (!formIds.Contains(id))
                    {
                        DatabaseHelper.ExecuteNonQuery(
                            "DELETE FROM employee_skills WHERE skill_id = @Id AND employee_id = @EmpId",
                            new[] { new SqlParameter("@Id", id), new SqlParameter("@EmpId", EmpId) });
                    }
                }

                // 2. Insert NEW rows and UPDATE existing rows
                foreach (string id in formIds)
                {
                    bool isNew = !existingIds.Contains(id);
                    string name = Request.Form[$"skill_name_{id}"]?.Trim();
                    if (string.IsNullOrEmpty(name)) continue;

                    string level = Request.Form[$"skill_level_{id}"];
                    string years = Request.Form[$"skill_years_{id}"];
                    string certName = Request.Form[$"skill_cert_name_{id}"]?.Trim();
                    string certDate = Request.Form[$"skill_cert_date_{id}"];
                    string certExisting = Request.Form[$"skill_cert_existing_{id}"]?.Trim();

                    HttpPostedFile uploadedFile = Request.Files[$"skill_cert_img_{id}"];
                    string certImgPath = SaveUploadedCertificate(uploadedFile) ?? (string.IsNullOrEmpty(certExisting) ? null : certExisting);

                    object yearsParam = string.IsNullOrWhiteSpace(years) ? (object)DBNull.Value : Convert.ToInt32(years);
                    object levelParam = string.IsNullOrWhiteSpace(level) ? (object)DBNull.Value : level;
                    object certNameParam = string.IsNullOrWhiteSpace(certName) ? (object)DBNull.Value : certName;
                    object certImgParam = string.IsNullOrWhiteSpace(certImgPath) ? (object)DBNull.Value : certImgPath;
                    object certDateParam = string.IsNullOrWhiteSpace(certDate) ? (object)DBNull.Value : Convert.ToDateTime(certDate);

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
                            new SqlParameter("@Level", levelParam),
                            new SqlParameter("@Years", yearsParam),
                            new SqlParameter("@CertName", certNameParam),
                            new SqlParameter("@CertImg", certImgParam),
                            new SqlParameter("@CertDate", certDateParam)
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
                            new SqlParameter("@Level", levelParam),
                            new SqlParameter("@Years", yearsParam),
                            new SqlParameter("@CertName", certNameParam),
                            new SqlParameter("@CertImg", certImgParam),
                            new SqlParameter("@CertDate", certDateParam),
                            new SqlParameter("@Id", id),
                            new SqlParameter("@EmpId", EmpId)
                        });
                    }
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Skills and certificates saved.', confirmButtonColor:'#e11d48', heightAuto:false, scrollbarPadding:false}).then(()=>{ window.location='EmployeeList.aspx'; });", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    $"Swal.fire({{icon:'error', title:'Error', text:'{ex.Message.Replace("'", "\\'")}', heightAuto:false, scrollbarPadding:false}});", true);
            }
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