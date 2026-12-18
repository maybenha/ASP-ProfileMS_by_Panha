using System;
using System.Data;
using System.Data.SqlClient;

namespace BophaKhmer
{
    public partial class EmployeeDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            string id = Request.QueryString["id"];
            if (string.IsNullOrEmpty(id)) { Response.Redirect("EmployeeList.aspx"); return; }

            if (!IsPostBack) { LoadData(id); }
        }

        private void LoadData(string id)
        {
            DataTable dt = DatabaseHelper.ExecuteQuery(@"
                SELECT e.*, er.position, er.department, er.employment_type, er.employment_status, 
                       er.start_date, er.team, er.work_location, er.contract_end_date 
                FROM employees e 
                LEFT JOIN employment_records er ON e.employee_id = er.employee_id 
                WHERE e.employee_id = @Id", new[] { new SqlParameter("@Id", id) });

            if (dt.Rows.Count == 0) return;
            DataRow r = dt.Rows[0];

            lblFullName.Text = $"{r["first_name"]} {r["last_name"]}";
            lblEmpId.Text = r["employee_id"].ToString();
            lblProfileStatus.Text = r["profile_status"].ToString();
            lblGender.Text = r["gender"].ToString();
            lblDOB.Text = r["date_of_birth"] != DBNull.Value ? Convert.ToDateTime(r["date_of_birth"]).ToString("dd MMM yyyy") : "N/A";
            lblMarital.Text = r["marital_status"].ToString();
            lblNationality.Text = r["nationality"].ToString();
            lblPosition.Text = r["position"].ToString();
            lblDept.Text = r["department"].ToString();
            lblEmpType.Text = r["employment_type"].ToString();
            lblEmpStatus.Text = r["employment_status"].ToString();
            lblStartDate.Text = r["start_date"] != DBNull.Value ? Convert.ToDateTime(r["start_date"]).ToString("dd MMM yyyy") : "N/A";
            lblTeam.Text = r["team"].ToString();

            // 🔥 NEW FIELDS POPULATED
            lblWorkLocation.Text = !string.IsNullOrEmpty(r["work_location"].ToString())
                ? r["work_location"].ToString()
                : "N/A";
            lblContractEnd.Text = r["contract_end_date"] != DBNull.Value
                ? Convert.ToDateTime(r["contract_end_date"]).ToString("dd MMM yyyy")
                : "N/A";

            lblWEmail.Text = r["work_email"].ToString();
            lblPEmail.Text = r["personal_email"].ToString();
            lblPhone.Text = r["personal_phone"].ToString();
            lblAddress.Text = r["current_address"].ToString();

            imgProfile.Src = r["profile_picture"] != DBNull.Value && !string.IsNullOrEmpty(r["profile_picture"].ToString())
                ? r["profile_picture"].ToString()
                : "https://cdn-icons-png.flaticon.com/512/3135/3135715.png";

            rptFamily.DataSource = DatabaseHelper.ExecuteQuery("SELECT * FROM family_members WHERE employee_id = @Id", new[] { new SqlParameter("@Id", id) });
            rptFamily.DataBind();
        }
    }
}