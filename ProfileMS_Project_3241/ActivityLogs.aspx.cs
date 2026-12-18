using System;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class ActivityLogs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (!IsPostBack)
            {
                rptLogs.DataSource = DatabaseHelper.ExecuteQuery(@"
                    SELECT TOP 100 a.*, u.username 
                    FROM activity_logs a 
                    LEFT JOIN users u ON a.user_id = u.user_id 
                    ORDER BY a.created_at DESC");
                rptLogs.DataBind();
            }
        }

        // =========================================================
        // UI HELPER: Colorizes the action badges based on action type
        // =========================================================
        protected string GetActionClass(object actionObj)
        {
            if (actionObj == null || actionObj == DBNull.Value)
                return "badge-default";

            string action = actionObj.ToString().Trim().ToUpper();

            // Partial match to catch variations like "USER_LOGIN", "LOGIN_SUCCESS", etc.
            if (action.Contains("LOGIN") && !action.Contains("LOGOUT")) return "badge-login";
            if (action.Contains("LOGOUT")) return "badge-logout";
            if (action.Contains("CREATE") || action.Contains("ADD") || action.Contains("INSERT")) return "badge-create";
            if (action.Contains("UPDATE") || action.Contains("EDIT")) return "badge-update";
            if (action.Contains("DELETE") || action.Contains("REMOVE")) return "badge-delete";
            if (action.Contains("SYSTEM") || action.Contains("ERROR")) return "badge-system";

            return "badge-default";
        }
    }
}