using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class EditEmployeeEducation : System.Web.UI.Page
    {
        private string EmpId { get { return Request.QueryString["id"]; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (string.IsNullOrEmpty(EmpId)) { Response.Redirect("EmployeeList.aspx"); return; }

            if (!IsPostBack) { LoadEducation(); }
        }

        private void LoadEducation()
        {
            rptEdu.DataSource = DatabaseHelper.ExecuteQuery("SELECT * FROM education_history WHERE employee_id = @Id", new[] { new SqlParameter("@Id", EmpId) });
            rptEdu.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                // Get list of existing IDs from the DB
                DataTable existing = DatabaseHelper.ExecuteQuery("SELECT edu_id FROM education_history WHERE employee_id = @Id", new[] { new SqlParameter("@Id", EmpId) });
                HashSet<string> existingIds = new HashSet<string>();
                foreach (DataRow row in existing.Rows) existingIds.Add(row["edu_id"].ToString());

                // 🔥 Scan the form for ALL submitted IDs (both from DB and JS)
                List<string> formIds = GetSubmittedIds("edu");

                // 1. Delete rows that were removed from the UI
                foreach (string id in existingIds)
                    if (!formIds.Contains(id))
                        DatabaseHelper.ExecuteNonQuery("DELETE FROM education_history WHERE edu_id = @Id", new[] { new SqlParameter("@Id", id) });

                // 2. Insert NEW rows and UPDATE existing rows
                foreach (string id in formIds)
                {
                    bool isNew = !existingIds.Contains(id);
                    string school = Request.Form[$"edu_school_{id}"];
                    if (string.IsNullOrEmpty(school)) continue;

                    string level = Request.Form[$"edu_level_{id}"];
                    string major = Request.Form[$"edu_major_{id}"];
                    string start = Request.Form[$"edu_start_{id}"];
                    string end = Request.Form[$"edu_end_{id}"];

                    if (isNew)
                    {
                        // INSERT
                        string query = @"INSERT INTO education_history (employee_id, school_name, education_level, major, start_date, end_date, created_at, updated_at) 
                                        VALUES (@EmpId, @School, @Level, @Major, @Start, @End, GETDATE(), GETDATE())";
                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@EmpId", EmpId), new SqlParameter("@School", school), new SqlParameter("@Level", string.IsNullOrEmpty(level) ? (object)DBNull.Value : level),
                            new SqlParameter("@Major", string.IsNullOrEmpty(major) ? (object)DBNull.Value : major),
                            new SqlParameter("@Start", string.IsNullOrEmpty(start) ? (object)DBNull.Value : start),
                            new SqlParameter("@End", string.IsNullOrEmpty(end) ? (object)DBNull.Value : end)
                        });
                    }
                    else
                    {
                        // UPDATE
                        string query = @"UPDATE education_history SET school_name = @School, education_level = @Level, major = @Major, 
                                        start_date = @Start, end_date = @End, updated_at = GETDATE() WHERE edu_id = @Id";
                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@School", school),
                            new SqlParameter("@Level", string.IsNullOrEmpty(level) ? (object)DBNull.Value : level),
                            new SqlParameter("@Major", string.IsNullOrEmpty(major) ? (object)DBNull.Value : major),
                            new SqlParameter("@Start", string.IsNullOrEmpty(start) ? (object)DBNull.Value : start),
                            new SqlParameter("@End", string.IsNullOrEmpty(end) ? (object)DBNull.Value : end),
                            new SqlParameter("@Id", id)
                        });
                    }
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Education history saved.', confirmButtonColor:'#2563eb'}).then(()=>{ window.location='EmployeeList.aspx'; });", true);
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