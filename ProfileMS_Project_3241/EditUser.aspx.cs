using System;
using System.Data.SqlClient;
using System.Web.Helpers;

namespace BophaKhmer
{
    public partial class EditUser : System.Web.UI.Page
    {
        private string UserId { get { return Request.QueryString["id"]; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (string.IsNullOrEmpty(UserId)) { Response.Redirect("UserList.aspx"); return; }

            if (!IsPostBack)
            {
                var dt = DatabaseHelper.ExecuteQuery("SELECT * FROM users WHERE user_id = @Id", new[] { new SqlParameter("@Id", UserId) });
                if (dt.Rows.Count > 0)
                {
                    txtUsername.Text = dt.Rows[0]["username"].ToString();
                    txtEmail.Text = dt.Rows[0]["email"].ToString();
                    ddlStatus.SelectedValue = dt.Rows[0]["account_status"].ToString();
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                string query = "UPDATE users SET email = @Email, account_status = @Status WHERE user_id = @Id";
                DatabaseHelper.ExecuteNonQuery(query, new[] {
                    new SqlParameter("@Email", txtEmail.Text.Trim()),
                    new SqlParameter("@Status", ddlStatus.SelectedValue),
                    new SqlParameter("@Id", UserId)
                });

                if (!string.IsNullOrWhiteSpace(txtPassword.Text))
                {
                    string hash = BCrypt.Net.BCrypt.HashPassword(txtPassword.Text);
                    DatabaseHelper.ExecuteNonQuery("UPDATE users SET password_hash = @Hash WHERE user_id = @Id",
                        new[] { new SqlParameter("@Hash", hash), new SqlParameter("@Id", UserId) });
                }

                ClientScript.RegisterStartupScript(GetType(), "s", "Swal.fire('Success','User updated!','success').then(()=>location.href='UserList.aspx');", true);
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(GetType(), "e", $"Swal.fire('Error','{ex.Message.Replace("'", "\\'")}','error');", true);
            }
        }
    }
}