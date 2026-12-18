using System;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class Reports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (!IsPostBack)
            {
                BindReports();
            }
        }

        private void BindReports()
        {
            // 1. Department Summary
            // FIXED: Join departments -> employment_records -> employees 
            // Because "employees" table has no department_id column.
            string queryDept = @"
                SELECT d.department_name, COUNT(er.employee_id) as count 
                FROM departments d 
                LEFT JOIN employment_records er ON d.department_name = er.department 
                GROUP BY d.department_name 
                ORDER BY count DESC";

            rptDeptSummary.DataSource = DatabaseHelper.ExecuteQuery(queryDept);
            rptDeptSummary.DataBind();

            // 2. Status Summary
            // FIXED: Employment status is stored in employment_records, not employees.
            string queryStatus = @"
                SELECT er.employment_status, COUNT(er.employee_id) as count 
                FROM employment_records er 
                GROUP BY er.employment_status 
                ORDER BY count DESC";

            rptStatusSummary.DataSource = DatabaseHelper.ExecuteQuery(queryStatus);
            rptStatusSummary.DataBind();
        }

        // =========================================================
        // UI HELPER: Colorizes the status badges
        // =========================================================
        protected string GetStatusClass(object statusObj)
        {
            if (statusObj == null || statusObj == DBNull.Value)
                return "badge-inactive";

            string status = statusObj.ToString().Trim().ToLower();

            switch (status)
            {
                case "active":
                case "full-time":
                case "full time":
                    return "badge-active";
                case "suspended":
                case "on leave":
                case "part-time":
                    return "badge-suspended";
                case "inactive":
                case "resigned":
                case "terminated":
                default:
                    return "badge-inactive";
            }
        }
    }
}