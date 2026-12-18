using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.Script.Serialization;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class MySkills : System.Web.UI.Page
    {
        private string EmpId { get { return Session["EmployeeId"]?.ToString(); } }

        private const string UploadFolder = "~/Uploads/SkillCertificates/";
        private const int MaxImageBytes = 2 * 1024 * 1024; // 2 MB

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireLogin(this);
            if (string.IsNullOrEmpty(EmpId)) { Response.Redirect("EmployeeHome.aspx"); return; }

            if (Request.QueryString["metaId"] != null) { ServeMetadataJson(); return; }
            if (Request.QueryString["saveId"] != null) { ServeSave(); return; }
            if (Request.QueryString["deleteId"] != null) { ServeDelete(); return; }

            if (!IsPostBack) { LoadSkills(); }
        }

        private void LoadSkills()
        {
            try
            {
                string query = @"
                    SELECT skill_id, skill_name, proficiency_level, years_of_experience,
                           certificate_name, certificate_image_path, certificate_issued_date
                    FROM employee_skills
                    WHERE employee_id = @EmpId
                    ORDER BY years_of_experience DESC";
                DataTable dt = DatabaseHelper.ExecuteQuery(query, new[] { new SqlParameter("@EmpId", EmpId) });

                if (dt.Rows.Count > 0)
                {
                    rptSkills.DataSource = dt;
                    rptSkills.DataBind();
                    pnlEmptyState.Visible = false;
                }
                else
                {
                    rptSkills.DataSource = null;
                    rptSkills.DataBind();
                    pnlEmptyState.Visible = true;
                }
            }
            catch (Exception) { pnlEmptyState.Visible = true; }
        }

        protected int GetProficiencyPercent(object levelObj)
        {
            if (levelObj == null || levelObj == DBNull.Value) return 0;
            string level = levelObj.ToString().Trim().ToLower();
            switch (level)
            {
                case "beginner": return 25;
                case "intermediate": return 50;
                case "advanced": return 75;
                case "expert": return 100;
                default: return 40;
            }
        }

        private void ServeMetadataJson()
        {
            int skillId;
            if (!int.TryParse(Request.QueryString["metaId"], out skillId))
            {
                Response.StatusCode = 400;
                Response.ContentType = "application/json";
                Response.Write("{\"error\":\"Invalid id\"}");
                Response.End();
                return;
            }

            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT * FROM employee_skills WHERE skill_id = @Id AND employee_id = @Emp",
                new[] {
                    new SqlParameter("@Id", skillId),
                    new SqlParameter("@Emp", EmpId)
                });

            Response.ContentType = "application/json";
            if (dt.Rows.Count == 0)
            {
                Response.StatusCode = 404;
                Response.Write("{\"error\":\"Skill not found\"}");
                Response.End();
                return;
            }

            DataRow r = dt.Rows[0];
            string imgPath = r.Table.Columns.Contains("certificate_image_path") && r["certificate_image_path"] != DBNull.Value
                ? r["certificate_image_path"].ToString()
                : null;
            if (!string.IsNullOrEmpty(imgPath))
                imgPath = ResolveUrl(imgPath);

            var obj = new
            {
                skill_id = Convert.ToInt32(r["skill_id"]),
                employee_id = r["employee_id"]?.ToString(),
                skill_name = r["skill_name"]?.ToString(),
                proficiency_level = r["proficiency_level"] == DBNull.Value ? null : r["proficiency_level"].ToString(),
                years_of_experience = r["years_of_experience"] == DBNull.Value ? (int?)null : Convert.ToInt32(r["years_of_experience"]),
                certificate_name = r.Table.Columns.Contains("certificate_name") && r["certificate_name"] != DBNull.Value
                    ? r["certificate_name"].ToString() : null,
                certificate_image_path = imgPath,
                certificate_issued_date = r.Table.Columns.Contains("certificate_issued_date") && r["certificate_issued_date"] != DBNull.Value
                    ? Convert.ToDateTime(r["certificate_issued_date"]) : (DateTime?)null,
                updated_at = r.Table.Columns.Contains("updated_at") && r["updated_at"] != DBNull.Value
                    ? Convert.ToDateTime(r["updated_at"]) : (DateTime?)null
            };

            Response.Write(new JavaScriptSerializer().Serialize(obj));
            Response.End();
        }

        private void ServeSave()
        {
            Response.ContentType = "application/json";
            if (!string.Equals(Request.HttpMethod, "POST", StringComparison.OrdinalIgnoreCase))
            {
                Response.StatusCode = 405;
                Response.Write("{\"error\":\"POST required\"}");
                Response.End();
                return;
            }

            try
            {
                string body;
                using (var reader = new StreamReader(Request.InputStream))
                    body = reader.ReadToEnd();

                var js = new JavaScriptSerializer();
                var input = js.Deserialize<Dictionary<string, object>>(body);
                if (input == null) throw new Exception("Invalid payload");
                if (!input.ContainsKey("skill_id")) throw new Exception("Missing skill_id");

                int skillId = Convert.ToInt32(input["skill_id"]);
                string name = GetStr(input, "skill_name");
                string level = GetStr(input, "proficiency_level");
                string yearsRaw = GetStr(input, "years_of_experience");
                string certName = GetStr(input, "certificate_name");
                string certDateRaw = GetStr(input, "certificate_issued_date");
                string newImgDataUrl = GetStr(input, "new_certificate_data_url");

                if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(level))
                    throw new Exception("Skill Name and Proficiency are required");

                int? years = null;
                if (!string.IsNullOrWhiteSpace(yearsRaw))
                {
                    int tmp;
                    if (!int.TryParse(yearsRaw, out tmp)) throw new Exception("Invalid years value");
                    years = tmp;
                }

                DateTime? certDate = null;
                if (!string.IsNullOrWhiteSpace(certDateRaw))
                {
                    DateTime tmp;
                    if (!DateTime.TryParse(certDateRaw, out tmp)) throw new Exception("Invalid certificate date");
                    certDate = tmp;
                }

                var check = DatabaseHelper.ExecuteQuery(
                    "SELECT certificate_image_path FROM employee_skills WHERE skill_id = @Id AND employee_id = @Emp",
                    new[] { new SqlParameter("@Id", skillId), new SqlParameter("@Emp", EmpId) });
                if (check.Rows.Count == 0)
                    throw new Exception("Skill not found or not yours");

                string existingImagePath = check.Rows[0]["certificate_image_path"] == DBNull.Value
                    ? null
                    : check.Rows[0]["certificate_image_path"].ToString();

                string savedImagePath = existingImagePath;

                if (!string.IsNullOrWhiteSpace(newImgDataUrl))
                {
                    if (newImgDataUrl.StartsWith("data:audio/", StringComparison.OrdinalIgnoreCase) ||
                        newImgDataUrl.StartsWith("data:video/", StringComparison.OrdinalIgnoreCase))
                    {
                        throw new Exception("MP3 and MP4 audio/video files cannot be uploaded.");
                    }
                    if (!newImgDataUrl.StartsWith("data:image/", StringComparison.OrdinalIgnoreCase))
                    {
                        throw new Exception("Only valid image files (JPG, PNG, GIF, WEBP) can be uploaded.");
                    }

                    savedImagePath = SaveDataUrlImage(newImgDataUrl);

                    if (!string.IsNullOrEmpty(existingImagePath))
                    {
                        try
                        {
                            string oldPhysical = Server.MapPath(existingImagePath);
                            if (File.Exists(oldPhysical)) File.Delete(oldPhysical);
                        }
                        catch { }
                    }
                }

                DatabaseHelper.ExecuteNonQuery(@"
                    UPDATE employee_skills SET
                        skill_name = @Name,
                        proficiency_level = @Level,
                        years_of_experience = @Years,
                        certificate_name = @CertName,
                        certificate_image_path = @ImgPath,
                        certificate_issued_date = @CertDate,
                        updated_at = GETDATE()
                    WHERE skill_id = @Id AND employee_id = @Emp",
                    new[]
                    {
                        new SqlParameter("@Name", name),
                        new SqlParameter("@Level", level),
                        new SqlParameter("@Years", (object)years ?? DBNull.Value),
                        new SqlParameter("@CertName", string.IsNullOrEmpty(certName) ? (object)DBNull.Value : certName),
                        new SqlParameter("@ImgPath", string.IsNullOrEmpty(savedImagePath) ? (object)DBNull.Value : savedImagePath),
                        new SqlParameter("@CertDate", (object)certDate ?? DBNull.Value),
                        new SqlParameter("@Id", skillId),
                        new SqlParameter("@Emp", EmpId)
                    });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Edit Skill', 'Employee updated a skill record')",
                        new[] { new SqlParameter("@UId", userId), new SqlParameter("@EId", EmpId) });
                }
                catch { }

                string publicImgPath = string.IsNullOrEmpty(savedImagePath) ? null : ResolveUrl(savedImagePath);

                Response.Write("{\"ok\":true,\"skill_id\":" + skillId +
                               ",\"certificate_image_path\":" + new JavaScriptSerializer().Serialize(publicImgPath) + "}");
            }
            catch (Exception ex)
            {
                Response.StatusCode = 400;
                Response.Write("{\"error\":" + new JavaScriptSerializer().Serialize(ex.Message) + "}");
            }
            Response.End();
        }

        private void ServeDelete()
        {
            Response.ContentType = "application/json";
            if (!string.Equals(Request.HttpMethod, "POST", StringComparison.OrdinalIgnoreCase))
            {
                Response.StatusCode = 405;
                Response.Write("{\"error\":\"POST required\"}");
                Response.End();
                return;
            }

            try
            {
                int skillId;
                if (!int.TryParse(Request.QueryString["deleteId"], out skillId))
                    throw new Exception("Invalid id");

                var check = DatabaseHelper.ExecuteQuery(
                    "SELECT certificate_image_path FROM employee_skills WHERE skill_id = @Id AND employee_id = @Emp",
                    new[] { new SqlParameter("@Id", skillId), new SqlParameter("@Emp", EmpId) });
                if (check.Rows.Count == 0)
                    throw new Exception("Skill not found or not yours");

                string imgPath = check.Rows[0]["certificate_image_path"] == DBNull.Value
                    ? null
                    : check.Rows[0]["certificate_image_path"].ToString();

                DatabaseHelper.ExecuteNonQuery(
                    "DELETE FROM employee_skills WHERE skill_id = @Id AND employee_id = @Emp",
                    new[] { new SqlParameter("@Id", skillId), new SqlParameter("@Emp", EmpId) });

                if (!string.IsNullOrEmpty(imgPath))
                {
                    try
                    {
                        string physical = Server.MapPath(imgPath);
                        if (File.Exists(physical)) File.Delete(physical);
                    }
                    catch { }
                }

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Delete Skill', 'Employee removed a skill record')",
                        new[] { new SqlParameter("@UId", userId), new SqlParameter("@EId", EmpId) });
                }
                catch { }

                Response.Write("{\"ok\":true}");
            }
            catch (Exception ex)
            {
                Response.StatusCode = 400;
                Response.Write("{\"error\":" + new JavaScriptSerializer().Serialize(ex.Message) + "}");
            }
            Response.End();
        }

        private string SaveDataUrlImage(string dataUrl)
        {
            int comma = dataUrl.IndexOf(',');
            if (comma < 0) throw new Exception("Invalid image data");

            string header = dataUrl.Substring(0, comma).ToLowerInvariant();
            string base64 = dataUrl.Substring(comma + 1);

            if (header.Contains("audio/") || header.Contains("video/"))
                throw new Exception("MP3 and MP4 audio/video files cannot be uploaded.");

            string ext;
            if (header.Contains("image/jpeg") || header.Contains("image/jpg")) ext = ".jpg";
            else if (header.Contains("image/png")) ext = ".png";
            else if (header.Contains("image/gif")) ext = ".gif";
            else if (header.Contains("image/webp")) ext = ".webp";
            else throw new Exception("Unsupported image format. Use JPG, PNG, GIF, or WEBP.");

            byte[] bytes = Convert.FromBase64String(base64);
            if (bytes.Length > MaxImageBytes)
                throw new Exception("Image is too large (max 2 MB)");

            string physicalFolder = Server.MapPath(UploadFolder);
            if (!Directory.Exists(physicalFolder)) Directory.CreateDirectory(physicalFolder);

            string fileName = "skill_" + EmpId + "_" + Guid.NewGuid().ToString("N") + ext;
            string physicalPath = Path.Combine(physicalFolder, fileName);
            File.WriteAllBytes(physicalPath, bytes);

            return UploadFolder + fileName;
        }

        private static string GetStr(Dictionary<string, object> dict, string key)
        {
            if (dict == null || !dict.ContainsKey(key)) return null;
            var v = dict[key];
            return v == null ? null : v.ToString().Trim();
        }

        protected void btnSaveSkill_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtSkillName.Text) || string.IsNullOrEmpty(ddlProficiency.SelectedValue))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    "Swal.fire('Error', 'Skill Name and Proficiency are required.', 'error');", true);
                return;
            }

            try
            {
                string savedImgPath = null;
                if (fuCertificate.HasFile)
                {
                    string origName = fuCertificate.FileName;
                    string contentType = fuCertificate.PostedFile.ContentType;

                    if (ValidationHelper.IsBlockedMediaFile(origName, contentType))
                        throw new Exception("MP3 and MP4 audio/video files cannot be uploaded.");

                    if (!ValidationHelper.IsValidImageFile(origName, contentType))
                        throw new Exception("Only JPG, PNG, GIF, or WEBP images are allowed.");

                    if (fuCertificate.PostedFile.ContentLength > MaxImageBytes)
                        throw new Exception("Image is too large (max 2 MB)");

                    string ext = Path.GetExtension(origName).ToLowerInvariant();
                    string physicalFolder = Server.MapPath(UploadFolder);
                    if (!Directory.Exists(physicalFolder)) Directory.CreateDirectory(physicalFolder);

                    string fileName = "skill_" + EmpId + "_" + Guid.NewGuid().ToString("N") + ext;
                    string physicalPath = Path.Combine(physicalFolder, fileName);
                    fuCertificate.SaveAs(physicalPath);
                    savedImgPath = UploadFolder + fileName;
                }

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
                    new SqlParameter("@Name", txtSkillName.Text.Trim()),
                    new SqlParameter("@Level", ddlProficiency.SelectedValue),
                    new SqlParameter("@Years", string.IsNullOrEmpty(txtYears.Text) ? (object)DBNull.Value : Convert.ToInt32(txtYears.Text)),
                    new SqlParameter("@CertName", string.IsNullOrEmpty(txtCertificateName.Text) ? (object)DBNull.Value : txtCertificateName.Text.Trim()),
                    new SqlParameter("@CertImg", (object)savedImgPath ?? DBNull.Value),
                    new SqlParameter("@CertDate", string.IsNullOrEmpty(txtCertificateDate.Text) ? (object)DBNull.Value : txtCertificateDate.Text)
                });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Add Skill', 'Employee added a skill record')",
                        new[] { new SqlParameter("@UId", userId), new SqlParameter("@EId", EmpId) });
                }
                catch { }

                txtSkillName.Text = "";
                txtYears.Text = "";
                txtCertificateName.Text = "";
                txtCertificateDate.Text = "";
                ddlProficiency.SelectedIndex = 0;

                LoadSkills();

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Added!', text:'Skill added successfully.', confirmButtonColor:'#2563eb'}).then(()=>{ bootstrap.Modal.getOrCreateInstance(document.getElementById('addSkillModal')).hide(); });", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    $"Swal.fire('Error', {new JavaScriptSerializer().Serialize(ex.Message)}, 'error');", true);
            }
        }
    }
}