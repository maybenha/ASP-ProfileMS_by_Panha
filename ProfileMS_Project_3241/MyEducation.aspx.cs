using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.Script.Serialization;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class MyEducation : System.Web.UI.Page
    {
        private string EmpId { get { return Session["EmployeeId"]?.ToString(); } }

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireLogin(this);
            if (string.IsNullOrEmpty(EmpId)) { Response.Redirect("EmployeeHome.aspx"); return; }

            if (Request.QueryString["metaId"] != null) { ServeMetadataJson(); return; }
            if (Request.QueryString["saveId"] != null) { ServeSave(); return; }
            if (Request.QueryString["deleteId"] != null) { ServeDelete(); return; }

            if (!IsPostBack) { LoadEducationHistory(); }
        }

        private void LoadEducationHistory()
        {
            try
            {
                string query = @"
                    SELECT edu_id AS education_id,
                           school_name, education_level, major, start_date, end_date
                    FROM education_history
                    WHERE employee_id = @EmpId
                    ORDER BY start_date DESC";
                DataTable dt = DatabaseHelper.ExecuteQuery(query, new[] { new SqlParameter("@EmpId", EmpId) });

                if (dt.Rows.Count > 0)
                {
                    rptEducation.DataSource = dt;
                    rptEducation.DataBind();
                    pnlEmptyState.Visible = false;
                }
                else
                {
                    rptEducation.DataSource = null;
                    rptEducation.DataBind();
                    pnlEmptyState.Visible = true;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError("MyEducation.LoadEducationHistory: " + ex);
                pnlEmptyState.Visible = true;
                ScriptManager.RegisterStartupScript(this, this.GetType(), "eduErr",
                    "console.error('Education load failed: ' + " + new JavaScriptSerializer().Serialize(ex.Message) + ");", true);
            }
        }

        private void ServeMetadataJson()
        {
            int eduId;
            if (!int.TryParse(Request.QueryString["metaId"], out eduId))
            {
                Response.StatusCode = 400;
                Response.ContentType = "application/json";
                Response.Write("{\"error\":\"Invalid id\"}");
                Response.End();
                return;
            }

            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT * FROM education_history WHERE edu_id = @Id AND employee_id = @Emp",
                new[] {
                    new SqlParameter("@Id", eduId),
                    new SqlParameter("@Emp", EmpId)
                });

            Response.ContentType = "application/json";
            if (dt.Rows.Count == 0)
            {
                Response.StatusCode = 404;
                Response.Write("{\"error\":\"Record not found\"}");
                Response.End();
                return;
            }

            DataRow r = dt.Rows[0];
            var obj = new
            {
                education_id = Convert.ToInt32(r["edu_id"]),
                employee_id = r["employee_id"]?.ToString(),
                school_name = r["school_name"]?.ToString(),
                education_level = r["education_level"] == DBNull.Value ? null : r["education_level"].ToString(),
                major = r["major"] == DBNull.Value ? null : r["major"].ToString(),
                start_date = r["start_date"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["start_date"]),
                end_date = r["end_date"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["end_date"]),
                updated_at = r["updated_at"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["updated_at"])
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
                if (!input.ContainsKey("education_id")) throw new Exception("Missing education_id");

                int eduId = Convert.ToInt32(input["education_id"]);
                string school = GetStr(input, "school_name");
                string level = GetStr(input, "education_level");
                string major = GetStr(input, "major");
                string startRaw = GetStr(input, "start_date");
                string endRaw = GetStr(input, "end_date");

                if (string.IsNullOrEmpty(school) || string.IsNullOrEmpty(level))
                    throw new Exception("School and Level are required");

                DateTime? startDate = null, endDate = null;
                if (!string.IsNullOrWhiteSpace(startRaw))
                {
                    DateTime tmp;
                    if (!DateTime.TryParse(startRaw, out tmp)) throw new Exception("Invalid start date");
                    startDate = tmp;
                }
                if (!string.IsNullOrWhiteSpace(endRaw))
                {
                    DateTime tmp;
                    if (!DateTime.TryParse(endRaw, out tmp)) throw new Exception("Invalid end date");
                    endDate = tmp;
                }
                if (startDate.HasValue && endDate.HasValue && startDate.Value > endDate.Value)
                    throw new Exception("End Date cannot be earlier than Start Date");

                var check = DatabaseHelper.ExecuteQuery(
                    "SELECT COUNT(*) AS c FROM education_history WHERE edu_id = @Id AND employee_id = @Emp",
                    new[] { new SqlParameter("@Id", eduId), new SqlParameter("@Emp", EmpId) });
                if (Convert.ToInt32(check.Rows[0]["c"]) == 0)
                    throw new Exception("Record not found or not yours");

                DatabaseHelper.ExecuteNonQuery(@"
                    UPDATE education_history SET
                        school_name = @School,
                        education_level = @Level,
                        major = @Major,
                        start_date = @Start,
                        end_date = @End,
                        updated_at = GETDATE()
                    WHERE edu_id = @Id AND employee_id = @Emp",
                    new[]
                    {
                        new SqlParameter("@School", school),
                        new SqlParameter("@Level", level),
                        new SqlParameter("@Major", string.IsNullOrEmpty(major) ? (object)DBNull.Value : major),
                        new SqlParameter("@Start", (object)startDate ?? DBNull.Value),
                        new SqlParameter("@End", (object)endDate ?? DBNull.Value),
                        new SqlParameter("@Id", eduId),
                        new SqlParameter("@Emp", EmpId)
                    });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Edit Education', 'Employee updated an education record')",
                        new[] { new SqlParameter("@UId", userId), new SqlParameter("@EId", EmpId) });
                }
                catch { }

                Response.Write("{\"ok\":true,\"education_id\":" + eduId + "}");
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
                int eduId;
                if (!int.TryParse(Request.QueryString["deleteId"], out eduId))
                    throw new Exception("Invalid id");

                var check = DatabaseHelper.ExecuteQuery(
                    "SELECT COUNT(*) AS c FROM education_history WHERE edu_id = @Id AND employee_id = @Emp",
                    new[] { new SqlParameter("@Id", eduId), new SqlParameter("@Emp", EmpId) });
                if (Convert.ToInt32(check.Rows[0]["c"]) == 0)
                    throw new Exception("Record not found or not yours");

                DatabaseHelper.ExecuteNonQuery(
                    "DELETE FROM education_history WHERE edu_id = @Id AND employee_id = @Emp",
                    new[] { new SqlParameter("@Id", eduId), new SqlParameter("@Emp", EmpId) });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Delete Education', 'Employee removed an education record')",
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

        private static string GetStr(Dictionary<string, object> dict, string key)
        {
            if (dict == null || !dict.ContainsKey(key)) return null;
            var v = dict[key];
            return v == null ? null : v.ToString().Trim();
        }

        protected void btnSaveEdu_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtSchool.Text) || string.IsNullOrWhiteSpace(ddlLevel.SelectedValue))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    "Swal.fire('Error', 'School / Institution and Education Level are required.', 'error');", true);
                return;
            }

            DateTime? startDate = null;
            DateTime? endDate = null;

            if (!string.IsNullOrWhiteSpace(txtEduStart.Text))
            {
                DateTime tmp;
                if (!DateTime.TryParse(txtEduStart.Text, out tmp))
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                        "Swal.fire('Error', 'Invalid Start Date.', 'error');", true);
                    return;
                }
                startDate = tmp;
            }

            if (!string.IsNullOrWhiteSpace(txtEduEnd.Text))
            {
                DateTime tmp;
                if (!DateTime.TryParse(txtEduEnd.Text, out tmp))
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                        "Swal.fire('Error', 'Invalid End Date.', 'error');", true);
                    return;
                }
                endDate = tmp;
            }

            if (startDate.HasValue && endDate.HasValue && startDate.Value > endDate.Value)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    "Swal.fire('Error', 'End Date cannot be earlier than Start Date.', 'error');", true);
                return;
            }

            try
            {
                string query = @"
            INSERT INTO education_history
                (employee_id, school_name, education_level, major, start_date, end_date, created_at, updated_at)
            VALUES
                (@EmpId, @School, @Level, @Major, @Start, @End, GETDATE(), GETDATE())";

                DatabaseHelper.ExecuteNonQuery(query, new[] {
            new SqlParameter("@EmpId", EmpId),
            new SqlParameter("@School", txtSchool.Text.Trim()),
            new SqlParameter("@Level", ddlLevel.SelectedValue),
            new SqlParameter("@Major", string.IsNullOrWhiteSpace(txtMajor.Text) ? (object)DBNull.Value : txtMajor.Text.Trim()),
            new SqlParameter("@Start", (object)startDate ?? DBNull.Value),
            new SqlParameter("@End", (object)endDate ?? DBNull.Value)
        });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Add Education', 'Employee added an education record')",
                        new[] { new SqlParameter("@UId", userId), new SqlParameter("@EId", EmpId) });
                }
                catch { }

                txtSchool.Text = "";
                txtMajor.Text = "";
                txtEduStart.Text = "";
                txtEduEnd.Text = "";
                ddlLevel.SelectedIndex = 0;

                LoadEducationHistory();

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Added!', text:'Education added successfully.', confirmButtonColor:'#2563eb'}).then(()=>{ bootstrap.Modal.getOrCreateInstance(document.getElementById('addEduModal')).hide(); });", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    $"Swal.fire('Error', {new JavaScriptSerializer().Serialize(ex.Message)}, 'error');", true);
            }
        }
    }
}