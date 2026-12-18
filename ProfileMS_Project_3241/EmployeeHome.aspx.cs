using System;
using System.Data;
using System.Data.SqlClient;

namespace BophaKhmer
{
    public partial class EmployeeHome : System.Web.UI.Page
    {
        public int ProgressPercent { get; set; } = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireLogin(this);

            if (Session["EmployeeId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadEmployeeData();
                CalculateProfileCompletion();
            }
        }

        private void LoadEmployeeData()
        {
            string empId = Session["EmployeeId"].ToString();
            string query = @"
                SELECT TOP 1 e.first_name, e.last_name, e.profile_picture, 
                       er.position, er.department, er.employment_status, er.start_date, er.employment_type 
                FROM employees e 
                LEFT JOIN employment_records er ON e.employee_id = er.employee_id 
                WHERE e.employee_id = @EmpId
                ORDER BY CASE WHEN er.employment_status = 'Active' THEN 0 ELSE 1 END, er.start_date DESC, er.employment_id DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(query, new SqlParameter[] {
                new SqlParameter("@EmpId", empId)
            });

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                lblFullName.Text = $"{row["first_name"]} {row["last_name"]}";
                lblEmpId.Text = empId;
                lblPosition.Text = row["position"] != DBNull.Value ? row["position"].ToString() : "N/A";
                lblDepartment.Text = row["department"] != DBNull.Value ? row["department"].ToString() : "N/A";
                lblStatus.Text = row["employment_status"] != DBNull.Value ? row["employment_status"].ToString() : "N/A";
                lblEmpType.Text = row["employment_type"] != DBNull.Value ? row["employment_type"].ToString() : "N/A";

                if (row["start_date"] != DBNull.Value)
                    lblStartDate.Text = Convert.ToDateTime(row["start_date"]).ToString("dd MMM yyyy");
                else
                    lblStartDate.Text = "N/A";

                if (row["profile_picture"] != DBNull.Value && !string.IsNullOrEmpty(row["profile_picture"].ToString()))
                {
                    imgProfile.Src = ResolveUrl(row["profile_picture"].ToString());
                }
            }
        }

        private void CalculateProfileCompletion()
        {
            string empId = Session["EmployeeId"].ToString();
            int score = 0;

            // 1. Personal Info (25%)
            string q1 = "SELECT COUNT(*) FROM employees WHERE employee_id = @Id AND first_name IS NOT NULL AND last_name IS NOT NULL AND date_of_birth IS NOT NULL AND current_address IS NOT NULL";
            if (Convert.ToInt32(DatabaseHelper.ExecuteScalar(q1, new[] { new SqlParameter("@Id", empId) })) > 0) score += 25;

            // 2. Employment Record (25%)
            string q2 = "SELECT COUNT(*) FROM employment_records WHERE employee_id = @Id";
            if (Convert.ToInt32(DatabaseHelper.ExecuteScalar(q2, new[] { new SqlParameter("@Id", empId) })) > 0) score += 25;

            // 3. Family Members (25%)
            string q3 = "SELECT COUNT(*) FROM family_members WHERE employee_id = @Id";
            if (Convert.ToInt32(DatabaseHelper.ExecuteScalar(q3, new[] { new SqlParameter("@Id", empId) })) > 0) score += 25;

            // 4. Documents Uploaded (25%) - checks personal_documents or general documents
            string q4 = @"
                SELECT (SELECT COUNT(*) FROM personal_documents WHERE employee_id = @Id)
                     + (SELECT COUNT(*) FROM documents WHERE employee_id = @Id)";
            object docCount = DatabaseHelper.ExecuteScalar(q4, new[] { new SqlParameter("@Id", empId) });
            if (docCount != null && docCount != DBNull.Value && Convert.ToInt32(docCount) > 0) score += 25;

            ProgressPercent = score;
        }
    }
}