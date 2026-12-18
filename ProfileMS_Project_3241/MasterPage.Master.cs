using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace BophaKhmer
{
    public partial class MasterPage : System.Web.UI.MasterPage
    {
        protected bool IsAdminUser
        {
            get
            {
                return string.Equals(Session["Role"]?.ToString(), "Admin", StringComparison.OrdinalIgnoreCase);
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            string currentPage = System.IO.Path.GetFileName(Request.Url.AbsolutePath).ToLower();

            if (currentPage != "login.aspx" && Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx", true);
                return;
            }

            if (!IsPostBack)
            {
                lblYear.Text = DateTime.Now.Year.ToString();

                if (Session["UserId"] != null)
                {
                    lblSidebarUsername.Text = Session["Username"]?.ToString();
                    lblSidebarRole.Text = Session["Role"]?.ToString();

                    if (Session["ProfilePic"] != null && !string.IsNullOrEmpty(Session["ProfilePic"].ToString()))
                    {
                        imgSidebarProfile.ImageUrl = Session["ProfilePic"].ToString();
                    }

                    string homeUrl = IsAdminUser ? "AdminDashboard.aspx" : "EmployeeHome.aspx";
                    lnkHeaderBrand.HRef = homeUrl;
                    lnkSidebarBrand.HRef = homeUrl;
                }
            }

            if (Session["UserId"] != null)
            {
                LoadNavigation();
            }
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            if (Session["UserId"] != null)
            {
                LoadNotifications();
            }
        }

        private void LoadNavigation()
        {
            string currentPage = System.IO.Path.GetFileName(Request.Url.AbsolutePath).ToLower();

            navMenu.Controls.Clear();

            if (IsAdminUser)
            {
                AddMenuItem("Dashboard", "AdminDashboard.aspx", "bi-grid-fill", currentPage);
                AddMenuItem("Employee Management", "EmployeeList.aspx", "bi-people-fill", currentPage);
                AddMenuItem("Departments", "DepartmentList.aspx", "bi-building", currentPage);
                AddMenuItem("Documents", "DocumentList.aspx", "bi-file-earmark-text", currentPage);
                AddMenuItem("User Management", "UserList.aspx", "bi-person-badge", currentPage);
                AddMenuItem("Reports", "Reports.aspx", "bi-bar-chart-fill", currentPage);
                AddMenuItem("Activity Logs", "ActivityLogs.aspx", "bi-clock-history", currentPage);
            }
            else
            {
                AddMenuItem("Home", "EmployeeHome.aspx", "bi-house-door-fill", currentPage);
                AddMenuItem("My Profile", "MyProfile.aspx", "bi-person-fill", currentPage);
                AddMenuItem("Family Information", "MyFamily.aspx", "bi-heart-fill", currentPage);
                AddMenuItem("Employment Information", "MyEmployment.aspx", "bi-briefcase-fill", currentPage);
                AddMenuItem("Work History", "MyWorkHistory.aspx", "bi-hourglass-split", currentPage);
                AddMenuItem("Education", "MyEducation.aspx", "bi-mortarboard-fill", currentPage);
                AddMenuItem("Skills & Certifications", "MySkills.aspx", "bi-award-fill", currentPage);
                AddMenuItem("General Document", "MyDocuments.aspx", "bi-folder-fill", currentPage);
                AddMenuItem("Personal Document", "MyPersonalDocuments.aspx", "bi-file-earmark-person-fill", currentPage);
                AddMenuItem("Change Password", "ChangePassword.aspx", "bi-key-fill", currentPage);
            }
        }

        private void AddMenuItem(string text, string url, string icon, string currentPage)
        {
            var li = new HtmlGenericControl("li");
            var a = new HtmlGenericControl("a");

            if (currentPage == url.ToLower()) li.Attributes["class"] = "active";

            a.Attributes["href"] = url;
            var i = new HtmlGenericControl("i");
            i.Attributes["class"] = "bi " + icon;

            a.Controls.Add(i);
            a.Controls.Add(new LiteralControl(text));
            li.Controls.Add(a);
            navMenu.Controls.Add(li);
        }

        private void LoadNotifications()
        {
            try
            {
                bool isAdmin = IsAdminUser;
                lblNotifScope.Text = isAdmin ? "All Events" : "My Activity";
                pnlAdminNotifFooter.Visible = isAdmin;

                DataTable dt;

                if (isAdmin)
                {
                    string adminQuery = @"
                        SELECT TOP 15
                            a.activity_id,
                            a.user_id,
                            a.employee_id,
                            a.action_type,
                            a.description,
                            a.created_at,
                            ISNULL(u.role, 'Admin') AS actor_role,
                            u.username AS actor_username,
                            COALESCE(NULLIF(LTRIM(RTRIM(ISNULL(e.first_name, '') + ' ' + ISNULL(e.last_name, ''))), ''), u.username, 'System') AS actor_name
                        FROM activity_logs a
                        LEFT JOIN users u ON a.user_id = u.user_id
                        LEFT JOIN employees e ON ISNULL(a.employee_id, u.employee_id) = e.employee_id
                        ORDER BY a.created_at DESC, a.activity_id DESC";

                    dt = DatabaseHelper.ExecuteQuery(adminQuery);
                }
                else
                {
                    int.TryParse(Session["UserId"]?.ToString(), out int userId);

                    // Strict validation: normal employees ONLY see their own non-Admin logs
                    string empQuery = @"
                        SELECT TOP 15
                            a.activity_id,
                            a.user_id,
                            a.employee_id,
                            a.action_type,
                            a.description,
                            a.created_at,
                            u.role AS actor_role,
                            u.username AS actor_username,
                            COALESCE(NULLIF(LTRIM(RTRIM(ISNULL(e.first_name, '') + ' ' + ISNULL(e.last_name, ''))), ''), u.username, 'You') AS actor_name
                        FROM activity_logs a
                        INNER JOIN users u ON a.user_id = u.user_id
                        LEFT JOIN employees e ON ISNULL(a.employee_id, u.employee_id) = e.employee_id
                        WHERE @UserId > 0
                          AND a.user_id = @UserId
                          AND u.role = 'Employee'
                        ORDER BY a.created_at DESC, a.activity_id DESC";

                    dt = DatabaseHelper.ExecuteQuery(empQuery, new[]
                    {
                        new SqlParameter("@UserId", userId)
                    });
                }

                rptNotifications.DataSource = dt;
                rptNotifications.DataBind();

                pnlNoNotifications.Visible = dt.Rows.Count == 0;

                int unreadCount = 0;
                foreach (DataRow row in dt.Rows)
                {
                    if (IsUnread(row["created_at"]))
                    {
                        unreadCount++;
                    }
                }

                lblNotifBadge.Visible = unreadCount > 0;
                lblNotifBadge.Text = unreadCount > 99 ? "99+" : unreadCount.ToString();
            }
            catch
            {
                pnlNoNotifications.Visible = true;
                lblNotifBadge.Visible = false;
            }
        }

        protected string GetNotificationTitle(object actionTypeObj, object actorRoleObj)
        {
            string action = (actionTypeObj?.ToString() ?? string.Empty).Trim();
            string role = (actorRoleObj?.ToString() ?? string.Empty).Trim();

            if (IsAdminUser)
            {
                if (string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase))
                {
                    if (string.IsNullOrEmpty(action)) return "Admin Action";
                    return action.StartsWith("Admin", StringComparison.OrdinalIgnoreCase)
                        ? action
                        : "Admin " + action;
                }

                return string.IsNullOrEmpty(action) ? "Employee Activity" : action;
            }

            // Personal employee account: say "You ..." instead of showing username
            if (string.IsNullOrEmpty(action)) return "You performed an action";

            string lower = action.ToLowerInvariant();
            if (lower == "login" || lower.Contains("logged in")) return "You logged in";
            if (lower == "logout" || lower.Contains("logged out")) return "You logged out";
            if (lower.Contains("change password") || lower == "password") return "You changed password";
            if (lower.StartsWith("create ")) return "You created " + action.Substring(7).Trim();
            if (lower.StartsWith("add ")) return "You added " + action.Substring(4).Trim();
            if (lower.StartsWith("update ")) return "You updated " + action.Substring(7).Trim();
            if (lower.StartsWith("edit ")) return "You edited " + action.Substring(5).Trim();
            if (lower.StartsWith("delete ")) return "You deleted " + action.Substring(7).Trim();
            if (lower.StartsWith("remove ")) return "You removed " + action.Substring(7).Trim();
            if (lower.StartsWith("upload ")) return "You uploaded " + action.Substring(7).Trim();

            return "You: " + action;
        }

        protected string GetActorBadgeText(object actorRoleObj, object usernameObj, object actorNameObj)
        {
            string role = (actorRoleObj?.ToString() ?? string.Empty).Trim();
            if (string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase))
            {
                return "Admin";
            }

            string username = (usernameObj?.ToString() ?? string.Empty).Trim();
            if (!string.IsNullOrEmpty(username)) return username;

            string actorName = (actorNameObj?.ToString() ?? string.Empty).Trim();
            return string.IsNullOrEmpty(actorName) ? "Employee" : actorName;
        }

        protected string GetActorBadgeClass(object actorRoleObj)
        {
            string role = (actorRoleObj?.ToString() ?? string.Empty).Trim();
            if (string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase))
            {
                return "badge bg-primary-subtle text-primary border border-primary-subtle";
            }
            return "badge bg-light text-dark border";
        }

        protected bool IsUnread(object createdAtObj)
        {
            if (createdAtObj == null || createdAtObj == DBNull.Value) return false;

            DateTime createdAt = Convert.ToDateTime(createdAtObj);
            if (Session["NotifLastRead"] is DateTime lastRead)
            {
                return createdAt > lastRead;
            }

            // Default: treat events from the last 24 hours as unread
            return createdAt >= DateTime.Now.AddHours(-24);
        }

        protected void btnMarkAllRead_Click(object sender, EventArgs e)
        {
            Session["NotifLastRead"] = DateTime.Now;
        }

        protected void rptNotifications_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteLog" && IsAdminUser)
            {
                if (int.TryParse(e.CommandArgument?.ToString(), out int activityId))
                {
                    DatabaseHelper.ExecuteNonQuery(
                        "DELETE FROM activity_logs WHERE activity_id = @Id",
                        new[] { new SqlParameter("@Id", activityId) });
                }
            }
        }

        protected string GetActionIcon(object actionTypeObj)
        {
            string action = (actionTypeObj?.ToString() ?? string.Empty).ToLower();
            if (action.Contains("delete") || action.Contains("remove")) return "bi-trash-fill";
            if (action.Contains("update") || action.Contains("edit")) return "bi-pencil-square";
            if (action.Contains("create") || action.Contains("add") || action.Contains("insert")) return "bi-plus-circle-fill";
            if (action.Contains("upload") || action.Contains("document")) return "bi-file-earmark-arrow-up-fill";
            if (action.Contains("login")) return "bi-box-arrow-in-right";
            if (action.Contains("password")) return "bi-key-fill";
            return "bi-bell-fill";
        }

        protected string GetActionStyle(object actionTypeObj)
        {
            string action = (actionTypeObj?.ToString() ?? string.Empty).ToLower();
            if (action.Contains("delete") || action.Contains("remove"))
                return "background:#fee2e2; color:#dc2626;";
            if (action.Contains("update") || action.Contains("edit"))
                return "background:#fef3c7; color:#d97706;";
            if (action.Contains("create") || action.Contains("add") || action.Contains("insert"))
                return "background:#dcfce7; color:#16a34a;";
            if (action.Contains("upload") || action.Contains("document"))
                return "background:#e0f2fe; color:#0284c7;";
            return "background:#e0e7ff; color:#3730a3;";
        }

        protected string FormatTime(object createdAtObj)
        {
            if (createdAtObj == null || createdAtObj == DBNull.Value) return "";
            DateTime dt = Convert.ToDateTime(createdAtObj);
            return dt.ToString("dd MMM yyyy, hh:mm tt");
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}