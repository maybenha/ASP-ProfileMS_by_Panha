using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class MyDocuments : System.Web.UI.Page
    {
        private static readonly byte[] TokenSalt = Encoding.UTF8.GetBytes("BophaKhmerDoc#2026");

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireLogin(this);
            if (Session["EmployeeId"] == null) { Response.Redirect("EmployeeHome.aspx"); return; }

            if (Request.QueryString["preview"] != null) { ServeFile(false); return; }
            if (Request.QueryString["download"] != null) { ServeFile(true); return; }
            if (Request.QueryString["metaId"] != null) { ServeMetadataJson(); return; }
            if (Request.QueryString["saveId"] != null) { ServeSave(); return; }
            if (Request.QueryString["deleteId"] != null) { ServeDelete(); return; }

            if (!IsPostBack)
            {
                BindDocs();
                BindDeptDocs();
            }
        }

        private string GetEmployeeDepartment(string empId)
        {
            DataTable deptDt = DatabaseHelper.ExecuteQuery(@"
                SELECT TOP 1 department
                FROM employment_records
                WHERE employee_id = @EmpId
                ORDER BY CASE WHEN employment_status = 'Active' THEN 0 ELSE 1 END, start_date DESC, employment_id DESC",
                new[] { new SqlParameter("@EmpId", empId) });

            return (deptDt.Rows.Count > 0 && deptDt.Rows[0]["department"] != DBNull.Value)
                ? deptDt.Rows[0]["department"].ToString().Trim()
                : "";
        }

        private void BindDocs()
        {
            string empId = Session["EmployeeId"].ToString();
            DataTable dt = DatabaseHelper.ExecuteQuery(
                "SELECT * FROM documents WHERE employee_id = @Id ORDER BY uploaded_at DESC",
                new[] { new SqlParameter("@Id", empId) });

            if (dt.Rows.Count > 0)
            {
                rptDocs.DataSource = dt;
                rptDocs.DataBind();
                lblEmpty.Visible = false;
            }
            else
            {
                rptDocs.DataSource = null;
                rptDocs.DataBind();
                lblEmpty.Visible = true;
            }
        }

        private void BindDeptDocs()
        {
            string empId = Session["EmployeeId"].ToString();
            string currentDept = GetEmployeeDepartment(empId);

            if (string.IsNullOrEmpty(currentDept))
            {
                litDeptName.Text = "Unassigned";
                rptDeptDocs.DataSource = null;
                rptDeptDocs.DataBind();
                lblDeptEmpty.Visible = true;
                return;
            }

            litDeptName.Text = HttpUtility.HtmlEncode(currentDept);

            string query = @"
                SELECT d.*,
                       LTRIM(RTRIM(ISNULL(e.first_name, '') + ' ' + ISNULL(e.last_name, ''))) AS owner_name
                FROM documents d
                INNER JOIN employees e ON d.employee_id = e.employee_id
                INNER JOIN (
                    SELECT employee_id, department,
                           ROW_NUMBER() OVER (
                               PARTITION BY employee_id
                               ORDER BY CASE WHEN employment_status = 'Active' THEN 0 ELSE 1 END, start_date DESC, employment_id DESC
                           ) AS rn
                    FROM employment_records
                ) er ON er.employee_id = d.employee_id AND er.rn = 1
                WHERE er.department = @Dept
                  AND d.employee_id <> @EmpId
                ORDER BY d.uploaded_at DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(query, new[]
            {
                new SqlParameter("@Dept", currentDept),
                new SqlParameter("@EmpId", empId)
            });

            if (dt.Rows.Count > 0)
            {
                rptDeptDocs.DataSource = dt;
                rptDeptDocs.DataBind();
                lblDeptEmpty.Visible = false;
            }
            else
            {
                rptDeptDocs.DataSource = null;
                rptDeptDocs.DataBind();
                lblDeptEmpty.Visible = true;
            }
        }

        // ==========================================
        // MASKED FILE NAME & TOKENIZED URL HELPERS
        // ==========================================
        public string GetMaskedFileName(object docIdObj, object origNameObj, object fileExtObj)
        {
            string docId = docIdObj == null ? "0" : docIdObj.ToString();
            string origName = origNameObj == null ? "" : origNameObj.ToString();
            string ext = fileExtObj == null ? "" : fileExtObj.ToString().Trim().ToLowerInvariant();
            if (!string.IsNullOrEmpty(ext) && !ext.StartsWith(".")) ext = "." + ext;

            using (var sha = SHA256.Create())
            {
                byte[] hash = sha.ComputeHash(Encoding.UTF8.GetBytes("BophaKhmerMask|" + docId + "|" + origName));
                var sb = new StringBuilder(8);
                for (int i = 0; i < 4; i++)
                    sb.Append(hash[i].ToString("X2"));
                return "ENC-" + sb + ext;
            }
        }

        public string GetPreviewUrl(object docIdObj)
        {
            int docId;
            if (docIdObj == null || !int.TryParse(docIdObj.ToString(), out docId)) return "#";
            return ResolveUrl("~/MyDocuments.aspx?preview=" + HttpUtility.UrlEncode(EncodeDocToken(docId)));
        }

        public string GetDownloadUrl(object docIdObj)
        {
            int docId;
            if (docIdObj == null || !int.TryParse(docIdObj.ToString(), out docId)) return "#";
            return ResolveUrl("~/MyDocuments.aspx?download=" + HttpUtility.UrlEncode(EncodeDocToken(docId)));
        }

        private static string EncodeDocToken(int docId)
        {
            string raw = docId + ":" + (docId * 7919 + 104729);
            byte[] data = Encoding.UTF8.GetBytes(raw);
            for (int i = 0; i < data.Length; i++)
                data[i] = (byte)(data[i] ^ TokenSalt[i % TokenSalt.Length]);
            return HttpServerUtility.UrlTokenEncode(data);
        }

        private static bool TryDecodeDocToken(string token, out int docId)
        {
            docId = 0;
            if (string.IsNullOrWhiteSpace(token)) return false;
            try
            {
                byte[] data = HttpServerUtility.UrlTokenDecode(token);
                if (data == null || data.Length == 0) return false;
                for (int i = 0; i < data.Length; i++)
                    data[i] = (byte)(data[i] ^ TokenSalt[i % TokenSalt.Length]);
                string raw = Encoding.UTF8.GetString(data);
                var parts = raw.Split(':');
                if (parts.Length != 2) return false;
                int id, chk;
                if (!int.TryParse(parts[0], out id) || !int.TryParse(parts[1], out chk)) return false;
                if (chk != id * 7919 + 104729) return false;
                docId = id;
                return true;
            }
            catch
            {
                return false;
            }
        }

        public string GetFilePreviewHtml(object docIdObj, object fileExt)
        {
            if (docIdObj == null || fileExt == null) return "";

            string ext = fileExt.ToString().ToLower().Replace(".", "");
            string previewUrl = HttpUtility.HtmlAttributeEncode(GetPreviewUrl(docIdObj));

            if (ext == "jpg" || ext == "jpeg" || ext == "png" || ext == "gif" || ext == "webp")
            {
                return $"<img src='{previewUrl}' alt='Preview' />";
            }

            if (ext == "pdf")
            {
                return @"<div class='row-preview-file'>
                    <svg class='file-icon-svg' viewBox='0 0 24 24' fill='none' stroke='#dc2626' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><path d='M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z'></path><polyline points='14 2 14 8 20 8'></polyline><line x1='16' y1='13' x2='8' y2='13'></line><line x1='16' y1='17' x2='8' y2='17'></line><polyline points='10 9 9 9 8 9'></polyline></svg>
                    <span>PDF</span>
                </div>";
            }

            return $@"<div class='row-preview-file'>
                <svg class='file-icon-svg' viewBox='0 0 24 24' fill='none' stroke='#2563eb' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><path d='M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z'></path><polyline points='14 2 14 8 20 8'></polyline><line x1='16' y1='13' x2='8' y2='13'></line><line x1='16' y1='17' x2='8' y2='17'></line></svg>
                <span>{HttpUtility.HtmlEncode(ext.ToUpper())}</span>
            </div>";
        }

        public string GetFileTypeLabel(object fileExt)
        {
            if (fileExt == null) return "Unknown";
            string ext = fileExt.ToString().ToLower().Replace(".", "");

            switch (ext)
            {
                case "pdf": return "PDF Document";
                case "jpg":
                case "jpeg":
                case "png": return "Image";
                case "zip":
                case "rar": return "Compressed Archive";
                case "doc":
                case "docx": return "Word Document";
                case "xls":
                case "xlsx": return "Excel Spreadsheet";
                default: return "File";
            }
        }

        // ==========================================
        // SECURE TOKENIZED PREVIEW & DOWNLOAD
        // ==========================================
        private void ServeFile(bool asAttachment)
        {
            string token = Request.QueryString[asAttachment ? "download" : "preview"];
            int docId;
            if (!TryDecodeDocToken(token, out docId))
            {
                Response.StatusCode = 400;
                Response.End();
                return;
            }

            string empId = Session["EmployeeId"].ToString();
            string myDept = GetEmployeeDepartment(empId);

            DataTable dt = DatabaseHelper.ExecuteQuery(@"
                SELECT d.document_id, d.employee_id, d.file_path, d.original_file_name, d.file_extension, er.department
                FROM documents d
                OUTER APPLY (
                    SELECT TOP 1 department
                    FROM employment_records
                    WHERE employee_id = d.employee_id
                    ORDER BY CASE WHEN employment_status = 'Active' THEN 0 ELSE 1 END, start_date DESC, employment_id DESC
                ) er
                WHERE d.document_id = @DocId",
                new[] { new SqlParameter("@DocId", docId) });

            if (dt.Rows.Count == 0)
            {
                Response.StatusCode = 404;
                Response.End();
                return;
            }

            DataRow row = dt.Rows[0];
            string ownerEmpId = row["employee_id"]?.ToString() ?? "";
            string ownerDept = row["department"] == DBNull.Value ? "" : row["department"].ToString().Trim();

            bool isOwner = string.Equals(ownerEmpId, empId, StringComparison.OrdinalIgnoreCase);
            bool isSameDept = !string.IsNullOrEmpty(myDept) && string.Equals(ownerDept, myDept, StringComparison.OrdinalIgnoreCase);

            if (!isOwner && !isSameDept)
            {
                Response.StatusCode = 403;
                Response.End();
                return;
            }

            string dbPath = row["file_path"]?.ToString() ?? "";
            if (string.IsNullOrEmpty(dbPath))
            {
                Response.StatusCode = 404;
                Response.End();
                return;
            }

            string physical = Server.MapPath(dbPath);
            if (!File.Exists(physical))
            {
                Response.StatusCode = 404;
                Response.End();
                return;
            }

            string ext = (row["file_extension"]?.ToString() ?? "").ToLower().Replace(".", "");
            string maskedName = GetMaskedFileName(row["document_id"], row["original_file_name"], ext);

            Response.Clear();
            Response.ContentType = GetMimeType(ext);
            Response.AddHeader("Content-Disposition", (asAttachment ? "attachment" : "inline") + "; filename=\"" + maskedName + "\"");
            Response.TransmitFile(physical);
            Response.End();
        }

        private static string GetMimeType(string ext)
        {
            switch (ext)
            {
                case "pdf": return "application/pdf";
                case "jpg":
                case "jpeg": return "image/jpeg";
                case "png": return "image/png";
                case "gif": return "image/gif";
                case "webp": return "image/webp";
                case "doc": return "application/msword";
                case "docx": return "application/vnd.openxmlformats-officedocument.wordprocessingml.document";
                default: return "application/octet-stream";
            }
        }

        // ==========================================
        // UPLOAD LOGIC
        // ==========================================
        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtDocTitle.Text) || string.IsNullOrEmpty(ddlDocType.SelectedValue) || !fuDocument.HasFile)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    "Swal.fire('Error', 'Title, Type, and File are required.', 'error');", true);
                return;
            }

            string origName = fuDocument.FileName;
            string contentType = fuDocument.PostedFile.ContentType;

            if (ValidationHelper.IsBlockedMediaFile(origName, contentType))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "blockedMedia",
                    "Swal.fire('Invalid File Type', 'MP3 and MP4 audio/video files cannot be uploaded.', 'error');", true);
                return;
            }

            if (!ValidationHelper.IsValidFileType(origName, contentType))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "invalidType",
                    "Swal.fire('Invalid File Type', 'Only PDF, DOC, DOCX, JPG, JPEG, and PNG files are allowed.', 'warning');", true);
                return;
            }

            try
            {
                DateTime? expiryDate = null;
                string rawExpiry = Request.Form["uploadExpiryDate"];
                if (!string.IsNullOrWhiteSpace(rawExpiry))
                {
                    DateTime parsed;
                    if (!DateTime.TryParse(rawExpiry, out parsed))
                        throw new Exception("Invalid expiry date.");
                    expiryDate = parsed;
                }

                string empId = Session["EmployeeId"].ToString();
                string ext = Path.GetExtension(origName).ToLowerInvariant();
                string fileName = Guid.NewGuid().ToString() + ext;
                string uploadsDir = Server.MapPath("~/Uploads/");
                if (!Directory.Exists(uploadsDir)) Directory.CreateDirectory(uploadsDir);

                string savePath = Path.Combine(uploadsDir, fileName);
                fuDocument.SaveAs(savePath);

                string query = @"
                    INSERT INTO documents (employee_id, document_type, document_title, expiry_date, file_path, original_file_name, file_extension, file_size, confidentiality_level, uploaded_at, updated_at) 
                    VALUES (@EmpId, @Type, @Title, @ExpiryDate, @Path, @OrigName, @Ext, @Size, 'Internal', GETDATE(), GETDATE())";

                DatabaseHelper.ExecuteNonQuery(query, new[] {
                    new SqlParameter("@EmpId", empId),
                    new SqlParameter("@Type", ddlDocType.SelectedValue),
                    new SqlParameter("@Title", txtDocTitle.Text.Trim()),
                    new SqlParameter("@ExpiryDate", (object)expiryDate ?? DBNull.Value),
                    new SqlParameter("@Path", "~/Uploads/" + fileName),
                    new SqlParameter("@OrigName", origName),
                    new SqlParameter("@Ext", ext),
                    new SqlParameter("@Size", fuDocument.PostedFile.ContentLength)
                });

                string userId = Session["UserId"]?.ToString() ?? "0";
                DatabaseHelper.ExecuteNonQuery(
                    "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Upload Document', 'Employee uploaded a document')",
                    new[] { new SqlParameter("@UId", userId), new SqlParameter("@EId", empId) });

                txtDocTitle.Text = "";
                ddlDocType.SelectedIndex = 0;

                BindDocs();
                BindDeptDocs();

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Uploaded!', text:'Document uploaded successfully.', confirmButtonColor:'#2563eb'}).then(()=>{ bootstrap.Modal.getOrCreateInstance(document.getElementById('uploadDocModal')).hide(); });", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    $"Swal.fire('Error', {new JavaScriptSerializer().Serialize(ex.Message)}, 'error');", true);
            }
        }

        // ==========================================
        // GET METADATA FOR EDIT MODAL (?metaId=) — Own Documents Only
        // ==========================================
        private void ServeMetadataJson()
        {
            Response.ContentType = "application/json";
            int docId;
            if (!int.TryParse(Request.QueryString["metaId"], out docId))
            {
                Response.StatusCode = 400;
                Response.Write("{\"error\":\"Invalid document id\"}");
                Response.End();
                return;
            }

            string empId = Session["EmployeeId"].ToString();
            DataTable dt = DatabaseHelper.ExecuteQuery(
                "SELECT * FROM documents WHERE document_id = @Id AND employee_id = @Emp",
                new[] { new SqlParameter("@Id", docId), new SqlParameter("@Emp", empId) });

            if (dt.Rows.Count == 0)
            {
                Response.StatusCode = 404;
                Response.Write("{\"error\":\"Document not found\"}");
                Response.End();
                return;
            }

            DataRow r = dt.Rows[0];
            var obj = new
            {
                document_id = Convert.ToInt32(r["document_id"]),
                document_title = r["document_title"]?.ToString(),
                document_type = r["document_type"]?.ToString(),
                masked_file_name = GetMaskedFileName(r["document_id"], r["original_file_name"], r["file_extension"]),
                file_extension = r["file_extension"]?.ToString(),
                expiry_date = r["expiry_date"] == DBNull.Value ? "" : Convert.ToDateTime(r["expiry_date"]).ToString("yyyy-MM-dd")
            };

            Response.Write(new JavaScriptSerializer().Serialize(obj));
            Response.End();
        }

        // ==========================================
        // SAVE DOCUMENT EDITS (?saveId=1) — Own Documents Only
        // ==========================================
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
                int docId;
                if (!int.TryParse(Request.Form["document_id"], out docId))
                    throw new Exception("Invalid document id.");

                string title = (Request.Form["document_title"] ?? "").Trim();
                string docType = (Request.Form["document_type"] ?? "").Trim();
                string rawExpiry = (Request.Form["expiry_date"] ?? "").Trim();

                if (string.IsNullOrEmpty(title) || string.IsNullOrEmpty(docType))
                    throw new Exception("Document Title and Document Type are required.");

                DateTime? expiryDate = null;
                if (!string.IsNullOrEmpty(rawExpiry))
                {
                    DateTime parsed;
                    if (!DateTime.TryParse(rawExpiry, out parsed))
                        throw new Exception("Invalid expiry date.");
                    expiryDate = parsed;
                }

                string empId = Session["EmployeeId"].ToString();
                DataTable existing = DatabaseHelper.ExecuteQuery(
                    "SELECT file_path, original_file_name, file_extension, file_size FROM documents WHERE document_id = @Id AND employee_id = @Emp",
                    new[] { new SqlParameter("@Id", docId), new SqlParameter("@Emp", empId) });

                if (existing.Rows.Count == 0)
                    throw new Exception("Document not found or access denied.");

                DataRow oldRow = existing.Rows[0];
                string savedPath = oldRow["file_path"].ToString();
                string origName = oldRow["original_file_name"].ToString();
                string ext = oldRow["file_extension"].ToString();
                long fileSize = oldRow["file_size"] == DBNull.Value ? 0 : Convert.ToInt64(oldRow["file_size"]);

                HttpPostedFile newFile = Request.Files["file"];
                if (newFile != null && newFile.ContentLength > 0)
                {
                    if (ValidationHelper.IsBlockedMediaFile(newFile.FileName, newFile.ContentType))
                        throw new Exception("MP3 and MP4 audio/video files cannot be uploaded.");

                    if (!ValidationHelper.IsValidFileType(newFile.FileName, newFile.ContentType))
                        throw new Exception("Only PDF, DOC, DOCX, JPG, JPEG, and PNG files are allowed.");

                    string newExt = Path.GetExtension(newFile.FileName).ToLowerInvariant();
                    string newFileName = Guid.NewGuid().ToString() + newExt;
                    string uploadsDir = Server.MapPath("~/Uploads/");
                    if (!Directory.Exists(uploadsDir)) Directory.CreateDirectory(uploadsDir);

                    string savePhysical = Path.Combine(uploadsDir, newFileName);
                    newFile.SaveAs(savePhysical);

                    if (!string.IsNullOrEmpty(savedPath))
                    {
                        try
                        {
                            string oldPhysical = Server.MapPath(savedPath);
                            if (File.Exists(oldPhysical)) File.Delete(oldPhysical);
                        }
                        catch { }
                    }

                    savedPath = "~/Uploads/" + newFileName;
                    origName = Path.GetFileName(newFile.FileName);
                    ext = newExt;
                    fileSize = newFile.ContentLength;
                }

                DatabaseHelper.ExecuteNonQuery(@"
                    UPDATE documents SET
                        document_title = @Title,
                        document_type = @Type,
                        expiry_date = @ExpiryDate,
                        file_path = @Path,
                        original_file_name = @OrigName,
                        file_extension = @Ext,
                        file_size = @Size,
                        updated_at = GETDATE()
                    WHERE document_id = @Id AND employee_id = @Emp",
                    new[]
                    {
                        new SqlParameter("@Title", title),
                        new SqlParameter("@Type", docType),
                        new SqlParameter("@ExpiryDate", (object)expiryDate ?? DBNull.Value),
                        new SqlParameter("@Path", savedPath),
                        new SqlParameter("@OrigName", origName),
                        new SqlParameter("@Ext", ext),
                        new SqlParameter("@Size", fileSize),
                        new SqlParameter("@Id", docId),
                        new SqlParameter("@Emp", empId)
                    });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Edit Document', 'Employee updated a document')",
                        new[] { new SqlParameter("@UId", userId), new SqlParameter("@EId", empId) });
                }
                catch { }

                var result = new
                {
                    ok = true,
                    document_id = docId,
                    document_title = title,
                    document_type = docType,
                    expiry_date = expiryDate.HasValue ? expiryDate.Value.ToString("yyyy-MM-dd") : "",
                    expiry_display = expiryDate.HasValue ? expiryDate.Value.ToString("dd MMM yyyy") : "No Expiry",
                    masked_file_name = GetMaskedFileName(docId, origName, ext),
                    preview_url = GetPreviewUrl(docId),
                    download_url = GetDownloadUrl(docId),
                    file_ext = ext.ToLower().Replace(".", ""),
                    format_label = GetFileTypeLabel(ext),
                    preview_html = GetFilePreviewHtml(docId, ext)
                };

                Response.Write(new JavaScriptSerializer().Serialize(result));
            }
            catch (Exception ex)
            {
                Response.StatusCode = 400;
                Response.Write("{\"error\":" + new JavaScriptSerializer().Serialize(ex.Message) + "}");
            }
            Response.End();
        }

        // ==========================================
        // DELETE DOCUMENT (?deleteId=) — Own Documents Only
        // ==========================================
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
                int docId;
                if (!int.TryParse(Request.QueryString["deleteId"], out docId))
                    throw new Exception("Invalid document id");

                string empId = Session["EmployeeId"].ToString();
                var check = DatabaseHelper.ExecuteQuery(
                    "SELECT file_path FROM documents WHERE document_id = @Id AND employee_id = @Emp",
                    new[] { new SqlParameter("@Id", docId), new SqlParameter("@Emp", empId) });

                if (check.Rows.Count == 0)
                    throw new Exception("Document not found or not yours");

                string filePath = check.Rows[0]["file_path"] == DBNull.Value ? null : check.Rows[0]["file_path"].ToString();

                DatabaseHelper.ExecuteNonQuery(
                    "DELETE FROM documents WHERE document_id = @Id AND employee_id = @Emp",
                    new[] { new SqlParameter("@Id", docId), new SqlParameter("@Emp", empId) });

                if (!string.IsNullOrEmpty(filePath))
                {
                    try
                    {
                        string physical = Server.MapPath(filePath);
                        if (File.Exists(physical)) File.Delete(physical);
                    }
                    catch { }
                }

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Delete Document', 'Employee deleted a document')",
                        new[] { new SqlParameter("@UId", userId), new SqlParameter("@EId", empId) });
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
    }
}