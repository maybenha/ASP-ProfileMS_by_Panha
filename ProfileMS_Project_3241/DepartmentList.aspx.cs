using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BophaKhmer
{
    public partial class DepartmentList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);

            if (Request.QueryString["checkDup"] != null)
            {
                ServeDuplicateCheck();
                return;
            }

            if (!IsPostBack) Bind();
        }

        private void Bind()
        {
            rptDept.DataSource = DatabaseHelper.ExecuteQuery("SELECT * FROM departments ORDER BY department_id DESC");
            rptDept.DataBind();
        }

        private void ServeDuplicateCheck()
        {
            Response.Clear();
            Response.ContentType = "application/json";
            try
            {
                string code = (Request.QueryString["code"] ?? "").Trim();
                string name = (Request.QueryString["name"] ?? "").Trim();
                int excludeId = 0;
                int.TryParse(Request.QueryString["excludeId"], out excludeId);

                bool codeExists = false;
                bool nameExists = false;

                if (!string.IsNullOrEmpty(code))
                {
                    DataTable dtCode = DatabaseHelper.ExecuteQuery(
                        @"SELECT COUNT(*) AS c FROM departments
                          WHERE UPPER(LTRIM(RTRIM(department_code))) = UPPER(@code)
                            AND department_id <> @excludeId",
                        new[] {
                            new SqlParameter("@code", code),
                            new SqlParameter("@excludeId", excludeId)
                        });
                    codeExists = Convert.ToInt32(dtCode.Rows[0]["c"]) > 0;
                }

                if (!string.IsNullOrEmpty(name))
                {
                    DataTable dtName = DatabaseHelper.ExecuteQuery(
                        @"SELECT COUNT(*) AS c FROM departments
                          WHERE LOWER(LTRIM(RTRIM(department_name))) = LOWER(@name)
                            AND department_id <> @excludeId",
                        new[] {
                            new SqlParameter("@name", name),
                            new SqlParameter("@excludeId", excludeId)
                        });
                    nameExists = Convert.ToInt32(dtName.Rows[0]["c"]) > 0;
                }

                Response.Write(new JavaScriptSerializer().Serialize(new
                {
                    codeExists,
                    nameExists
                }));
            }
            catch (Exception ex)
            {
                Response.StatusCode = 400;
                Response.Write(new JavaScriptSerializer().Serialize(new { error = ex.Message }));
            }
            Response.End();
        }

        protected void btnToggle_Click(object sender, EventArgs e)
        {
            try
            {
                LinkButton btn = (LinkButton)sender;
                int departmentId = Convert.ToInt32(btn.CommandArgument);

                var dt = DatabaseHelper.ExecuteQuery(
                    "SELECT department_name, department_status FROM departments WHERE department_id = @id",
                    new[] { new SqlParameter("@id", departmentId) });

                if (dt.Rows.Count > 0)
                {
                    string deptName = dt.Rows[0]["department_name"] == DBNull.Value ? $"#{departmentId}" : dt.Rows[0]["department_name"].ToString();
                    string currentStatus = dt.Rows[0]["department_status"] == DBNull.Value ? "" : dt.Rows[0]["department_status"].ToString().Trim();
                    string newStatus = string.Equals(currentStatus, "Active", StringComparison.OrdinalIgnoreCase) ? "Inactive" : "Active";

                    DatabaseHelper.ExecuteNonQuery(
                        "UPDATE departments SET department_status = @status, updated_at = GETDATE() WHERE department_id = @id",
                        new[] {
                            new SqlParameter("@status", newStatus),
                            new SqlParameter("@id", departmentId)
                        });

                    try
                    {
                        DatabaseHelper.ExecuteNonQuery(
                            "INSERT INTO activity_logs (user_id, action_type, description, ip_address) VALUES (@UserId, @Action, @Desc, @IP)",
                            new[] {
                                new SqlParameter("@UserId", AuthHelper.UserId),
                                new SqlParameter("@Action", newStatus == "Active" ? "Enable Department" : "Disable Department"),
                                new SqlParameter("@Desc", $"Changed department '{deptName}' status to {newStatus}"),
                                new SqlParameter("@IP", Request.UserHostAddress ?? "")
                            });
                    }
                    catch { }

                    Bind();

                    string statusText = newStatus == "Active" ? "Department enabled." : "Department disabled.";
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "toast",
                        $"Swal.fire({{icon:'success', title:'Status Updated', text:'{statusText}', showConfirmButton:false, timer:2000, heightAuto:false, scrollbarPadding:false}});", true);
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    $"Swal.fire({{icon:'error', title:'Error', text:{new JavaScriptSerializer().Serialize(ex.Message)}, heightAuto:false, scrollbarPadding:false}});", true);
            }
        }
    }
}