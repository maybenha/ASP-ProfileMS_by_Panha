using System;
using System.Data;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.Script.Serialization;

namespace BophaKhmer
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["action"] == "realtime")
            {
                if (Session["UserId"] == null || Session["Role"]?.ToString() != "Admin")
                {
                    Response.StatusCode = 401;
                    HttpContext.Current.ApplicationInstance.CompleteRequest();
                    return;
                }

                WriteRealtimeJson();
                return;
            }

            AuthHelper.RequireAdmin(this);

            if (!IsPostBack)
            {
                LoadStatistics();
                LoadCharts();
                LoadRecentEmployees();
                LoadRecentActivities();
            }
        }

        private void WriteRealtimeJson()
        {
            JavaScriptSerializer js = new JavaScriptSerializer();

            var stats = new
            {
                TotalEmployees = Convert.ToInt32(DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM employees") ?? 0),
                ActiveEmployees = Convert.ToInt32(DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM employees WHERE profile_status = 'Active'") ?? 0),
                TotalDepartments = Convert.ToInt32(DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM departments WHERE department_status = 'Active'") ?? 0),
                ExpiringDocs = Convert.ToInt32(DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM documents WHERE expiry_date IS NOT NULL AND expiry_date <= DATEADD(day, 30, GETDATE())") ?? 0)
            };

            var charts = new
            {
                Dept = GetDeptChartData(),
                Gender = GetGenderChartData(),
                Status = GetStatusChartData(),
                Recruit = GetRecruitChartData()
            };

            string json = js.Serialize(new { Stats = stats, Charts = charts });

            Response.Clear();
            Response.ContentType = "application/json";
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Write(json);
            Response.Flush();
            Response.SuppressContent = true;
            HttpContext.Current.ApplicationInstance.CompleteRequest();
        }

        private void LoadStatistics()
        {
            lblTotalEmployees.Text = DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM employees").ToString();
            lblActiveEmployees.Text = DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM employees WHERE profile_status = 'Active'").ToString();
            lblTotalDepartments.Text = DatabaseHelper.ExecuteScalar("SELECT COUNT(*) FROM departments WHERE department_status = 'Active'").ToString();

            string expQuery = "SELECT COUNT(*) FROM documents WHERE expiry_date IS NOT NULL AND expiry_date <= DATEADD(day, 30, GETDATE())";
            lblExpiringDocs.Text = DatabaseHelper.ExecuteScalar(expQuery).ToString();
        }

        private object GetDeptChartData()
        {
            DataTable dtDept = DatabaseHelper.ExecuteQuery(@"
                SELECT d.department_name, COUNT(e.employee_id) as Count 
                FROM departments d 
                LEFT JOIN employment_records e ON d.department_name = e.department 
                GROUP BY d.department_name
                ORDER BY Count DESC, d.department_name");
            return ConvertToChartData(dtDept, "department_name", "Count");
        }

        private object GetGenderChartData()
        {
            DataTable dtGender = DatabaseHelper.ExecuteQuery(
                "SELECT gender, COUNT(*) as Count FROM employees WHERE gender IS NOT NULL GROUP BY gender");
            return ConvertToChartData(dtGender, "gender", "Count");
        }

        private object GetStatusChartData()
        {
            DataTable dtStatus = DatabaseHelper.ExecuteQuery(
                "SELECT employment_status, COUNT(*) as Count FROM employment_records GROUP BY employment_status");
            return ConvertToChartData(dtStatus, "employment_status", "Count");
        }

        private object GetRecruitChartData()
        {
            DataTable dtRecruit = DatabaseHelper.ExecuteQuery(@"
                SELECT FORMAT(created_at, 'MMM yyyy') as Month, COUNT(*) as Count 
                FROM employees 
                WHERE created_at >= DATEADD(month, -6, GETDATE())
                GROUP BY FORMAT(created_at, 'MMM yyyy'), YEAR(created_at), MONTH(created_at)
                ORDER BY YEAR(created_at), MONTH(created_at)");
            return ConvertToChartData(dtRecruit, "Month", "Count");
        }

        private void LoadCharts()
        {
            JavaScriptSerializer js = new JavaScriptSerializer();
            hfDeptData.Value = js.Serialize(GetDeptChartData());
            hfGenderData.Value = js.Serialize(GetGenderChartData());
            hfStatusData.Value = js.Serialize(GetStatusChartData());
            hfRecruitData.Value = js.Serialize(GetRecruitChartData());
        }

        private object ConvertToChartData(DataTable dt, string labelCol, string valueCol)
        {
            var labels = new System.Collections.Generic.List<string>();
            var values = new System.Collections.Generic.List<int>();

            foreach (DataRow row in dt.Rows)
            {
                labels.Add(row[labelCol].ToString());
                values.Add(Convert.ToInt32(row[valueCol]));
            }
            return new { Labels = labels, Values = values };
        }

        private void LoadRecentEmployees()
        {
            string query = @"
                SELECT TOP 5 e.employee_id, e.first_name, e.last_name, e.profile_picture, 
                       ISNULL(er.position, 'N/A') as position, e.created_at 
                FROM employees e 
                LEFT JOIN employment_records er ON e.employee_id = er.employee_id 
                ORDER BY e.created_at DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(query);

            foreach (DataRow row in dt.Rows)
            {
                string img = "https://cdn-icons-png.flaticon.com/512/3135/3135715.png";
                if (row["profile_picture"] != DBNull.Value && !string.IsNullOrEmpty(row["profile_picture"].ToString()))
                {
                    string raw = row["profile_picture"].ToString().Trim();
                    if (raw.StartsWith("http://") || raw.StartsWith("https://"))
                    {
                        img = raw;
                    }
                    else
                    {
                        if (!raw.StartsWith("~/")) raw = "~/" + raw.TrimStart('/');
                        img = ResolveUrl(raw);
                    }
                }

                HtmlTableRow tr = new HtmlTableRow();

                HtmlTableCell cellEmp = new HtmlTableCell();
                cellEmp.InnerHtml = $@"
                    <div class='d-flex align-items-center gap-2'>
                        <img src='{img}' class='avatar-sm' onerror=""this.src='https://cdn-icons-png.flaticon.com/512/3135/3135715.png';"" />
                        <span class='fw-medium'>{row["first_name"]} {row["last_name"]}</span>
                    </div>";
                tr.Cells.Add(cellEmp);

                tr.Cells.Add(new HtmlTableCell { InnerText = row["employee_id"].ToString() });
                tr.Cells.Add(new HtmlTableCell { InnerText = row["position"].ToString() });
                tr.Cells.Add(new HtmlTableCell { InnerText = Convert.ToDateTime(row["created_at"]).ToString("dd MMM yyyy") });

                recentEmpTable.Controls.Add(tr);
            }
        }

        private void LoadRecentActivities()
        {
            string query = "SELECT TOP 5 action_type, description, created_at FROM activity_logs ORDER BY created_at DESC";
            DataTable dt = DatabaseHelper.ExecuteQuery(query);

            foreach (DataRow row in dt.Rows)
            {
                string time = Convert.ToDateTime(row["created_at"]).ToString("hh:mm tt");
                HtmlGenericControl li = new HtmlGenericControl("li");
                li.Attributes["class"] = "d-flex gap-3 mb-3 border-bottom pb-2";

                string icon = row["action_type"].ToString().Contains("Login") ? "bi-box-arrow-in-right text-success" : "bi-info-circle text-primary";

                li.InnerHtml = $@"
                    <div class='fs-5'><i class='bi {icon}'></i></div>
                    <div>
                        <div class='fw-medium small'>{row["description"]}</div>
                        <div class='text-muted' style='font-size:0.75rem;'>{time}</div>
                    </div>";

                activityList.Controls.Add(li);
            }
        }
    }
}