using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class EditEmployeeFamily : System.Web.UI.Page
    {
        private string EmpId { get { return Request.QueryString["id"]; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (string.IsNullOrEmpty(EmpId)) { Response.Redirect("EmployeeList.aspx"); return; }

            if (!IsPostBack) { LoadFamily(); }
        }

        private void LoadFamily()
        {
            rptFamily.DataSource = DatabaseHelper.ExecuteQuery(
                "SELECT * FROM family_members WHERE employee_id = @Id",
                new[] { new SqlParameter("@Id", EmpId) });
            rptFamily.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                // Existing IDs in DB
                DataTable existing = DatabaseHelper.ExecuteQuery(
                    "SELECT family_id FROM family_members WHERE employee_id = @Id",
                    new[] { new SqlParameter("@Id", EmpId) });
                HashSet<string> existingIds = new HashSet<string>();
                foreach (DataRow row in existing.Rows) existingIds.Add(row["family_id"].ToString());

                // All submitted IDs (from DB rows + JS rows)
                List<string> formIds = GetSubmittedIds("fam");

                // 1. Delete rows removed from the UI
                foreach (string id in existingIds)
                    if (!formIds.Contains(id))
                        DatabaseHelper.ExecuteNonQuery(
                            "DELETE FROM family_members WHERE family_id = @Id",
                            new[] { new SqlParameter("@Id", id) });

                // 2. Insert new rows, update existing rows
                foreach (string id in formIds)
                {
                    bool isNew = !existingIds.Contains(id);
                    string rel = Request.Form[$"fam_rel_{id}"];
                    string name = Request.Form[$"fam_name_{id}"];
                    if (string.IsNullOrEmpty(rel) || string.IsNullOrEmpty(name)) continue;

                    string dob = Request.Form[$"fam_dob_{id}"];
                    string status = Request.Form[$"fam_status_{id}"] ?? "Alive";
                    string addr = Request.Form[$"fam_addr_{id}"];
                    string phone = Request.Form[$"fam_phone_{id}"];
                    string social = Request.Form[$"fam_social_{id}"];
                    bool isEmergency = Request.Form[$"fam_emerg_{id}"] == "true";

                    if (isNew)
                    {
                        string query = @"
                            INSERT INTO family_members
                                (employee_id, relationship, full_name, date_of_birth, life_status,
                                 current_address, phone_number, social_contact,
                                 is_emergency_contact, created_at, updated_at)
                            VALUES
                                (@EmpId, @Rel, @Name, @DOB, @Status,
                                 @Address, @Phone, @Social,
                                 @IsEmergency, GETDATE(), GETDATE())";
                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@EmpId", EmpId),
                            new SqlParameter("@Rel", rel),
                            new SqlParameter("@Name", name),
                            new SqlParameter("@DOB", string.IsNullOrEmpty(dob) ? (object)DBNull.Value : dob),
                            new SqlParameter("@Status", status),
                            new SqlParameter("@Address", string.IsNullOrEmpty(addr) ? (object)DBNull.Value : addr),
                            new SqlParameter("@Phone", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone),
                            new SqlParameter("@Social", string.IsNullOrEmpty(social) ? (object)DBNull.Value : social),
                            new SqlParameter("@IsEmergency", isEmergency)
                        });
                    }
                    else
                    {
                        string query = @"
                            UPDATE family_members SET
                                relationship = @Rel,
                                full_name = @Name,
                                date_of_birth = @DOB,
                                life_status = @Status,
                                current_address = @Address,
                                phone_number = @Phone,
                                social_contact = @Social,
                                is_emergency_contact = @IsEmergency,
                                updated_at = GETDATE()
                            WHERE family_id = @Id";
                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@Rel", rel),
                            new SqlParameter("@Name", name),
                            new SqlParameter("@DOB", string.IsNullOrEmpty(dob) ? (object)DBNull.Value : dob),
                            new SqlParameter("@Status", status),
                            new SqlParameter("@Address", string.IsNullOrEmpty(addr) ? (object)DBNull.Value : addr),
                            new SqlParameter("@Phone", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone),
                            new SqlParameter("@Social", string.IsNullOrEmpty(social) ? (object)DBNull.Value : social),
                            new SqlParameter("@IsEmergency", isEmergency),
                            new SqlParameter("@Id", id)
                        });
                    }
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Family members saved.', confirmButtonColor:'#e11d48'}).then(()=>{ window.location='EmployeeList.aspx'; });", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    $"Swal.fire('Error', '{ex.Message.Replace("'", "\\'")}', 'error');", true);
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