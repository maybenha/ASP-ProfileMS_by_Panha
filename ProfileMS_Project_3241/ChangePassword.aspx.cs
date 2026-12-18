using System;
using System.Data;
using System.Data.SqlClient;

namespace BophaKhmer
{
    public partial class ChangePassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireLogin(this);
        }

        protected void btnChange_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtCurrent.Text) ||
                string.IsNullOrWhiteSpace(txtNew.Text) ||
                string.IsNullOrWhiteSpace(txtConfirm.Text))
            {
                ClientScript.RegisterStartupScript(GetType(), "empty",
                    "Swal.fire('Warning', 'Please fill in all password fields.', 'warning');", true);
                return;
            }

            if (txtNew.Text.Trim().Length < 8)
            {
                ClientScript.RegisterStartupScript(GetType(), "len",
                    "Swal.fire('Warning', 'New password must be at least 8 characters.', 'warning');", true);
                return;
            }

            if (txtNew.Text != txtConfirm.Text)
            {
                ClientScript.RegisterStartupScript(GetType(), "mismatch",
                    "Swal.fire('Error', 'New password and confirm password do not match.', 'error');", true);
                return;
            }

            string userId = AuthHelper.UserId.ToString();
            DataTable dt = DatabaseHelper.ExecuteQuery(
                "SELECT password_hash FROM users WHERE user_id = @Id",
                new[] { new SqlParameter("@Id", userId) });

            if (dt.Rows.Count > 0)
            {
                string storedHash = dt.Rows[0]["password_hash"].ToString();
                if (BCrypt.Net.BCrypt.Verify(txtCurrent.Text, storedHash))
                {
                    string newHash = BCrypt.Net.BCrypt.HashPassword(txtNew.Text);
                    DatabaseHelper.ExecuteNonQuery(
                        "UPDATE users SET password_hash = @Hash, updated_at = GETDATE() WHERE user_id = @Id",
                        new[] { new SqlParameter("@Hash", newHash), new SqlParameter("@Id", userId) });

                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, action_type, description) VALUES (@Id, 'Change Password', 'User changed their password')",
                        new[] { new SqlParameter("@Id", userId) });

                    ClientScript.RegisterStartupScript(GetType(), "s",
                        "Swal.fire('Success', 'Password changed successfully!', 'success');", true);
                    txtCurrent.Text = txtNew.Text = txtConfirm.Text = "";
                }
                else
                {
                    ClientScript.RegisterStartupScript(GetType(), "e",
                        "Swal.fire('Error', 'Current password is incorrect.', 'error');", true);
                }
            }
        }
    }
}