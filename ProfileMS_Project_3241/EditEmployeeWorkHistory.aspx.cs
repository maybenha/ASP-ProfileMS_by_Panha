using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class EditEmployeeWorkHistory : System.Web.UI.Page
    {
        private string EmpId { get { return Request.QueryString["id"]; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (string.IsNullOrEmpty(EmpId)) { Response.Redirect("EmployeeList.aspx"); return; }

            if (!IsPostBack) { LoadWorkHistory(); }
        }

        private void LoadWorkHistory()
        {
            rptWork.DataSource = DatabaseHelper.ExecuteQuery("SELECT * FROM work_history WHERE employee_id = @Id", new[] { new SqlParameter("@Id", EmpId) });
            rptWork.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                // Get list of existing IDs from the DB
                DataTable existing = DatabaseHelper.ExecuteQuery("SELECT work_id FROM work_history WHERE employee_id = @Id", new[] { new SqlParameter("@Id", EmpId) });
                HashSet<string> existingIds = new HashSet<string>();
                foreach (DataRow row in existing.Rows) existingIds.Add(row["work_id"].ToString());

                // 🔥 Scan form for ALL submitted IDs (both from DB and JS)
                List<string> formIds = GetSubmittedIds("work");

                // 1. Delete rows removed from UI
                foreach (string id in existingIds)
                    if (!formIds.Contains(id))
                        DatabaseHelper.ExecuteNonQuery("DELETE FROM work_history WHERE work_id = @Id", new[] { new SqlParameter("@Id", id) });

                // 2. Insert new rows and UPDATE existing rows
                foreach (string id in formIds)
                {
                    bool isNew = !existingIds.Contains(id);
                    string org = Request.Form[$"work_org_{id}"];
                    if (string.IsNullOrEmpty(org)) continue;

                    string pos = Request.Form[$"work_pos_{id}"];
                    string start = Request.Form[$"work_start_{id}"];
                    string end = Request.Form[$"work_end_{id}"];
                    string reason = Request.Form[$"work_reason_{id}"];

                    if (isNew)
                    {
                        // INSERT
                        string query = @"INSERT INTO work_history (employee_id, organization_name, position, start_date, end_date, reason_for_leaving, created_at, updated_at) 
                                        VALUES (@EmpId, @Org, @Pos, @Start, @End, @Reason, GETDATE(), GETDATE())";
                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@EmpId", EmpId), new SqlParameter("@Org", org), new SqlParameter("@Pos", pos),
                            new SqlParameter("@Start", string.IsNullOrEmpty(start) ? (object)DBNull.Value : start),
                            new SqlParameter("@End", string.IsNullOrEmpty(end) ? (object)DBNull.Value : end),
                            new SqlParameter("@Reason", string.IsNullOrEmpty(reason) ? (object)DBNull.Value : reason)
                        });
                    }
                    else
                    {
                        // UPDATE
                        string query = @"UPDATE work_history SET organization_name = @Org, position = @Pos, start_date = @Start, 
                                        end_date = @End, reason_for_leaving = @Reason, updated_at = GETDATE() WHERE work_id = @Id";
                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@Org", org),
                            new SqlParameter("@Pos", pos),
                            new SqlParameter("@Start", string.IsNullOrEmpty(start) ? (object)DBNull.Value : start),
                            new SqlParameter("@End", string.IsNullOrEmpty(end) ? (object)DBNull.Value : end),
                            new SqlParameter("@Reason", string.IsNullOrEmpty(reason) ? (object)DBNull.Value : reason),
                            new SqlParameter("@Id", id)
                        });
                    }
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Work history saved.', confirmButtonColor:'#d97706'}).then(()=>{ window.location='EmployeeList.aspx'; });", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error", $"Swal.fire('Error', '{ex.Message.Replace("'", "\\'")}', 'error');", true);
            }
        }

        // 🔥 Helper: scan form for submitted IDs (handles both DB rows and JS rows)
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