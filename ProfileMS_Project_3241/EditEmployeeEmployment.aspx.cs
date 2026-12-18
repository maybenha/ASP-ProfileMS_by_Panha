using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BophaKhmer
{
    public partial class EditEmployeeEmployment : System.Web.UI.Page
    {
        private string EmpId { get { return Request.QueryString["id"]; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (string.IsNullOrEmpty(EmpId)) { Response.Redirect("EmployeeList.aspx"); return; }

            if (!IsPostBack) { LoadDepartments(); LoadData(); }
        }

        private void LoadDepartments()
        {
            DataTable dt = DatabaseHelper.ExecuteQuery("SELECT department_name FROM departments WHERE department_status = 'Active'");
            ddlDept.DataSource = dt;
            ddlDept.DataTextField = "department_name";
            ddlDept.DataValueField = "department_name";
            ddlDept.DataBind();
            ddlDept.Items.Insert(0, new ListItem("-- Select Department --", ""));
        }

        private void LoadData()
        {
            DataTable dt = DatabaseHelper.ExecuteQuery("SELECT * FROM employment_records WHERE employee_id = @Id", new[] { new SqlParameter("@Id", EmpId) });
            if (dt.Rows.Count > 0)
            {
                DataRow r = dt.Rows[0];
                txtPosition.Text = r["position"].ToString();
                if (!string.IsNullOrEmpty(r["department"].ToString())) ddlDept.SelectedValue = r["department"].ToString();
                if (!string.IsNullOrEmpty(r["employment_type"].ToString())) ddlEmpType.SelectedValue = r["employment_type"].ToString();
                if (!string.IsNullOrEmpty(r["employment_status"].ToString())) ddlEmpStatus.SelectedValue = r["employment_status"].ToString();
                txtTeam.Text = r["team"].ToString();
                txtWorkLocation.Text = r["work_location"].ToString();
                if (r["start_date"] != DBNull.Value) txtStartDate.Text = Convert.ToDateTime(r["start_date"]).ToString("yyyy-MM-dd");
                if (r["end_date"] != DBNull.Value) txtEndDate.Text = Convert.ToDateTime(r["end_date"]).ToString("yyyy-MM-dd");
                if (r["contract_end_date"] != DBNull.Value) txtContractEnd.Text = Convert.ToDateTime(r["contract_end_date"]).ToString("yyyy-MM-dd");
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string check = "SELECT COUNT(*) FROM employment_records WHERE employee_id = @Id";
                int count = Convert.ToInt32(DatabaseHelper.ExecuteScalar(check, new[] { new SqlParameter("@Id", EmpId) }));

                if (count > 0)
                {
                    string query = @"
                        UPDATE employment_records SET 
                            position = @Pos, department = @Dept, employment_type = @Type, employment_status = @Status, 
                            start_date = @Start, end_date = @End, team = @Team, work_location = @Loc, contract_end_date = @ContractEnd, updated_at = GETDATE()
                        WHERE employee_id = @Id";
                    DatabaseHelper.ExecuteNonQuery(query, new[] {
                        new SqlParameter("@Pos", txtPosition.Text.Trim()),
                        new SqlParameter("@Dept", ddlDept.SelectedValue),
                        new SqlParameter("@Type", ddlEmpType.SelectedValue),
                        new SqlParameter("@Status", ddlEmpStatus.SelectedValue),
                        new SqlParameter("@Start", string.IsNullOrEmpty(txtStartDate.Text) ? (object)DBNull.Value : txtStartDate.Text),
                        new SqlParameter("@End", string.IsNullOrEmpty(txtEndDate.Text) ? (object)DBNull.Value : txtEndDate.Text),
                        new SqlParameter("@Team", string.IsNullOrEmpty(txtTeam.Text) ? (object)DBNull.Value : txtTeam.Text.Trim()),
                        new SqlParameter("@Loc", string.IsNullOrEmpty(txtWorkLocation.Text) ? (object)DBNull.Value : txtWorkLocation.Text.Trim()),
                        new SqlParameter("@ContractEnd", string.IsNullOrEmpty(txtContractEnd.Text) ? (object)DBNull.Value : txtContractEnd.Text),
                        new SqlParameter("@Id", EmpId)
                    });
                }
                else
                {
                    string query = @"
                        INSERT INTO employment_records (employee_id, position, department, employment_type, employment_status, start_date, end_date, team, work_location, contract_end_date) 
                        VALUES (@Id, @Pos, @Dept, @Type, @Status, @Start, @End, @Team, @Loc, @ContractEnd)";
                    DatabaseHelper.ExecuteNonQuery(query, new[] {
                        new SqlParameter("@Id", EmpId),
                        new SqlParameter("@Pos", txtPosition.Text.Trim()),
                        new SqlParameter("@Dept", ddlDept.SelectedValue),
                        new SqlParameter("@Type", ddlEmpType.SelectedValue),
                        new SqlParameter("@Status", ddlEmpStatus.SelectedValue),
                        new SqlParameter("@Start", string.IsNullOrEmpty(txtStartDate.Text) ? (object)DBNull.Value : txtStartDate.Text),
                        new SqlParameter("@End", string.IsNullOrEmpty(txtEndDate.Text) ? (object)DBNull.Value : txtEndDate.Text),
                        new SqlParameter("@Team", string.IsNullOrEmpty(txtTeam.Text) ? (object)DBNull.Value : txtTeam.Text.Trim()),
                        new SqlParameter("@Loc", string.IsNullOrEmpty(txtWorkLocation.Text) ? (object)DBNull.Value : txtWorkLocation.Text.Trim()),
                        new SqlParameter("@ContractEnd", string.IsNullOrEmpty(txtContractEnd.Text) ? (object)DBNull.Value : txtContractEnd.Text)
                    });
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Updated!', text:'Employment record saved.', confirmButtonColor:'#0d9488'}).then(()=>{ window.location='EmployeeList.aspx'; });", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error", $"Swal.fire('Error', '{ex.Message.Replace("'", "\\'")}', 'error');", true);
            }
        }
    }
}