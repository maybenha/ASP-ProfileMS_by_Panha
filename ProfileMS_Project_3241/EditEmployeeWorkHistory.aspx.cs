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
                List<string> formIds = GetSubmittedIds("work");

                // Validate all submitted rows first
                foreach (string id in formIds)
                {
                    string org = Request.Form[$"work_org_{id}"]?.Trim();
                    string pos = Request.Form[$"work_pos_{id}"]?.Trim();
                    string start = Request.Form[$"work_start_{id}"]?.Trim();
                    string end = Request.Form[$"work_end_{id}"]?.Trim();
                    string reason = Request.Form[$"work_reason_{id}"]?.Trim();

                    if (string.IsNullOrEmpty(org) || string.IsNullOrEmpty(pos) || string.IsNullOrEmpty(start) ||
                        string.IsNullOrEmpty(end) || string.IsNullOrEmpty(reason))
                    {
                        ShowAlert("All fields are required for every work history entry.");
                        return;
                    }

                    if (!DateTime.TryParse(start, out DateTime startDt) || !DateTime.TryParse(end, out DateTime endDt))
                    {
                        ShowAlert("Please enter valid Start Date and End Date for all work history entries.");
                        return;
                    }

                    if (endDt.Date < startDt.Date)
                    {
                        ShowAlert("End Date cannot be earlier than Start Date in work history.");
                        return;
                    }
                }

                DataTable existing = DatabaseHelper.ExecuteQuery("SELECT work_id FROM work_history WHERE employee_id = @Id", new[] { new SqlParameter("@Id", EmpId) });
                HashSet<string> existingIds = new HashSet<string>();
                foreach (DataRow row in existing.Rows) existingIds.Add(row["work_id"].ToString());

                foreach (string id in existingIds)
                    if (!formIds.Contains(id))
                        DatabaseHelper.ExecuteNonQuery("DELETE FROM work_history WHERE work_id = @Id", new[] { new SqlParameter("@Id", id) });

                foreach (string id in formIds)
                {
                    bool isNew = !existingIds.Contains(id);
                    string org = Request.Form[$"work_org_{id}"].Trim();
                    string pos = Request.Form[$"work_pos_{id}"].Trim();
                    DateTime startDt = DateTime.Parse(Request.Form[$"work_start_{id}"].Trim());
                    DateTime endDt = DateTime.Parse(Request.Form[$"work_end_{id}"].Trim());
                    string reason = Request.Form[$"work_reason_{id}"].Trim();

                    if (isNew)
                    {
                        string query = @"INSERT INTO work_history (employee_id, organization_name, position, start_date, end_date, reason_for_leaving, created_at, updated_at) 
                                        VALUES (@EmpId, @Org, @Pos, @Start, @End, @Reason, GETDATE(), GETDATE())";
                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@EmpId", EmpId),
                            new SqlParameter("@Org", org),
                            new SqlParameter("@Pos", pos),
                            new SqlParameter("@Start", startDt),
                            new SqlParameter("@End", endDt),
                            new SqlParameter("@Reason", reason)
                        });
                    }
                    else
                    {
                        string query = @"UPDATE work_history SET organization_name = @Org, position = @Pos, start_date = @Start, 
                                        end_date = @End, reason_for_leaving = @Reason, updated_at = GETDATE() WHERE work_id = @Id";
                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@Org", org),
                            new SqlParameter("@Pos", pos),
                            new SqlParameter("@Start", startDt),
                            new SqlParameter("@End", endDt),
                            new SqlParameter("@Reason", reason),
                            new SqlParameter("@Id", id)
                        });
                    }
                }

                LoadWorkHistory();

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Work history updated.', confirmButtonColor:'#d97706', heightAuto:false, scrollbarPadding:false});", true);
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