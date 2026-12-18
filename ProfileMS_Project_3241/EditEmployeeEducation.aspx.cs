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
                List<string> formIds = GetSubmittedIds("edu");

                // Validate all submitted rows first
                foreach (string id in formIds)
                {
                    string school = Request.Form[$"edu_school_{id}"]?.Trim();
                    string level = Request.Form[$"edu_level_{id}"]?.Trim();
                    string major = Request.Form[$"edu_major_{id}"]?.Trim();
                    string start = Request.Form[$"edu_start_{id}"]?.Trim();
                    string end = Request.Form[$"edu_end_{id}"]?.Trim();

                    if (string.IsNullOrEmpty(school) || string.IsNullOrEmpty(level) || string.IsNullOrEmpty(major) ||
                        string.IsNullOrEmpty(start) || string.IsNullOrEmpty(end))
                    {
                        ShowAlert("All fields are required for every education entry.");
                        return;
                    }

                    if (!DateTime.TryParse(start, out DateTime startDt) || !DateTime.TryParse(end, out DateTime endDt))
                    {
                        ShowAlert("Please enter valid Start and End dates for all education entries.");
                        return;
                    }

                    if (endDt.Date < startDt.Date)
                    {
                        ShowAlert("End Date cannot be earlier than Start Date in education history.");
                        return;
                    }
                }

                DataTable existing = DatabaseHelper.ExecuteQuery("SELECT edu_id FROM education_history WHERE employee_id = @Id", new[] { new SqlParameter("@Id", EmpId) });
                HashSet<string> existingIds = new HashSet<string>();
                foreach (DataRow row in existing.Rows) existingIds.Add(row["edu_id"].ToString());

                foreach (string id in existingIds)
                    if (!formIds.Contains(id))
                        DatabaseHelper.ExecuteNonQuery("DELETE FROM education_history WHERE edu_id = @Id", new[] { new SqlParameter("@Id", id) });

                foreach (string id in formIds)
                {
                    bool isNew = !existingIds.Contains(id);
                    string school = Request.Form[$"edu_school_{id}"].Trim();
                    string level = Request.Form[$"edu_level_{id}"].Trim();
                    string major = Request.Form[$"edu_major_{id}"].Trim();
                    DateTime startDt = DateTime.Parse(Request.Form[$"edu_start_{id}"].Trim());
                    DateTime endDt = DateTime.Parse(Request.Form[$"edu_end_{id}"].Trim());

                    if (isNew)
                    {
                        string query = @"INSERT INTO education_history (employee_id, school_name, education_level, major, start_date, end_date, created_at, updated_at) 
                                        VALUES (@EmpId, @School, @Level, @Major, @Start, @End, GETDATE(), GETDATE())";
                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@EmpId", EmpId),
                            new SqlParameter("@School", school),
                            new SqlParameter("@Level", level),
                            new SqlParameter("@Major", major),
                            new SqlParameter("@Start", startDt),
                            new SqlParameter("@End", endDt)
                        });
                    }
                    else
                    {
                        string query = @"UPDATE education_history SET school_name = @School, education_level = @Level, major = @Major, 
                                        start_date = @Start, end_date = @End, updated_at = GETDATE() WHERE edu_id = @Id";
                        DatabaseHelper.ExecuteNonQuery(query, new[] {
                            new SqlParameter("@School", school),
                            new SqlParameter("@Level", level),
                            new SqlParameter("@Major", major),
                            new SqlParameter("@Start", startDt),
                            new SqlParameter("@End", endDt),
                            new SqlParameter("@Id", id)
                        });
                    }
                }

                LoadEducation();

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Education history updated.', confirmButtonColor:'#2563eb', heightAuto:false, scrollbarPadding:false});", true);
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