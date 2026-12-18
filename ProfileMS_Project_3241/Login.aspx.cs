using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.Script.Serialization;

namespace BophaKhmer
{
    public partial class Login : System.Web.UI.Page
    {
        private const string RememberCookieName = "BophaKhmerRemember";
        private static readonly byte[] CookieKey = SHA256.Create().ComputeHash(
            Encoding.UTF8.GetBytes("BophaKhmer_ServerCookie_SecretKey_2026"));

        private class RememberPayload
        {
            public string Email { get; set; }
            public string Password { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserId"] != null)
                {
                    RedirectBasedOnRole(Session["Role"].ToString());
                    return;
                }

                LoadRememberedCredentials();
            }
        }

        private void LoadRememberedCredentials()
        {
            HttpCookie rememberCookie = Request.Cookies[RememberCookieName];
            if (rememberCookie != null && !string.IsNullOrEmpty(rememberCookie.Value))
            {
                try
                {
                    string json = DecryptText(rememberCookie.Value);
                    var payload = new JavaScriptSerializer().Deserialize<RememberPayload>(json);

                    if (payload != null && !string.IsNullOrEmpty(payload.Email) && !string.IsNullOrEmpty(payload.Password))
                    {
                        txtWorkEmail.Text = payload.Email;
                        // TextMode="Password" requires setting the HTML value attribute
                        txtPassword.Attributes["value"] = payload.Password;
                        chkRememberMe.Checked = true;
                        return;
                    }
                }
                catch
                {
                    // Cookie invalid/corrupted: clear it
                    ClearRememberCookies();
                }
            }

            txtWorkEmail.Text = string.Empty;
            txtPassword.Attributes.Remove("value");
            chkRememberMe.Checked = false;
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string emailInput = txtWorkEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            try
            {
                string query = @"SELECT u.user_id, u.username, u.password_hash, u.role, u.account_status, u.employee_id, e.profile_picture 
                                 FROM users u 
                                 LEFT JOIN employees e ON u.employee_id = e.employee_id 
                                 WHERE (u.role = 'Admin' AND u.email = @Input)
                                    OR (u.role = 'Employee' AND e.work_email = @Input)";

                SqlParameter[] parameters = {
                    new SqlParameter("@Input", SqlDbType.NVarChar) { Value = emailInput }
                };

                DataTable dt = DatabaseHelper.ExecuteQuery(query, parameters);

                if (dt.Rows.Count == 1)
                {
                    DataRow row = dt.Rows[0];
                    string storedHash = row["password_hash"].ToString();
                    string status = row["account_status"].ToString();

                    if (status != "Active")
                    {
                        ShowError("Your account is currently " + status.ToLower() + ". Please contact the administrator.");
                        return;
                    }

                    if (BCrypt.Net.BCrypt.Verify(password, storedHash))
                    {
                        Session["UserId"] = Convert.ToInt32(row["user_id"]);
                        Session["Username"] = row["username"].ToString();
                        Session["Role"] = row["role"].ToString();
                        Session["EmployeeId"] = row["employee_id"] != DBNull.Value ? row["employee_id"].ToString() : null;
                        Session["ProfilePic"] = row["profile_picture"] != DBNull.Value ? row["profile_picture"].ToString() : null;

                        UpdateLastLogin(Convert.ToInt32(row["user_id"]));
                        LogActivity(Convert.ToInt32(row["user_id"]), Session["EmployeeId"]?.ToString(), "Login", "User logged in successfully.");

                        if (chkRememberMe.Checked)
                        {
                            SaveRememberCookie(emailInput, password);
                        }
                        else
                        {
                            ClearRememberCookies();
                        }

                        RedirectBasedOnRole(row["role"].ToString());
                    }
                    else
                    {
                        ShowError("Invalid work email or password.");
                        LogActivity(null, null, "Failed Login", $"Failed login attempt for email: {emailInput}");
                    }
                }
                else
                {
                    ShowError("Invalid work email or password.");
                }
            }
            catch (Exception ex)
            {
                ShowError("A system error occurred: " + ex.Message);
            }
        }

        private void SaveRememberCookie(string email, string password)
        {
            string json = new JavaScriptSerializer().Serialize(new RememberPayload
            {
                Email = email,
                Password = password
            });

            HttpCookie cookie = new HttpCookie(RememberCookieName, EncryptText(json))
            {
                HttpOnly = true,
                Expires = DateTime.Now.AddDays(30)
            };
            Response.Cookies.Add(cookie);
        }

        private void ClearRememberCookies()
        {
            if (Request.Cookies[RememberCookieName] != null)
            {
                HttpCookie expired = new HttpCookie(RememberCookieName, "")
                {
                    HttpOnly = true,
                    Expires = DateTime.Now.AddDays(-1)
                };
                Response.Cookies.Add(expired);
            }

            if (Request.Cookies["BophaKhmerUser"] != null)
            {
                HttpCookie expiredLegacy = new HttpCookie("BophaKhmerUser", "")
                {
                    Expires = DateTime.Now.AddDays(-1)
                };
                Response.Cookies.Add(expiredLegacy);
            }
        }

        private static string EncryptText(string plainText)
        {
            using (Aes aes = Aes.Create())
            {
                aes.Key = CookieKey;
                aes.GenerateIV();

                using (MemoryStream ms = new MemoryStream())
                {
                    ms.Write(aes.IV, 0, aes.IV.Length);
                    using (CryptoStream cs = new CryptoStream(ms, aes.CreateEncryptor(), CryptoStreamMode.Write))
                    using (StreamWriter sw = new StreamWriter(cs, Encoding.UTF8))
                    {
                        sw.Write(plainText);
                    }
                    return Convert.ToBase64String(ms.ToArray());
                }
            }
        }

        private static string DecryptText(string cipherText)
        {
            byte[] fullBytes = Convert.FromBase64String(cipherText);
            using (Aes aes = Aes.Create())
            {
                aes.Key = CookieKey;
                byte[] iv = new byte[aes.BlockSize / 8];
                Array.Copy(fullBytes, 0, iv, 0, iv.Length);
                aes.IV = iv;

                using (MemoryStream ms = new MemoryStream(fullBytes, iv.Length, fullBytes.Length - iv.Length))
                using (CryptoStream cs = new CryptoStream(ms, aes.CreateDecryptor(), CryptoStreamMode.Read))
                using (StreamReader sr = new StreamReader(cs, Encoding.UTF8))
                {
                    return sr.ReadToEnd();
                }
            }
        }

        private void RedirectBasedOnRole(string role)
        {
            if (role == "Admin")
            {
                Response.Redirect("AdminDashboard.aspx");
            }
            else
            {
                Response.Redirect("EmployeeHome.aspx");
            }
        }

        private void UpdateLastLogin(int userId)
        {
            string query = "UPDATE users SET last_login = GETDATE() WHERE user_id = @UserId";
            DatabaseHelper.ExecuteNonQuery(query, new SqlParameter[] { new SqlParameter("@UserId", userId) });
        }

        private void LogActivity(int? userId, string employeeId, string actionType, string description)
        {
            string query = @"INSERT INTO activity_logs (user_id, employee_id, action_type, description, ip_address) 
                             VALUES (@UserId, @EmployeeId, @ActionType, @Description, @IP)";

            string ip = HttpContext.Current.Request.UserHostAddress;

            DatabaseHelper.ExecuteNonQuery(query, new SqlParameter[] {
                new SqlParameter("@UserId", (object)userId ?? DBNull.Value),
                new SqlParameter("@EmployeeId", (object)employeeId ?? DBNull.Value),
                new SqlParameter("@ActionType", actionType),
                new SqlParameter("@Description", description),
                new SqlParameter("@IP", ip)
            });
        }

        private void ShowError(string message)
        {
            lblMessage.Text = message;
            string script = $"Swal.fire({{ icon: 'error', title: 'Oops...', text: '{message.Replace("'", "\\'")}', heightAuto:false, scrollbarPadding:false }});";
            ClientScript.RegisterStartupScript(this.GetType(), "showError", script, true);
        }
    }
}