using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.Script.Serialization;
using System.Web.UI.WebControls;

namespace BophaKhmer
{
    public partial class UploadDocument : System.Web.UI.Page
    {
        private const int MaxFileSizeBytes = 10 * 1024 * 1024; // 10 MB

        private static readonly HashSet<string> PersonalDocumentTypes = new HashSet<string>(StringComparer.OrdinalIgnoreCase)
        {
            "CV / Resume",
            "National ID",
            "National ID Card",
            "Passport",
            "Health Insurance",
            "Degree Certificate",
            "Employment Contract",
            "Birth Certificate"
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (!IsPostBack)
            {
                ddlEmployee.Items.Add(new ListItem("-- Select Employee --", ""));
                foreach (DataRow row in DatabaseHelper.ExecuteQuery("SELECT employee_id, first_name + ' ' + last_name AS name FROM employees ORDER BY first_name, last_name").Rows)
                {
                    ddlEmployee.Items.Add(new ListItem(row["name"] + " (" + row["employee_id"] + ")", row["employee_id"].ToString()));
                }
            }
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            string empId = ddlEmployee.SelectedValue;
            string title = txtTitle.Text.Trim();
            string selectedType = ddlType.SelectedValue;
            string finalType = string.Equals(selectedType, "Other", StringComparison.OrdinalIgnoreCase)
                ? txtOtherType.Text.Trim()
                : selectedType;

            if (string.IsNullOrEmpty(empId) ||
                string.IsNullOrWhiteSpace(title) ||
                string.IsNullOrEmpty(selectedType) ||
                string.Equals(selectedType, "Personal Document", StringComparison.OrdinalIgnoreCase) ||
                string.IsNullOrWhiteSpace(finalType) ||
                !fuDocument.HasFile)
            {
                ClientScript.RegisterStartupScript(GetType(), "req",
                    "Swal.fire({icon:'warning', title:'Missing Fields', text:'Employee, Document Title, Document Type, and File are required.', heightAuto:false, scrollbarPadding:false});", true);
                return;
            }

            DateTime? expiryDate = null;
            if (!string.IsNullOrWhiteSpace(txtExpiry.Text))
            {
                if (!DateTime.TryParse(txtExpiry.Text, out DateTime parsedExpiry))
                {
                    ClientScript.RegisterStartupScript(GetType(), "badDate",
                        "Swal.fire({icon:'error', title:'Invalid Expiry Date', text:'Please select a valid expiry date.', heightAuto:false, scrollbarPadding:false});", true);
                    return;
                }
                expiryDate = parsedExpiry;
            }

            string origName = Path.GetFileName(fuDocument.FileName);
            string contentType = fuDocument.PostedFile.ContentType;

            if (ValidationHelper.IsBlockedMediaFile(origName, contentType))
            {
                ClientScript.RegisterStartupScript(GetType(), "blockedMedia",
                    "Swal.fire({icon:'error', title:'MP3 & MP4 Not Allowed', text:'Audio and video files (.mp3, .mp4) cannot be uploaded.', heightAuto:false, scrollbarPadding:false});", true);
                return;
            }

            if (!ValidationHelper.IsValidFileType(origName, contentType))
            {
                ClientScript.RegisterStartupScript(GetType(), "invalidType",
                    "Swal.fire({icon:'warning', title:'Unsupported File Type', text:'Only PDF, DOC, DOCX, JPG, JPEG, and PNG files are allowed.', heightAuto:false, scrollbarPadding:false});", true);
                return;
            }

            if (fuDocument.PostedFile.ContentLength > MaxFileSizeBytes)
            {
                ClientScript.RegisterStartupScript(GetType(), "tooBig",
                    "Swal.fire({icon:'warning', title:'File Too Large', text:'Maximum allowed file size is 10 MB.', heightAuto:false, scrollbarPadding:false});", true);
                return;
            }

            try
            {
                bool isPersonalDoc = PersonalDocumentTypes.Contains(finalType);
                string ext = Path.GetExtension(origName).ToLowerInvariant();
                string fileName = Guid.NewGuid().ToString() + ext;

                string relDir = isPersonalDoc ? "~/Uploads/Personal/" : "~/Uploads/";
                string uploadsDir = Server.MapPath(relDir);
                if (!Directory.Exists(uploadsDir)) Directory.CreateDirectory(uploadsDir);

                string savePath = Path.Combine(uploadsDir, fileName);
                fuDocument.SaveAs(savePath);

                string insertSql = isPersonalDoc
                    ? @"INSERT INTO personal_documents (employee_id, document_type, document_title, file_path, original_file_name, file_extension, file_size, confidentiality_level, expiry_date, uploaded_by)
                        VALUES (@EmpId, @Type, @Title, @Path, @OrigName, @Ext, @Size, @Conf, @Expiry, @UploadedBy)"
                    : @"INSERT INTO documents (employee_id, document_type, document_title, file_path, original_file_name, file_extension, file_size, confidentiality_level, expiry_date, uploaded_by)
                        VALUES (@EmpId, @Type, @Title, @Path, @OrigName, @Ext, @Size, @Conf, @Expiry, @UploadedBy)";

                DatabaseHelper.ExecuteNonQuery(insertSql, new[] {
                    new SqlParameter("@EmpId", empId),
                    new SqlParameter("@Type", finalType),
                    new SqlParameter("@Title", title),
                    new SqlParameter("@Path", relDir + fileName),
                    new SqlParameter("@OrigName", origName),
                    new SqlParameter("@Ext", ext),
                    new SqlParameter("@Size", fuDocument.PostedFile.ContentLength),
                    new SqlParameter("@Conf", ddlConfidentiality.SelectedValue),
                    new SqlParameter("@Expiry", expiryDate.HasValue ? (object)expiryDate.Value : DBNull.Value),
                    new SqlParameter("@UploadedBy", AuthHelper.UserId)
                });

                try
                {
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description, ip_address) VALUES (@UserId, @EmpId, @Action, @Desc, @IP)",
                        new[] {
                            new SqlParameter("@UserId", AuthHelper.UserId),
                            new SqlParameter("@EmpId", empId),
                            new SqlParameter("@Action", isPersonalDoc ? "Upload Personal Document" : "Upload Document"),
                            new SqlParameter("@Desc", $"Uploaded '{title}' ({finalType}) for {empId}"),
                            new SqlParameter("@IP", Request.UserHostAddress ?? "")
                        });
                }
                catch { }

                ClientScript.RegisterStartupScript(GetType(), "s",
                    "Swal.fire({icon:'success', title:'Success', text:'Document uploaded!', heightAuto:false, scrollbarPadding:false}).then(()=>location.href='DocumentList.aspx');", true);
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(GetType(), "e",
                    $"Swal.fire({{icon:'error', title:'Error', text:{new JavaScriptSerializer().Serialize(ex.Message)}, heightAuto:false, scrollbarPadding:false}});", true);
            }
        }
    }
}