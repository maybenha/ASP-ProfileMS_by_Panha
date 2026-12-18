using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BophaKhmer
{
    public partial class MyEmployment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireLogin(this);
            if (Session["EmployeeId"] == null)
            {
                Response.Redirect("EmployeeHome.aspx", true);
                return;
            }

            bool isAdmin = IsAdmin();
            phEditButton.Visible = isAdmin;
            phEditModal.Visible = isAdmin;
            phEditScript.Visible = isAdmin;

            if (!IsPostBack)
            {
                if (isAdmin)
                {
                    LoadDepartments();
                }
                LoadEmploymentData(isAdmin);
            }
        }

        private bool IsAdmin()
        {
            string role = Session["Role"] as string;

            if (string.IsNullOrWhiteSpace(role) && Session["UserId"] != null)
            {
                object dbRole = DatabaseHelper.ExecuteScalar(
                    "SELECT role FROM users WHERE user_id = @UserId",
                    new[] { new SqlParameter("@UserId", Convert.ToInt32(Session["UserId"])) });

                role = dbRole != null && dbRole != DBNull.Value ? dbRole.ToString() : string.Empty;
                if (!string.IsNullOrWhiteSpace(role))
                {
                    Session["Role"] = role;
                }
            }

            return string.Equals(role?.Trim(), "Admin", StringComparison.OrdinalIgnoreCase);
        }

        private void LoadDepartments()
        {
            DataTable dt = DatabaseHelper.ExecuteQuery(
                "SELECT department_name FROM departments WHERE department_status = 'Active' ORDER BY department_name");

            ddlDept.DataSource = dt;
            ddlDept.DataTextField = "department_name";
            ddlDept.DataValueField = "department_name";
            ddlDept.DataBind();
            ddlDept.Items.Insert(0, new ListItem("-- Select Department --", ""));
        }

        private void SetDropdownSafe(DropDownList ddl, string value)
        {
            if (string.IsNullOrWhiteSpace(value)) return;

            ListItem exact = ddl.Items.FindByValue(value);
            if (exact != null)
            {
                ddl.SelectedValue = exact.Value;
                return;
            }

            foreach (ListItem item in ddl.Items)
            {
                if (string.Equals(item.Value, value.Trim(), StringComparison.OrdinalIgnoreCase))
                {
                    ddl.SelectedValue = item.Value;
                    return;
                }
            }

            ddl.Items.Add(new ListItem(value, value));
            ddl.SelectedValue = value;
        }

        private void LoadEmploymentData(bool isAdmin)
        {
            string empId = Session["EmployeeId"].ToString();

            string query = @"
                SELECT TOP 1 position, department, employment_type, employment_status, 
                       start_date, end_date, team, work_location, contract_end_date 
                FROM employment_records 
                WHERE employee_id = @EmpId
                ORDER BY employment_id DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(query, new[] { new SqlParameter("@EmpId", empId) });

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];

                lblPosition.Text = !string.IsNullOrEmpty(row["position"].ToString()) ? row["position"].ToString() : "N/A";
                lblDepartment.Text = !string.IsNullOrEmpty(row["department"].ToString()) ? row["department"].ToString() : "N/A";
                lblEmpType.Text = !string.IsNullOrEmpty(row["employment_type"].ToString()) ? row["employment_type"].ToString() : "N/A";
                lblStatus.Text = !string.IsNullOrEmpty(row["employment_status"].ToString()) ? row["employment_status"].ToString() : "N/A";
                lblTeam.Text = !string.IsNullOrEmpty(row["team"].ToString()) ? row["team"].ToString() : "N/A";
                lblWorkLocation.Text = !string.IsNullOrEmpty(row["work_location"].ToString()) ? row["work_location"].ToString() : "N/A";

                lblStartDate.Text = row["start_date"] != DBNull.Value ? Convert.ToDateTime(row["start_date"]).ToString("dd MMM yyyy") : "N/A";
                lblEndDate.Text = row["end_date"] != DBNull.Value ? Convert.ToDateTime(row["end_date"]).ToString("dd MMM yyyy") : "Present";
                lblContractEndDate.Text = row["contract_end_date"] != DBNull.Value ? Convert.ToDateTime(row["contract_end_date"]).ToString("dd MMM yyyy") : "N/A";

                string status = row["employment_status"].ToString().Trim().ToLower();
                badgeStatus.Attributes["class"] = "badge " + GetStatusBadgeClass(status);

                if (isAdmin)
                {
                    txtPosition.Text = row["position"].ToString();
                    SetDropdownSafe(ddlDept, row["department"].ToString());
                    SetDropdownSafe(ddlEmpType, row["employment_type"].ToString());
                    SetDropdownSafe(ddlEmpStatus, row["employment_status"].ToString());
                    txtTeam.Text = row["team"].ToString();
                    txtWorkLocation.Text = row["work_location"].ToString();

                    txtStartDate.Text = row["start_date"] != DBNull.Value ? Convert.ToDateTime(row["start_date"]).ToString("yyyy-MM-dd") : "";
                    txtEndDate.Text = row["end_date"] != DBNull.Value ? Convert.ToDateTime(row["end_date"]).ToString("yyyy-MM-dd") : "";
                    txtContractEnd.Text = row["contract_end_date"] != DBNull.Value ? Convert.ToDateTime(row["contract_end_date"]).ToString("yyyy-MM-dd") : "";
                }
            }
            else
            {
                lblPosition.Text = "No employment record found.";
                lblDepartment.Text = "-";
                lblEmpType.Text = "-";
                lblStatus.Text = "-";
                lblStartDate.Text = "-";
                lblEndDate.Text = "-";
                lblTeam.Text = "-";
                lblWorkLocation.Text = "-";
                lblContractEndDate.Text = "-";
                badgeStatus.Attributes["class"] = "badge badge-secondary";
            }
        }

        private string GetStatusBadgeClass(string status)
        {
            switch (status)
            {
                case "active":
                case "full-time":
                case "full time":
                    return "badge-active";
                case "on leave":
                case "part-time":
                case "part time":
                    return "badge-warning";
                case "resigned":
                case "terminated":
                    return "badge-danger";
                default:
                    return "badge-secondary";
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            // Server-side authorization guard: Employee role is strictly view-only
            if (!IsAdmin())
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "unauthorized",
                    "Swal.fire({icon:'error', title:'Access Denied', text:'You do not have permission to edit employment details.', heightAuto:false, scrollbarPadding:false});", true);
                return;
            }

            if (string.IsNullOrWhiteSpace(txtPosition.Text) || string.IsNullOrEmpty(ddlDept.SelectedValue))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    "Swal.fire({icon:'error', title:'Error', text:'Position and Department are required.', heightAuto:false, scrollbarPadding:false});", true);
                return;
            }

            if (string.IsNullOrWhiteSpace(txtStartDate.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "errorDate",
                    "Swal.fire({icon:'error', title:'Error', text:'Start Date is required.', heightAuto:false, scrollbarPadding:false});", true);
                return;
            }

            DateTime startDate = Convert.ToDateTime(txtStartDate.Text);
            if (!string.IsNullOrWhiteSpace(txtEndDate.Text) && Convert.ToDateTime(txtEndDate.Text) < startDate)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "errorDateRange",
                    "Swal.fire({icon:'error', title:'Invalid Dates', text:'End Date cannot be earlier than Start Date.', heightAuto:false, scrollbarPadding:false});", true);
                return;
            }

            try
            {
                string empId = Session["EmployeeId"].ToString();

                int existingCount = Convert.ToInt32(DatabaseHelper.ExecuteScalar(
                    "SELECT COUNT(*) FROM employment_records WHERE employee_id = @EmpId",
                    new[] { new SqlParameter("@EmpId", empId) }) ?? 0);

                string query;
                if (existingCount > 0)
                {
                    query = @"
                        UPDATE employment_records SET 
                            position = @Pos, department = @Dept, employment_type = @Type, employment_status = @Status, 
                            start_date = @Start, end_date = @End, team = @Team, work_location = @Loc, contract_end_date = @ContractEnd, updated_at = GETDATE()
                        WHERE employment_id = (
                            SELECT TOP 1 employment_id FROM employment_records WHERE employee_id = @EmpId ORDER BY employment_id DESC
                        )";
                }
                else
                {
                    query = @"
                        INSERT INTO employment_records
                            (employee_id, position, department, employment_type, employment_status, start_date, end_date, team, work_location, contract_end_date)
                        VALUES
                            (@EmpId, @Pos, @Dept, @Type, @Status, @Start, @End, @Team, @Loc, @ContractEnd)";
                }

                DatabaseHelper.ExecuteNonQuery(query, new[] {
                    new SqlParameter("@Pos", txtPosition.Text.Trim()),
                    new SqlParameter("@Dept", ddlDept.SelectedValue),
                    new SqlParameter("@Type", ddlEmpType.SelectedValue),
                    new SqlParameter("@Status", ddlEmpStatus.SelectedValue),
                    new SqlParameter("@Start", startDate),
                    new SqlParameter("@End", string.IsNullOrEmpty(txtEndDate.Text) ? (object)DBNull.Value : Convert.ToDateTime(txtEndDate.Text)),
                    new SqlParameter("@Team", string.IsNullOrEmpty(txtTeam.Text) ? (object)DBNull.Value : txtTeam.Text.Trim()),
                    new SqlParameter("@Loc", string.IsNullOrEmpty(txtWorkLocation.Text) ? (object)DBNull.Value : txtWorkLocation.Text.Trim()),
                    new SqlParameter("@ContractEnd", string.IsNullOrEmpty(txtContractEnd.Text) ? (object)DBNull.Value : Convert.ToDateTime(txtContractEnd.Text)),
                    new SqlParameter("@EmpId", empId)
                });

                object userIdParam = Session["UserId"] != null ? (object)Convert.ToInt32(Session["UserId"]) : DBNull.Value;
                DatabaseHelper.ExecuteNonQuery(
                    "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Update Employment', 'Updated employment details')",
                    new[] { new SqlParameter("@UId", userIdParam), new SqlParameter("@EId", empId) });

                LoadDepartments();
                LoadEmploymentData(true);

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Employment details saved successfully.', confirmButtonColor:'#0d9488', heightAuto:false, scrollbarPadding:false});", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    $"Swal.fire({{icon:'error', title:'Error', text:'{ex.Message.Replace("'", "\\'")}', heightAuto:false, scrollbarPadding:false}});", true);
            }
        }
    }
}