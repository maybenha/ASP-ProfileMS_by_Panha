using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string username = txtForgotUsername.Text.Trim();
            string email = txtForgotEmail.Text.Trim();

            try
            {
                // 1. Verify User exists
                string query = "SELECT user_id FROM users WHERE username = @u AND email = @e";
                var dt = DatabaseHelper.ExecuteQuery(query, new[] {
                    new SqlParameter("@u", username),
                    new SqlParameter("@e", email)
                });

                if (dt.Rows.Count == 0)
                {
                    ShowError("No account found with that Username and Email combination.");
                    return;
                }

                int userId = Convert.ToInt32(dt.Rows[0]["user_id"]);

                // 2. Account verified! Open a SweetAlert prompt for the NEW password
                hfUserId.Value = userId.ToString();

                // Notice how we use <%= hfNewPassword.ClientID %> and <%= btnConfirmReset.UniqueID %> 
                // to inject the exact IDs into the JavaScript.
                string script = $@"
                    // @ts-nocheck
                    Swal.fire({{
                        title: 'Reset Password',
                        input: 'password',
                        inputLabel: 'Enter your new password',
                        inputPlaceholder: 'New password',
                        inputAttributes: {{ autocapitalize: 'off', autocorrect: 'off' }},
                        showCancelButton: true,
                        confirmButtonColor: '#2563eb',
                        confirmButtonText: 'Update Password',
                        preConfirm: (newPass) => {{
                            if (!newPass) {{
                                Swal.showValidationMessage('Password cannot be empty');
                            }} else if (newPass.length < 8) {{
                                Swal.showValidationMessage('Password must be at least 8 characters');
                            }}
                            return newPass;
                        }}
                    }}).then((result) => {{
                        if (result.isConfirmed) {{
                            document.getElementById('{hfNewPassword.ClientID}').value = result.value;
                            __doPostBack('{btnConfirmReset.UniqueID}', '');
                        }}
                    }});
                ";

                ScriptManager.RegisterStartupScript(this, this.GetType(), "promptPassword", script, true);
            }
            catch (Exception ex)
            {
                ShowError("System Error: " + ex.Message);
            }
        }

        protected void btnConfirmReset_Click(object sender, EventArgs e)
        {
            string newPassword = hfNewPassword.Value;
            string userIdStr = hfUserId.Value;

            if (string.IsNullOrEmpty(newPassword) || string.IsNullOrEmpty(userIdStr)) return;

            try
            {
                // Hash the new password
                string hashedPassword = BCrypt.Net.BCrypt.HashPassword(newPassword, 12);

                // Update DB
                string query = "UPDATE users SET password_hash = @pass, updated_at = GETDATE() WHERE user_id = @id";
                DatabaseHelper.ExecuteNonQuery(query, new[] {
                    new SqlParameter("@pass", hashedPassword),
                    new SqlParameter("@id", userIdStr)
                });

                // Success Alert -> Redirect to Login
                string successScript = "Swal.fire({icon:'success', title:'Password Reset!', text:'You can now log in with your new password.', confirmButtonColor:'#2563eb'}).then(() => { window.location='Login.aspx'; });";
                ScriptManager.RegisterStartupScript(this, this.GetType(), "success", successScript, true);
            }
            catch (Exception ex)
            {
                ShowError("Error updating password: " + ex.Message);
            }
        }

        private void ShowError(string message)
        {
            lblForgotMessage.Text = message;
            // Escape single quotes in the message to prevent JS break
            string safeMessage = message.Replace("'", "\\'");
            ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                $"Swal.fire({{ icon: 'error', title: 'Error', text: '{safeMessage}' }});", true);
        }
    }
}