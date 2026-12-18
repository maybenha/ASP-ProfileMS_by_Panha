using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BophaKhmer
{
    public partial class EmployeeList : System.Web.UI.Page
    {
        private int CurrentPage
        {
            get { return ViewState["Page"] != null ? (int)ViewState["Page"] : 1; }
            set { ViewState["Page"] = value; }
        }
        private const int PageSize = 10;

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);

            if (Request.QueryString["ajax"] == "1")
            {
                HandleAjaxSearch(false);
                return;
            }

            if (Request.QueryString["exportAll"] == "1")
            {
                HandleAjaxSearch(true);
                return;
            }

            if (!IsPostBack)
            {
                LoadDepartments();
                BindGrid();
            }
        }

        private void LoadDepartments()
        {
            DataTable dt = DatabaseHelper.ExecuteQuery("SELECT department_name FROM departments WHERE department_status = 'Active'");
            ddlDepartment.DataSource = dt;
            ddlDepartment.DataTextField = "department_name";
            ddlDepartment.DataValueField = "department_name";
            ddlDepartment.DataBind();
            ddlDepartment.Items.Insert(0, new ListItem("All", ""));
        }

        private DataTable QueryEmployees(string search, string dept, string empStatus, string profileStatus, int? page, int? pageSize, out int totalRecords)
        {
            string baseQuery = @"
                FROM employees e 
                LEFT JOIN employment_records er ON e.employee_id = er.employee_id 
                WHERE 1=1 ";

            if (!string.IsNullOrEmpty(search))
                baseQuery += " AND (e.employee_id LIKE @Search OR e.first_name LIKE @Search OR e.last_name LIKE @Search OR (e.first_name + ' ' + e.last_name) LIKE @Search) ";
            if (!string.IsNullOrEmpty(dept))
                baseQuery += " AND er.department = @Dept ";
            if (!string.IsNullOrEmpty(empStatus))
                baseQuery += " AND er.employment_status = @EmpStatus ";
            if (!string.IsNullOrEmpty(profileStatus))
                baseQuery += " AND e.profile_status = @ProfileStatus ";

            SqlParameter[] countParams = {
                new SqlParameter("@Search", "%" + search + "%"),
                new SqlParameter("@Dept", dept),
                new SqlParameter("@EmpStatus", empStatus),
                new SqlParameter("@ProfileStatus", profileStatus)
            };

            string countQuery = "SELECT COUNT(DISTINCT e.employee_id) " + baseQuery;
            totalRecords = Convert.ToInt32(DatabaseHelper.ExecuteScalar(countQuery, countParams));

            string dataQuery = @"
                SELECT e.employee_id, e.first_name, e.last_name, e.work_email, e.profile_picture, e.profile_status, e.created_at,
                       er.department, er.position, er.employment_type, er.employment_status, 
                       er.start_date, er.end_date, er.team, er.work_location, er.contract_end_date
                " + baseQuery + " ORDER BY e.created_at DESC ";

            var dataParams = new List<SqlParameter>
            {
                new SqlParameter("@Search", "%" + search + "%"),
                new SqlParameter("@Dept", dept),
                new SqlParameter("@EmpStatus", empStatus),
                new SqlParameter("@ProfileStatus", profileStatus)
            };

            if (page.HasValue && pageSize.HasValue)
            {
                int offset = (page.Value - 1) * pageSize.Value;
                dataQuery += " OFFSET @Offset ROWS FETCH NEXT @PageSize ROWS ONLY";
                dataParams.Add(new SqlParameter("@Offset", offset));
                dataParams.Add(new SqlParameter("@PageSize", pageSize.Value));
            }

            return DatabaseHelper.ExecuteQuery(dataQuery, dataParams.ToArray());
        }

        private void HandleAjaxSearch(bool exportAll)
        {
            string search = (Request.QueryString["q"] ?? "").Trim();
            string dept = (Request.QueryString["dept"] ?? "").Trim();
            string empStatus = (Request.QueryString["empStatus"] ?? "").Trim();
            string profileStatus = (Request.QueryString["profileStatus"] ?? "").Trim();

            int page = 1;
            int.TryParse(Request.QueryString["page"], out page);
            if (page < 1) page = 1;

            int totalRecords;
            DataTable dt = exportAll
                ? QueryEmployees(search, dept, empStatus, profileStatus, null, null, out totalRecords)
                : QueryEmployees(search, dept, empStatus, profileStatus, page, PageSize, out totalRecords);

            var rows = new List<object>();
            var filteredDepts = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
            int activeCount = 0, inactiveCount = 0, resignedCount = 0;

            foreach (DataRow dr in dt.Rows)
            {
                object empStatusObj = dr["employment_status"];
                object profStatusObj = dr["profile_status"];
                string displayStatus = (empStatusObj != DBNull.Value && !string.IsNullOrEmpty(empStatusObj.ToString()))
                    ? empStatusObj.ToString()
                    : (profStatusObj != DBNull.Value ? profStatusObj.ToString() : "N/A");

                string deptName = dr["department"] != DBNull.Value ? dr["department"].ToString() : "N/A";
                if (!string.IsNullOrEmpty(deptName) && deptName != "N/A")
                    filteredDepts.Add(deptName);

                if (displayStatus.Equals("Active", StringComparison.OrdinalIgnoreCase)) activeCount++;
                else if (displayStatus.Equals("Inactive", StringComparison.OrdinalIgnoreCase) || displayStatus.Equals("On Leave", StringComparison.OrdinalIgnoreCase)) inactiveCount++;
                else if (displayStatus.Equals("Resigned", StringComparison.OrdinalIgnoreCase) || displayStatus.Equals("Terminated", StringComparison.OrdinalIgnoreCase)) resignedCount++;

                rows.Add(new
                {
                    employee_id = dr["employee_id"].ToString(),
                    first_name = dr["first_name"].ToString(),
                    last_name = dr["last_name"].ToString(),
                    work_email = dr["work_email"] != DBNull.Value ? dr["work_email"].ToString() : "",
                    profile_pic_url = GetProfilePicUrl(dr["profile_picture"]),
                    department = deptName,
                    position = dr["position"] != DBNull.Value ? dr["position"].ToString() : "N/A",
                    display_status = displayStatus,
                    status_class = GetStatusClass(empStatusObj != DBNull.Value ? empStatusObj : profStatusObj),
                    joined_date = dr["created_at"] != DBNull.Value ? Convert.ToDateTime(dr["created_at"]).ToString("dd MMM yyyy") : "N/A"
                });
            }

            object payload;
            if (exportAll)
            {
                int allTotal;
                DataTable allDt = QueryEmployees("", "", "", "", null, null, out allTotal);
                var allDepts = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
                int allActive = 0, allInactive = 0, allResigned = 0;

                foreach (DataRow dr in allDt.Rows)
                {
                    object empStatusObj = dr["employment_status"];
                    object profStatusObj = dr["profile_status"];
                    string st = (empStatusObj != DBNull.Value && !string.IsNullOrEmpty(empStatusObj.ToString()))
                        ? empStatusObj.ToString()
                        : (profStatusObj != DBNull.Value ? profStatusObj.ToString() : "");

                    string dName = dr["department"] != DBNull.Value ? dr["department"].ToString() : "";
                    if (!string.IsNullOrEmpty(dName)) allDepts.Add(dName);

                    if (st.Equals("Active", StringComparison.OrdinalIgnoreCase)) allActive++;
                    else if (st.Equals("Inactive", StringComparison.OrdinalIgnoreCase) || st.Equals("On Leave", StringComparison.OrdinalIgnoreCase)) allInactive++;
                    else if (st.Equals("Resigned", StringComparison.OrdinalIgnoreCase) || st.Equals("Terminated", StringComparison.OrdinalIgnoreCase)) allResigned++;
                }

                payload = new
                {
                    employees = rows,
                    summary = new
                    {
                        active = activeCount,
                        inactiveOrLeave = inactiveCount,
                        resignedOrTerminated = resignedCount,
                        departmentsCount = filteredDepts.Count,
                        overallTotal = allTotal,
                        overallActive = allActive,
                        overallInactive = allInactive,
                        overallResigned = allResigned,
                        overallDepartments = allDepts.Count
                    }
                };
            }
            else
            {
                int offset = (page - 1) * PageSize;
                int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);
                payload = new
                {
                    rows = rows,
                    totalRecords = totalRecords,
                    page = page,
                    totalPages = totalPages,
                    startRecord = totalRecords > 0 ? offset + 1 : 0,
                    endRecord = Math.Min(offset + PageSize, totalRecords)
                };
            }

            Response.Clear();
            Response.ContentType = "application/json; charset=utf-8";
            Response.Write(new JavaScriptSerializer().Serialize(payload));
            Response.End();
        }

        private void BindGrid()
        {
            string search = txtSearch.Text.Trim();
            string dept = ddlDepartment.SelectedValue;
            string empStatus = ddlEmpStatus.SelectedValue;
            string profileStatus = ddlProfileStatus.SelectedValue;

            int totalRecords;
            DataTable dt = QueryEmployees(search, dept, empStatus, profileStatus, CurrentPage, PageSize, out totalRecords);
            lblTotalRecords.Text = totalRecords.ToString();

            rptEmployees.DataSource = dt;
            rptEmployees.DataBind();

            int offset = (CurrentPage - 1) * PageSize;
            lblStartRecord.Text = totalRecords > 0 ? (offset + 1).ToString() : "0";
            lblEndRecord.Text = Math.Min(offset + PageSize, totalRecords).ToString();

            BuildPagination(totalRecords);
        }

        private void BuildPagination(int totalRecords)
        {
            int totalPages = (int)Math.Ceiling((double)totalRecords / PageSize);
            StringBuilder sb = new StringBuilder();

            if (totalPages > 1)
            {
                sb.Append($"<li class='page-item {(CurrentPage == 1 ? "disabled" : "")}'><a class='page-link' href='javascript:void(0)' onclick='if({CurrentPage}>1) fetchEmployees({CurrentPage - 1})'>Previous</a></li>");

                for (int i = 1; i <= totalPages; i++)
                {
                    sb.Append($"<li class='page-item {(CurrentPage == i ? "active" : "")}'><a class='page-link' href='javascript:void(0)' onclick='fetchEmployees({i})'>{i}</a></li>");
                }

                sb.Append($"<li class='page-item {(CurrentPage == totalPages ? "disabled" : "")}'><a class='page-link' href='javascript:void(0)' onclick='if({CurrentPage}<{totalPages}) fetchEmployees({CurrentPage + 1})'>Next</a></li>");
            }
            litPagination.Text = sb.ToString();
        }

        protected void btnStatus_Click(object sender, EventArgs e)
        {
            string empId = ((LinkButton)sender).CommandArgument;
            Response.Redirect($"EditEmployeePersonal.aspx?id={empId}");
        }

        public string GetStatusClass(object status)
        {
            if (status == null || status == DBNull.Value) return "bg-secondary";
            string s = status.ToString();
            if (s == "Active") return "bg-success";
            if (s == "Inactive" || s == "On Leave") return "bg-warning text-dark";
            if (s == "Resigned" || s == "Terminated") return "bg-danger";
            return "bg-secondary";
        }

        protected string GetProfilePicUrl(object profilePicObj)
        {
            if (profilePicObj == null || profilePicObj == DBNull.Value || string.IsNullOrEmpty(profilePicObj.ToString().Trim()))
            {
                return ResolveUrl("https://cdn-icons-png.flaticon.com/512/3135/3135715.png");
            }

            string dbPic = profilePicObj.ToString().Trim();
            if (dbPic.StartsWith("http://") || dbPic.StartsWith("https://")) return dbPic;
            if (!dbPic.StartsWith("~/")) dbPic = "~/" + dbPic.TrimStart('/');

            return ResolveUrl(dbPic);
        }
    }
}