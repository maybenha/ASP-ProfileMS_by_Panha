using System;
using System.Data.SqlClient;
using System.Web.Helpers;

namespace BophaKhmer
{
    public partial class CreateUser : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
            if (!IsPostBack)
            {
                ddlEmployee.Items.Add(new System.Web.UI.WebControls.ListItem("-- No Linked Employee --", ""));
                foreach (System.Data.DataRow row in DatabaseHelper.ExecuteQuery("SELECT employee_id, first_name + ' ' + last_name AS name FROM employees ORDER BY first_name").Rows)
                {
                    ddlEmployee.Items.Add(new System.Web.UI.WebControls.ListItem(row["name"] + " (" + row["employee_id"] + ")", row["employee_id"].ToString()));
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                string hash = BCrypt.Net.BCrypt.HashPassword(txtPassword.Text);
                DatabaseHelper.ExecuteNonQuery(@"INSERT INTO users (username, email, password_hash, role, account_status, employee_id) 
                    VALUES (@U, @E, @H, @R, 'Active', @EmpId)",
                    new[] {
                        new SqlParameter("@U", txtUsername.Text.Trim()),
                        new SqlParameter("@E", txtEmail.Text.Trim()),
                        new SqlParameter("@H", hash),
                        new SqlParameter("@R", ddlRole.SelectedValue),
                        new SqlParameter("@EmpId", string.IsNullOrEmpty(ddlEmployee.SelectedValue) ? (object)DBNull.Value : ddlEmployee.SelectedValue)
                    });

                ClientScript.RegisterStartupScript(GetType(), "s", "Swal.fire('Success','User created!','success').then(()=>location.href='UserList.aspx');", true);
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(GetType(), "e", $"Swal.fire('Error','{ex.Message.Replace("'", "\\'")}','error');", true);
            }
        }
    }
}