using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.Script.Serialization;
using System.Web.UI.WebControls;

namespace BophaKhmer
{
    public partial class DocumentList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);

            if (Request.QueryString["metaId"] != null) { ServeMetadataJson(); return; }
            if (Request.QueryString["previewId"] != null) { ServeFile(inline: true); return; }
            if (Request.QueryString["downloadId"] != null) { ServeFile(inline: false); return; }
            if (Request.QueryString["saveId"] != null) { ServeSave(); return; }
            if (Request.QueryString["deleteId"] != null) { ServeDelete(); return; }

            if (!IsPostBack)
            {
                string query = @"
                    SELECT document_id, employee_id, document_type, document_title,
                           file_path, original_file_name, file_extension, file_size,
                           confidentiality_level, issue_date, expiry_date,
                           uploaded_by, uploaded_at, updated_at, document_status,
                           'general' AS doc_source
                    FROM documents
                    UNION ALL
                    SELECT personal_doc_id AS document_id, employee_id, document_type, document_title,
                           file_path, original_file_name, file_extension, file_size,
                           confidentiality_level, issue_date, expiry_date,
                           uploaded_by, uploaded_at, updated_at, document_status,
                           'personal' AS doc_source
                    FROM personal_documents
                    ORDER BY uploaded_at DESC";

                rptDocs.DataSource = DatabaseHelper.ExecuteQuery(query);
                rptDocs.DataBind();
            }
        }

        private static string NormalizeSource(string source)
        {
            return string.Equals(source, "personal", StringComparison.OrdinalIgnoreCase) ? "personal" : "general";
        }

        private void ServeMetadataJson()
        {
            int docId;
            if (!int.TryParse(Request.QueryString["metaId"], out docId))
            {
                Response.StatusCode = 400;
                Response.ContentType = "application/json";
                Response.Write("{\"error\":\"Invalid id\"}");
                Response.End();
                return;
            }

            string source = NormalizeSource(Request.QueryString["source"]);
            string sql = source == "personal"
                ? @"SELECT d.personal_doc_id AS document_id, d.employee_id, d.document_type, d.document_title,
                           d.file_path, d.original_file_name, d.file_extension, d.file_size,
                           d.confidentiality_level, d.issue_date, d.expiry_date,
                           d.uploaded_by, d.uploaded_at, d.updated_at, d.document_status,
                           (e.first_name + ' ' + e.last_name) AS employee_name,
                           (u.username) AS uploaded_by_name
                    FROM personal_documents d
                    LEFT JOIN employees e ON e.employee_id = d.employee_id
                    LEFT JOIN users u ON u.user_id = d.uploaded_by
                    WHERE d.personal_doc_id = @Id"
                : @"SELECT d.document_id, d.employee_id, d.document_type, d.document_title,
                           d.file_path, d.original_file_name, d.file_extension, d.file_size,
                           d.confidentiality_level, d.issue_date, d.expiry_date,
                           d.uploaded_by, d.uploaded_at, d.updated_at, d.document_status,
                           (e.first_name + ' ' + e.last_name) AS employee_name,
                           (u.username) AS uploaded_by_name
                    FROM documents d
                    LEFT JOIN employees e ON e.employee_id = d.employee_id
                    LEFT JOIN users u ON u.user_id = d.uploaded_by
                    WHERE d.document_id = @Id";

            var dt = DatabaseHelper.ExecuteQuery(sql, new[] { new SqlParameter("@Id", docId) });

            Response.ContentType = "application/json";
            if (dt.Rows.Count == 0)
            {
                Response.StatusCode = 404;
                Response.Write("{\"error\":\"Not found\"}");
                Response.End();
                return;
            }

            DataRow r = dt.Rows[0];
            var obj = new
            {
                document_id = Convert.ToInt32(r["document_id"]),
                doc_source = source,
                employee_id = r["employee_id"]?.ToString(),
                employee_name = r["employee_name"] == DBNull.Value ? null : r["employee_name"].ToString(),
                document_type = r["document_type"]?.ToString(),
                document_title = r["document_title"]?.ToString(),
                file_path = r["file_path"]?.ToString(),
                original_file_name = r["original_file_name"]?.ToString(),
                file_extension = r["file_extension"]?.ToString(),
                file_size = r["file_size"] == DBNull.Value ? (int?)null : Convert.ToInt32(r["file_size"]),
                confidentiality_level = r["confidentiality_level"]?.ToString(),
                issue_date = r["issue_date"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["issue_date"]),
                expiry_date = r["expiry_date"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["expiry_date"]),
                uploaded_by = r["uploaded_by"] == DBNull.Value ? (int?)null : Convert.ToInt32(r["uploaded_by"]),
                uploaded_by_name = r["uploaded_by_name"] == DBNull.Value ? null : r["uploaded_by_name"].ToString(),
                uploaded_at = r["uploaded_at"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["uploaded_at"]),
                updated_at = r["updated_at"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["updated_at"]),
                document_status = r["document_status"]?.ToString()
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
                if (!input.ContainsKey("document_id")) throw new Exception("Missing document_id");

                int docId = Convert.ToInt32(input["document_id"]);
                string source = NormalizeSource(GetStr(input, "doc_source"));
                string empId = GetStr(input, "employee_id");
                string title = GetStr(input, "document_title");
                string type = GetStr(input, "document_type");
                string conf = GetStr(input, "confidentiality_level");
                string status = GetStr(input, "document_status");
                string issueRaw = GetStr(input, "issue_date");

                DateTime? issueDate = null;
                if (!string.IsNullOrWhiteSpace(issueRaw))
                {
                    DateTime tmp;
                    if (!DateTime.TryParse(issueRaw, out tmp)) throw new Exception("Invalid issue date");
                    issueDate = tmp;
                }

                if (string.IsNullOrEmpty(empId) || string.IsNullOrEmpty(title) || string.IsNullOrEmpty(type))
                    throw new Exception("Employee ID, Title and Type are required");

                var empCheck = DatabaseHelper.ExecuteQuery(
                    "SELECT COUNT(*) AS c FROM employees WHERE employee_id = @E",
                    new[] { new SqlParameter("@E", empId) });
                if (Convert.ToInt32(empCheck.Rows[0]["c"]) == 0)
                    throw new Exception("Employee ID '" + empId + "' does not exist");

                string updateSql = source == "personal"
                    ? @"UPDATE personal_documents
                        SET employee_id = @Emp,
                            document_title = @Title,
                            document_type = @Type,
                            confidentiality_level = @Conf,
                            document_status = @Status,
                            issue_date = @Issue,
                            updated_at = GETDATE()
                        WHERE personal_doc_id = @Id"
                    : @"UPDATE documents
                        SET employee_id = @Emp,
                            document_title = @Title,
                            document_type = @Type,
                            confidentiality_level = @Conf,
                            document_status = @Status,
                            issue_date = @Issue,
                            updated_at = GETDATE()
                        WHERE document_id = @Id";

                DatabaseHelper.ExecuteNonQuery(updateSql, new[]
                {
                    new SqlParameter("@Emp", empId),
                    new SqlParameter("@Title", title),
                    new SqlParameter("@Type", type),
                    new SqlParameter("@Conf", (object)conf ?? DBNull.Value),
                    new SqlParameter("@Status", (object)status ?? DBNull.Value),
                    new SqlParameter("@Issue", (object)issueDate ?? DBNull.Value),
                    new SqlParameter("@Id", docId)
                });

                Response.Write("{\"ok\":true,\"document_id\":" + docId + ",\"doc_source\":\"" + source + "\"}");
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
                int docId;
                if (!int.TryParse(Request.QueryString["deleteId"], out docId))
                    throw new Exception("Invalid document id");

                string source = NormalizeSource(Request.QueryString["source"]);

                string selectSql = source == "personal"
                    ? "SELECT employee_id, document_title, file_path FROM personal_documents WHERE personal_doc_id = @Id"
                    : "SELECT employee_id, document_title, file_path FROM documents WHERE document_id = @Id";

                var dt = DatabaseHelper.ExecuteQuery(selectSql, new[] { new SqlParameter("@Id", docId) });
                if (dt.Rows.Count == 0)
                    throw new Exception("Document not found");

                string empId = dt.Rows[0]["employee_id"]?.ToString() ?? "";
                string docTitle = dt.Rows[0]["document_title"]?.ToString() ?? "";
                string filePath = dt.Rows[0]["file_path"] == DBNull.Value ? null : dt.Rows[0]["file_path"].ToString();

                string deleteSql = source == "personal"
                    ? "DELETE FROM personal_documents WHERE personal_doc_id = @Id"
                    : "DELETE FROM documents WHERE document_id = @Id";

                DatabaseHelper.ExecuteNonQuery(deleteSql, new[] { new SqlParameter("@Id", docId) });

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
                    string action = source == "personal" ? "Delete Personal Document" : "Delete Document";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description, ip_address) VALUES (@UId, @EId, @Action, @Desc, @IP)",
                        new[] {
                            new SqlParameter("@UId", AuthHelper.UserId),
                            new SqlParameter("@EId", empId),
                            new SqlParameter("@Action", action),
                            new SqlParameter("@Desc", $"Deleted {source} document '{docTitle}' (#{docId})"),
                            new SqlParameter("@IP", Request.UserHostAddress ?? "")
                        });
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

        private static string GetStr(Dictionary<string, object> dict, string key)
        {
            if (dict == null || !dict.ContainsKey(key)) return null;
            var v = dict[key];
            return v == null ? null : v.ToString().Trim();
        }

        private void ServeFile(bool inline)
        {
            string rawId = inline ? Request.QueryString["previewId"] : Request.QueryString["downloadId"];
            int docId;
            if (!int.TryParse(rawId, out docId))
            {
                Response.StatusCode = 400;
                Response.End();
                return;
            }

            string source = NormalizeSource(Request.QueryString["source"]);
            string sql = source == "personal"
                ? "SELECT file_path, original_file_name, file_extension FROM personal_documents WHERE personal_doc_id = @Id"
                : "SELECT file_path, original_file_name, file_extension FROM documents WHERE document_id = @Id";

            var dt = DatabaseHelper.ExecuteQuery(sql, new[] { new SqlParameter("@Id", docId) });

            if (dt.Rows.Count == 0)
            {
                Response.StatusCode = 404;
                Response.End();
                return;
            }

            string relPath = dt.Rows[0]["file_path"].ToString();
            string originalName = dt.Rows[0]["original_file_name"].ToString();
            string ext = (dt.Rows[0]["file_extension"].ToString() ?? "").ToLowerInvariant().TrimStart('.');

            string physicalPath = Server.MapPath(relPath);
            if (!File.Exists(physicalPath))
            {
                Response.StatusCode = 404;
                Response.End();
                return;
            }

            bool allowInline = inline && IsPreviewable(ext);

            Response.Clear();
            Response.ContentType = GetMime(ext);
            Response.AppendHeader("Content-Disposition",
                (allowInline ? "inline" : "attachment") +
                "; filename=\"" + originalName.Replace("\"", "") + "\"");
            Response.AppendHeader("X-Content-Type-Options", "nosniff");
            Response.TransmitFile(physicalPath);
            Response.End();
        }

        private static bool IsPreviewable(string ext)
        {
            switch (ext)
            {
                case "png":
                case "jpg":
                case "jpeg":
                case "gif":
                case "webp":
                case "bmp":
                case "svg":
                case "pdf":
                case "txt":
                    return true;
                default:
                    return false;
            }
        }

        private static string GetMime(string ext)
        {
            switch (ext)
            {
                case "png": return "image/png";
                case "jpg": case "jpeg": return "image/jpeg";
                case "gif": return "image/gif";
                case "webp": return "image/webp";
                case "bmp": return "image/bmp";
                case "svg": return "image/svg+xml";
                case "pdf": return "application/pdf";
                case "txt": return "text/plain; charset=utf-8";
                case "doc": return "application/msword";
                case "docx": return "application/vnd.openxmlformats-officedocument.wordprocessingml.document";
                case "xls": return "application/vnd.ms-excel";
                case "xlsx": return "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
                default: return "application/octet-stream";
            }
        }

        protected void rptDocs_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Download")
            {
                string rawArg = e.CommandArgument?.ToString() ?? "";
                string docSource = "general";
                int docId = 0;

                if (rawArg.Contains(":"))
                {
                    var parts = rawArg.Split(':');
                    docSource = NormalizeSource(parts[0]);
                    int.TryParse(parts[1], out docId);
                }
                else
                {
                    int.TryParse(rawArg, out docId);
                }

                if (docId <= 0) return;

                string sql = docSource == "personal"
                    ? "SELECT file_path, original_file_name FROM personal_documents WHERE personal_doc_id = @Id"
                    : "SELECT file_path, original_file_name FROM documents WHERE document_id = @Id";

                var dt = DatabaseHelper.ExecuteQuery(sql, new[] { new SqlParameter("@Id", docId) });

                if (dt.Rows.Count > 0)
                {
                    string physicalPath = Server.MapPath(dt.Rows[0]["file_path"].ToString());
                    if (File.Exists(physicalPath))
                    {
                        Response.Clear();
                        Response.ContentType = "application/octet-stream";
                        Response.AppendHeader("Content-Disposition",
                            "attachment; filename=\"" + dt.Rows[0]["original_file_name"] + "\"");
                        Response.TransmitFile(physicalPath);
                        Response.End();
                    }
                }
            }
        }
    }
}