using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web;
using System.Web.Script.Serialization;

namespace BophaKhmer
{
    public partial class UserList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);

            // JSON metadata for the modal
            if (Request.QueryString["metaId"] != null)
            {
                ServeMetadataJson();
                return;
            }

            // Save edits (POST JSON)
            if (Request.QueryString["saveId"] != null)
            {
                ServeSave();
                return;
            }

            if (!IsPostBack)
            {
                BindUsers();
            }
        }

        private void BindUsers()
        {
            string query = @"
                SELECT u.user_id, u.username, u.email, u.role, u.account_status, u.last_login,
                       u.employee_id
                FROM users u
                ORDER BY u.created_at DESC";

            rptUsers.DataSource = DatabaseHelper.ExecuteQuery(query);
            rptUsers.DataBind();
        }

        // ------------------------------------------------------------
        //  METADATA (JSON)
        // ------------------------------------------------------------
        private void ServeMetadataJson()
        {
            int userId;
            if (!int.TryParse(Request.QueryString["metaId"], out userId))
            {
                Response.StatusCode = 400;
                Response.ContentType = "application/json";
                Response.Write("{\"error\":\"Invalid id\"}");
                Response.End();
                return;
            }

            var dt = DatabaseHelper.ExecuteQuery(@"
                SELECT u.user_id, u.employee_id, u.username, u.email, u.role,
                       u.account_status, u.last_login, u.created_at, u.updated_at,
                       (e.first_name + ' ' + e.last_name) AS employee_name
                FROM users u
                LEFT JOIN employees e ON e.employee_id = u.employee_id
                WHERE u.user_id = @Id",
                new[] { new SqlParameter("@Id", userId) });

            Response.ContentType = "application/json";
            if (dt.Rows.Count == 0)
            {
                Response.StatusCode = 404;
                Response.Write("{\"error\":\"User not found\"}");
                Response.End();
                return;
            }

            DataRow r = dt.Rows[0];
            var obj = new
            {
                user_id = Convert.ToInt32(r["user_id"]),
                employee_id = r["employee_id"] == DBNull.Value ? null : r["employee_id"].ToString(),
                employee_name = r["employee_name"] == DBNull.Value ? null : r["employee_name"].ToString(),
                username = r["username"]?.ToString(),
                email = r["email"]?.ToString(),
                role = r["role"]?.ToString(),
                account_status = r["account_status"]?.ToString(),
                last_login = r["last_login"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["last_login"]),
                created_at = r["created_at"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["created_at"]),
                updated_at = r["updated_at"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["updated_at"])
            };

            var js = new JavaScriptSerializer();
            Response.Write(js.Serialize(obj));
            Response.End();
        }

        // ------------------------------------------------------------
        //  SAVE — updates editable fields, returns JSON
        // ------------------------------------------------------------
        private void ServeSave()
        {
            Response.ContentType = "application/json";

            if (!string.Equals(Request.HttpMethod, "POST", StringComparison.OrdinalIgnoreCase))
            {
                Response.StatusCode = 405;
                Response.Write("{\"error\":\"POST required\"}");
                Response.End();
                return;
            }

            try
            {
                string body;
                using (var reader = new StreamReader(Request.InputStream))
                    body = reader.ReadToEnd();

                var js = new JavaScriptSerializer();
                var input = js.Deserialize<Dictionary<string, object>>(body);
                if (input == null) throw new Exception("Invalid payload");
                if (!input.ContainsKey("user_id")) throw new Exception("Missing user_id");

                int userId = Convert.ToInt32(input["user_id"]);
                string username = GetStr(input, "username");
                string email = GetStr(input, "email");
                string role = GetStr(input, "role");
                string status = GetStr(input, "account_status");
                string empId = GetStr(input, "employee_id");

                if (string.IsNullOrEmpty(username))
                    throw new Exception("Username is required");
                if (string.IsNullOrEmpty(email))
                    throw new Exception("Email is required");
                if (string.IsNullOrEmpty(role) || (role != "Admin" && role != "Employee"))
                    throw new Exception("Invalid role");
                if (string.IsNullOrEmpty(status) ||
                    (status != "Active" && status != "Inactive" && status != "Suspended"))
                    throw new Exception("Invalid account status");

                // Uniqueness checks (excluding this user)
                var dupUser = DatabaseHelper.ExecuteQuery(
                    "SELECT COUNT(*) AS c FROM users WHERE username = @U AND user_id <> @Id",
                    new[] { new SqlParameter("@U", username), new SqlParameter("@Id", userId) });
                if (Convert.ToInt32(dupUser.Rows[0]["c"]) > 0)
                    throw new Exception("Username '" + username + "' is already taken");

                var dupEmail = DatabaseHelper.ExecuteQuery(
                    "SELECT COUNT(*) AS c FROM users WHERE email = @E AND user_id <> @Id",
                    new[] { new SqlParameter("@E", email), new SqlParameter("@Id", userId) });
                if (Convert.ToInt32(dupEmail.Rows[0]["c"]) > 0)
                    throw new Exception("Email '" + email + "' is already registered");

                // Employee FK (only if provided)
                if (!string.IsNullOrEmpty(empId))
                {
                    var empCheck = DatabaseHelper.ExecuteQuery(
                        "SELECT COUNT(*) AS c FROM employees WHERE employee_id = @E",
                        new[] { new SqlParameter("@E", empId) });
                    if (Convert.ToInt32(empCheck.Rows[0]["c"]) == 0)
                        throw new Exception("Employee ID '" + empId + "' does not exist");
                }

                DatabaseHelper.ExecuteNonQuery(@"
                    UPDATE users
                    SET username = @U,
                        email = @E,
                        role = @R,
                        account_status = @S,
                        employee_id = @Emp,
                        updated_at = GETDATE()
                    WHERE user_id = @Id",
                    new[]
                    {
                        new SqlParameter("@U", username),
                        new SqlParameter("@E", email),
                        new SqlParameter("@R", role),
                        new SqlParameter("@S", status),
                        new SqlParameter("@Emp", string.IsNullOrEmpty(empId) ? (object)DBNull.Value : empId),
                        new SqlParameter("@Id", userId)
                    });

                Response.Write("{\"ok\":true,\"user_id\":" + userId + "}");
            }
            catch (Exception ex)
            {
                Response.StatusCode = 400;
                Response.Write("{\"error\":" + new JavaScriptSerializer().Serialize(ex.Message) + "}");
            }
            Response.End();
        }

        private static string GetStr(Dictionary<string, object> dict, string key)
        {
            if (dict == null || !dict.ContainsKey(key)) return null;
            var v = dict[key];
            return v == null ? null : v.ToString().Trim();
        }

        // ------------------------------------------------------------
        //  Existing UI helper
        // ------------------------------------------------------------
        protected string GetStatusClass(object statusObj)
        {
            if (statusObj == null || statusObj == DBNull.Value)
                return "badge-inactive";

            string status = statusObj.ToString().Trim().ToLower();

            switch (status)
            {
                case "active": return "badge-active";
                case "inactive": return "badge-inactive";
                case "suspended": return "badge-suspended";
                default: return "badge-inactive";
            }
        }
    }
}