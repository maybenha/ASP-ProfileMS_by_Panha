using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["UserId"] != null)
            {
                string role = Session["Role"]?.ToString();
                Response.Redirect(role == "Admin" ? "AdminDashboard.aspx" : "EmployeeHome.aspx");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string empId = txtEmployeeId.Text.Trim().ToUpper();
            string username = txtRegUsername.Text.Trim();
            string password = txtRegPassword.Text.Trim();

            try
            {
                // 1. Check if Employee ID exists
                var empCheck = DatabaseHelper.ExecuteQuery(
                    "SELECT employee_id, work_email FROM employees WHERE employee_id = @id",
                    new[] { new SqlParameter("@id", empId) });

                if (empCheck.Rows.Count == 0)
                {
                    ShowError("Invalid Employee ID. Please contact HR.");
                    return;
                }

                // 2. Ensure this Employee ID doesn't already have an account
                var empUserCheck = DatabaseHelper.ExecuteQuery(
                    "SELECT user_id FROM users WHERE employee_id = @id",
                    new[] { new SqlParameter("@id", empId) });

                if (empUserCheck.Rows.Count > 0)
                {
                    ShowError("An account for this Employee ID already exists.");
                    return;
                }

                // 3. Check if Username is already taken
                var userCheck = DatabaseHelper.ExecuteQuery(
                    "SELECT user_id FROM users WHERE username = @u",
                    new[] { new SqlParameter("@u", username) });

                if (userCheck.Rows.Count > 0)
                {
                    ShowError("Username is already taken.");
                    return;
                }

                // 4. Populate users.email (NOT NULL UNIQUE in DB): use work_email if available and unused, else unique placeholder
                string workEmail = empCheck.Rows[0]["work_email"] != DBNull.Value
                    ? empCheck.Rows[0]["work_email"].ToString().Trim()
                    : "";

                string emailToStore = $"{empId.ToLower()}@pending.bophakhmer.local";
                if (!string.IsNullOrEmpty(workEmail))
                {
                    var emailTaken = DatabaseHelper.ExecuteQuery(
                        "SELECT user_id FROM users WHERE email = @e",
                        new[] { new SqlParameter("@e", workEmail) });

                    if (emailTaken.Rows.Count == 0)
                    {
                        emailToStore = workEmail;
                    }
                }

                // 5. Hash Password
                string hashedPassword = BCrypt.Net.BCrypt.HashPassword(password, 12);

                // 6. Insert new user (Role defaults to 'Employee')
                string query = @"INSERT INTO users (employee_id, username, email, password_hash, role, account_status) 
                                 VALUES (@empId, @username, @email, @pass, 'Employee', 'Active')";

                DatabaseHelper.ExecuteNonQuery(query, new[] {
                    new SqlParameter("@empId", empId),
                    new SqlParameter("@username", username),
                    new SqlParameter("@email", emailToStore),
                    new SqlParameter("@pass", hashedPassword)
                });

                // 7. Success Alert -> Redirect to Login
                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Account Created!', text:'You can now log in with your work email.', confirmButtonColor:'#2563eb', heightAuto:false, scrollbarPadding:false}).then(() => { window.location='Login.aspx'; });", true);
            }
            catch (Exception ex)
            {
                ShowError("System Error: " + ex.Message);
            }
        }

        private void ShowError(string message)
        {
            lblRegMessage.Text = message;
            ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                $"Swal.fire({{ icon: 'error', title: 'Oops...', text: '{message.Replace("'", "\\'")}', heightAuto:false, scrollbarPadding:false }});", true);
        }
    }
}