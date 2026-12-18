using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.Script.Serialization;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class MyWorkHistory : System.Web.UI.Page
    {
        private string EmpId { get { return Session["EmployeeId"]?.ToString(); } }

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireLogin(this);
            if (string.IsNullOrEmpty(EmpId)) { Response.Redirect("EmployeeHome.aspx"); return; }

            if (Request.QueryString["metaId"] != null) { ServeMetadataJson(); return; }
            if (Request.QueryString["saveId"] != null) { ServeSave(); return; }
            if (Request.QueryString["deleteId"] != null) { ServeDelete(); return; }

            if (!IsPostBack)
            {
                LoadWorkHistory();
            }
        }

        private void LoadWorkHistory()
        {
            try
            {
                string query = @"
                    SELECT work_id, organization_name, position, start_date, end_date, reason_for_leaving
                    FROM work_history
                    WHERE employee_id = @EmpId
                    ORDER BY start_date DESC";

                DataTable dt = DatabaseHelper.ExecuteQuery(query, new[] { new SqlParameter("@EmpId", EmpId) });

                if (dt.Rows.Count > 0)
                {
                    rptWorkHistory.DataSource = dt;
                    rptWorkHistory.DataBind();
                    pnlEmptyState.Visible = false;
                }
                else
                {
                    rptWorkHistory.DataSource = null;
                    rptWorkHistory.DataBind();
                    pnlEmptyState.Visible = true;
                }
            }
            catch (Exception)
            {
                pnlEmptyState.Visible = true;
            }
        }

        private void ServeMetadataJson()
        {
            int workId;
            if (!int.TryParse(Request.QueryString["metaId"], out workId))
            {
                Response.StatusCode = 400;
                Response.ContentType = "application/json";
                Response.Write("{\"error\":\"Invalid id\"}");
                Response.End();
                return;
            }

            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT * FROM work_history WHERE work_id = @Id AND employee_id = @Emp",
                new[] {
                    new SqlParameter("@Id", workId),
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
                work_id = Convert.ToInt32(r["work_id"]),
                employee_id = r["employee_id"]?.ToString(),
                organization_name = r["organization_name"]?.ToString(),
                position = r["position"]?.ToString(),
                start_date = r["start_date"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["start_date"]),
                end_date = r["end_date"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["end_date"]),
                reason_for_leaving = r["reason_for_leaving"] == DBNull.Value ? null : r["reason_for_leaving"].ToString(),
                created_at = r.Table.Columns.Contains("created_at") && r["created_at"] != DBNull.Value
                    ? Convert.ToDateTime(r["created_at"]) : (DateTime?)null,
                updated_at = r.Table.Columns.Contains("updated_at") && r["updated_at"] != DBNull.Value
                    ? Convert.ToDateTime(r["updated_at"]) : (DateTime?)null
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
                if (!input.ContainsKey("work_id")) throw new Exception("Missing work_id");

                int workId = Convert.ToInt32(input["work_id"]);
                string org = GetStr(input, "organization_name");
                string position = GetStr(input, "position");
                string startRaw = GetStr(input, "start_date");
                string endRaw = GetStr(input, "end_date");
                string reason = GetStr(input, "reason_for_leaving");

                if (string.IsNullOrEmpty(org) || string.IsNullOrEmpty(position))
                    throw new Exception("Organization and Position are required");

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
                    "SELECT COUNT(*) AS c FROM work_history WHERE work_id = @Id AND employee_id = @Emp",
                    new[] {
                        new SqlParameter("@Id", workId),
                        new SqlParameter("@Emp", EmpId)
                    });
                if (Convert.ToInt32(check.Rows[0]["c"]) == 0)
                    throw new Exception("Record not found or not yours");

                DatabaseHelper.ExecuteNonQuery(@"
                    UPDATE work_history SET
                        organization_name = @Org,
                        position = @Pos,
                        start_date = @Start,
                        end_date = @End,
                        reason_for_leaving = @Reason,
                        updated_at = GETDATE()
                    WHERE work_id = @Id AND employee_id = @Emp",
                    new[]
                    {
                        new SqlParameter("@Org", org),
                        new SqlParameter("@Pos", position),
                        new SqlParameter("@Start", (object)startDate ?? DBNull.Value),
                        new SqlParameter("@End", (object)endDate ?? DBNull.Value),
                        new SqlParameter("@Reason", string.IsNullOrEmpty(reason) ? (object)DBNull.Value : reason),
                        new SqlParameter("@Id", workId),
                        new SqlParameter("@Emp", EmpId)
                    });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Edit Work History', 'Employee updated a previous work record')",
                        new[] {
                            new SqlParameter("@UId", userId),
                            new SqlParameter("@EId", EmpId)
                        });
                }
                catch { }

                Response.Write("{\"ok\":true,\"work_id\":" + workId + "}");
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
                int workId;
                if (!int.TryParse(Request.QueryString["deleteId"], out workId))
                    throw new Exception("Invalid id");

                var check = DatabaseHelper.ExecuteQuery(
                    "SELECT COUNT(*) AS c FROM work_history WHERE work_id = @Id AND employee_id = @Emp",
                    new[] {
                        new SqlParameter("@Id", workId),
                        new SqlParameter("@Emp", EmpId)
                    });
                if (Convert.ToInt32(check.Rows[0]["c"]) == 0)
                    throw new Exception("Record not found or not yours");

                DatabaseHelper.ExecuteNonQuery(
                    "DELETE FROM work_history WHERE work_id = @Id AND employee_id = @Emp",
                    new[] {
                        new SqlParameter("@Id", workId),
                        new SqlParameter("@Emp", EmpId)
                    });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Delete Work History', 'Employee removed a previous work record')",
                        new[] {
                            new SqlParameter("@UId", userId),
                            new SqlParameter("@EId", EmpId)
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

        protected void btnSaveWork_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtOrgName.Text) || string.IsNullOrWhiteSpace(txtPosition.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    "Swal.fire('Error', 'Organization and Position are required.', 'error');", true);
                return;
            }

            if (!string.IsNullOrEmpty(txtStartDate.Text) && !string.IsNullOrEmpty(txtEndDate.Text))
            {
                if (DateTime.Parse(txtStartDate.Text) > DateTime.Parse(txtEndDate.Text))
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                        "Swal.fire('Error', 'End Date cannot be earlier than Start Date.', 'error');", true);
                    return;
                }
            }

            try
            {
                string query = @"
                    INSERT INTO work_history
                        (employee_id, organization_name, position, start_date, end_date, reason_for_leaving, created_at, updated_at)
                    VALUES
                        (@EmpId, @Org, @Pos, @Start, @End, @Reason, GETDATE(), GETDATE())";

                DatabaseHelper.ExecuteNonQuery(query, new[] {
                    new SqlParameter("@EmpId", EmpId),
                    new SqlParameter("@Org", txtOrgName.Text.Trim()),
                    new SqlParameter("@Pos", txtPosition.Text.Trim()),
                    new SqlParameter("@Start", string.IsNullOrEmpty(txtStartDate.Text) ? (object)DBNull.Value : txtStartDate.Text),
                    new SqlParameter("@End", string.IsNullOrEmpty(txtEndDate.Text) ? (object)DBNull.Value : txtEndDate.Text),
                    new SqlParameter("@Reason", string.IsNullOrEmpty(txtReason.Text) ? (object)DBNull.Value : txtReason.Text.Trim())
                });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Add Work History', 'Employee added a previous work record')",
                        new[] {
                            new SqlParameter("@UId", userId),
                            new SqlParameter("@EId", EmpId)
                        });
                }
                catch { }

                txtOrgName.Text = "";
                txtPosition.Text = "";
                txtStartDate.Text = "";
                txtEndDate.Text = "";
                txtReason.Text = "";

                LoadWorkHistory();

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Added!', text:'Work history added successfully.', confirmButtonColor:'#2563eb'}).then(()=>{ bootstrap.Modal.getOrCreateInstance(document.getElementById('addWorkModal')).hide(); });", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    $"Swal.fire('Error', {new JavaScriptSerializer().Serialize(ex.Message)}, 'error');", true);
            }
        }
    }
}