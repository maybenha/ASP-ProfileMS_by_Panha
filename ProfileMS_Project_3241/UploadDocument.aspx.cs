using System;
using System.Data.SqlClient;
using System.IO;
using System.Web.Script.Serialization;
using System.Web.UI.WebControls;

namespace BophaKhmer
{
    public partial class UploadDocument : System.Web.UI.Page
    {
        private const int MaxFileSizeBytes = 10 * 1024 * 1024; // 10 MB

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (!IsPostBack)
            {
                ddlEmployee.Items.Add(new ListItem("-- Select Employee --", ""));
                foreach (System.Data.DataRow row in DatabaseHelper.ExecuteQuery("SELECT employee_id, first_name + ' ' + last_name AS name FROM employees").Rows)
                {
                    ddlEmployee.Items.Add(new ListItem(row["name"] + " (" + row["employee_id"] + ")", row["employee_id"].ToString()));
                }
            }
        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlEmployee.SelectedValue) || string.IsNullOrWhiteSpace(txtTitle.Text) || !fuDocument.HasFile)
            {
                ClientScript.RegisterStartupScript(GetType(), "req",
                    "Swal.fire({icon:'warning', title:'Missing Fields', text:'Employee, Document Title, and File are required.', heightAuto:false, scrollbarPadding:false});", true);
                return;
            }

            string origName = fuDocument.FileName;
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
                string ext = Path.GetExtension(origName).ToLowerInvariant();
                string fileName = Guid.NewGuid().ToString() + ext;
                string uploadsDir = Server.MapPath("~/Uploads/");
                if (!Directory.Exists(uploadsDir)) Directory.CreateDirectory(uploadsDir);

                string savePath = Path.Combine(uploadsDir, fileName);
                fuDocument.SaveAs(savePath);

                DatabaseHelper.ExecuteNonQuery(@"
                    INSERT INTO documents (employee_id, document_type, document_title, file_path, original_file_name, file_extension, file_size, confidentiality_level, expiry_date, uploaded_by) 
                    VALUES (@EmpId, @Type, @Title, @Path, @OrigName, @Ext, @Size, @Conf, @Expiry, @UploadedBy)",
                    new[] {
                        new SqlParameter("@EmpId", ddlEmployee.SelectedValue),
                        new SqlParameter("@Type", ddlType.SelectedValue),
                        new SqlParameter("@Title", txtTitle.Text.Trim()),
                        new SqlParameter("@Path", "~/Uploads/" + fileName),
                        new SqlParameter("@OrigName", origName),
                        new SqlParameter("@Ext", ext),
                        new SqlParameter("@Size", fuDocument.PostedFile.ContentLength),
                        new SqlParameter("@Conf", ddlConfidentiality.SelectedValue),
                        new SqlParameter("@Expiry", string.IsNullOrEmpty(txtExpiry.Text) ? (object)DBNull.Value : txtExpiry.Text),
                        new SqlParameter("@UploadedBy", AuthHelper.UserId)
                    });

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