using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.Script.Serialization;
using System.Web.UI;

namespace BophaKhmer
{
    public partial class MyFamily : System.Web.UI.Page
    {
        private string EmpId { get { return Session["EmployeeId"]?.ToString(); } }

        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireLogin(this);

            if (string.IsNullOrEmpty(EmpId))
            {
                Response.Redirect("EmployeeHome.aspx");
                return;
            }

            if (Request.QueryString["metaId"] != null) { ServeMetadataJson(); return; }
            if (Request.QueryString["saveId"] != null) { ServeSave(); return; }
            if (Request.QueryString["deleteId"] != null) { ServeDelete(); return; }

            if (!IsPostBack)
            {
                LoadFamily();
            }
        }

        private void LoadFamily()
        {
            try
            {
                DataTable dt = DatabaseHelper.ExecuteQuery(
                    "SELECT * FROM family_members WHERE employee_id = @Id ORDER BY family_id DESC",
                    new[] { new SqlParameter("@Id", EmpId) });

                if (dt.Rows.Count > 0)
                {
                    rptFamily.DataSource = dt;
                    rptFamily.DataBind();
                    pnlTable.Visible = true;
                    pnlEmptyState.Visible = false;
                }
                else
                {
                    rptFamily.DataSource = null;
                    rptFamily.DataBind();
                    pnlTable.Visible = false;
                    pnlEmptyState.Visible = true;
                }
            }
            catch (Exception)
            {
                pnlTable.Visible = false;
                pnlEmptyState.Visible = true;
            }
        }

        private void ServeMetadataJson()
        {
            int famId;
            if (!int.TryParse(Request.QueryString["metaId"], out famId))
            {
                Response.StatusCode = 400;
                Response.ContentType = "application/json";
                Response.Write("{\"error\":\"Invalid id\"}");
                Response.End();
                return;
            }

            var dt = DatabaseHelper.ExecuteQuery(
                "SELECT * FROM family_members WHERE family_id = @Id AND employee_id = @Emp",
                new[] {
                    new SqlParameter("@Id", famId),
                    new SqlParameter("@Emp", EmpId)
                });

            Response.ContentType = "application/json";
            if (dt.Rows.Count == 0)
            {
                Response.StatusCode = 404;
                Response.Write("{\"error\":\"Not found\"}");
                Response.End();
                return;
            }

            DataRow r = dt.Rows[0];
            var obj = new
            {
                family_id = Convert.ToInt32(r["family_id"]),
                employee_id = r["employee_id"]?.ToString(),
                relationship = r["relationship"]?.ToString(),
                full_name = r["full_name"]?.ToString(),
                date_of_birth = r["date_of_birth"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["date_of_birth"]),
                life_status = r["life_status"]?.ToString(),
                current_address = r["current_address"] == DBNull.Value ? null : r["current_address"].ToString(),
                phone_number = r.Table.Columns.Contains("phone_number") && r["phone_number"] != DBNull.Value
                    ? r["phone_number"].ToString() : null,
                social_contact = r.Table.Columns.Contains("social_contact") && r["social_contact"] != DBNull.Value
                    ? r["social_contact"].ToString() : null,
                is_emergency_contact = r["is_emergency_contact"] != DBNull.Value && Convert.ToBoolean(r["is_emergency_contact"]),
                created_at = r["created_at"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["created_at"]),
                updated_at = r["updated_at"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(r["updated_at"])
            };

            Response.Write(new JavaScriptSerializer().Serialize(obj));
            Response.End();
        }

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
                if (!input.ContainsKey("family_id")) throw new Exception("Missing family_id");

                int famId = Convert.ToInt32(input["family_id"]);
                string rel = GetStr(input, "relationship");
                string name = GetStr(input, "full_name");
                string dob = GetStr(input, "date_of_birth");
                string status = GetStr(input, "life_status");
                string phone = GetStr(input, "phone_number");
                string social = GetStr(input, "social_contact");
                string addr = GetStr(input, "current_address");
                bool isEmergency = input.ContainsKey("is_emergency_contact") &&
                                   Convert.ToBoolean(input["is_emergency_contact"]);

                if (string.IsNullOrEmpty(rel) || string.IsNullOrEmpty(name))
                    throw new Exception("Relationship and Full Name are required");
                if (status != "Alive" && status != "Deceased")
                    throw new Exception("Invalid life status");
                if (!string.IsNullOrEmpty(phone) && !ValidationHelper.IsValidPhone(phone))
                    throw new Exception("Invalid phone number format");

                var check = DatabaseHelper.ExecuteQuery(
                    "SELECT COUNT(*) AS c FROM family_members WHERE family_id = @Id AND employee_id = @Emp",
                    new[] {
                        new SqlParameter("@Id", famId),
                        new SqlParameter("@Emp", EmpId)
                    });
                if (Convert.ToInt32(check.Rows[0]["c"]) == 0)
                    throw new Exception("Member not found or not yours");

                DatabaseHelper.ExecuteNonQuery(@"
                    UPDATE family_members SET
                        relationship = @Rel,
                        full_name = @Name,
                        date_of_birth = @DOB,
                        life_status = @Status,
                        current_address = @Addr,
                        phone_number = @Phone,
                        social_contact = @Social,
                        is_emergency_contact = @IsEmergency,
                        updated_at = GETDATE()
                    WHERE family_id = @Id AND employee_id = @Emp",
                    new[]
                    {
                        new SqlParameter("@Rel", rel),
                        new SqlParameter("@Name", name),
                        new SqlParameter("@DOB", string.IsNullOrEmpty(dob) ? (object)DBNull.Value : dob),
                        new SqlParameter("@Status", status),
                        new SqlParameter("@Addr", string.IsNullOrEmpty(addr) ? (object)DBNull.Value : addr),
                        new SqlParameter("@Phone", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone),
                        new SqlParameter("@Social", string.IsNullOrEmpty(social) ? (object)DBNull.Value : social),
                        new SqlParameter("@IsEmergency", isEmergency),
                        new SqlParameter("@Id", famId),
                        new SqlParameter("@Emp", EmpId)
                    });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Edit Family', 'Employee updated a family member')",
                        new[] {
                            new SqlParameter("@UId", userId),
                            new SqlParameter("@EId", EmpId)
                        });
                }
                catch { }

                Response.Write("{\"ok\":true,\"family_id\":" + famId + "}");
            }
            catch (Exception ex)
            {
                Response.StatusCode = 400;
                Response.Write("{\"error\":" + new JavaScriptSerializer().Serialize(ex.Message) + "}");
            }
            Response.End();
        }

        private void ServeDelete()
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
                int famId;
                if (!int.TryParse(Request.QueryString["deleteId"], out famId))
                    throw new Exception("Invalid id");

                var check = DatabaseHelper.ExecuteQuery(
                    "SELECT COUNT(*) AS c FROM family_members WHERE family_id = @Id AND employee_id = @Emp",
                    new[] {
                        new SqlParameter("@Id", famId),
                        new SqlParameter("@Emp", EmpId)
                    });
                if (Convert.ToInt32(check.Rows[0]["c"]) == 0)
                    throw new Exception("Member not found or not yours");

                DatabaseHelper.ExecuteNonQuery(
                    "DELETE FROM family_members WHERE family_id = @Id AND employee_id = @Emp",
                    new[] {
                        new SqlParameter("@Id", famId),
                        new SqlParameter("@Emp", EmpId)
                    });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Delete Family', 'Employee removed a family member')",
                        new[] {
                            new SqlParameter("@UId", userId),
                            new SqlParameter("@EId", EmpId)
                        });
                }
                catch { }

                Response.Write("{\"ok\":true}");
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

        protected void btnSaveFamily_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtRelationship.Text) || string.IsNullOrWhiteSpace(txtFullName.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    "Swal.fire('Error', 'Relationship and Full Name are required.', 'error');", true);
                return;
            }

            string phone = txtPhone.Text.Trim();
            if (!string.IsNullOrEmpty(phone) && !ValidationHelper.IsValidPhone(phone))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "phoneErr",
                    "Swal.fire('Invalid Phone', 'Please enter a valid phone number.', 'warning');", true);
                return;
            }

            try
            {
                string query = @"
                    INSERT INTO family_members
                        (employee_id, relationship, full_name, date_of_birth, life_status,
                         current_address, phone_number, social_contact,
                         is_emergency_contact, created_at, updated_at)
                    VALUES
                        (@EmpId, @Rel, @Name, @DOB, @Status,
                         @Address, @Phone, @Social,
                         @IsEmergency, GETDATE(), GETDATE())";

                DatabaseHelper.ExecuteNonQuery(query, new[] {
                    new SqlParameter("@EmpId", EmpId),
                    new SqlParameter("@Rel", txtRelationship.Text.Trim()),
                    new SqlParameter("@Name", txtFullName.Text.Trim()),
                    new SqlParameter("@DOB", string.IsNullOrEmpty(txtDOB.Text) ? (object)DBNull.Value : txtDOB.Text),
                    new SqlParameter("@Status", ddlLifeStatus.SelectedValue),
                    new SqlParameter("@Address", string.IsNullOrEmpty(txtAddress.Text) ? (object)DBNull.Value : txtAddress.Text.Trim()),
                    new SqlParameter("@Phone", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone),
                    new SqlParameter("@Social", string.IsNullOrEmpty(txtSocial.Text) ? (object)DBNull.Value : txtSocial.Text.Trim()),
                    new SqlParameter("@IsEmergency", chkEmergency.Checked)
                });

                try
                {
                    string userId = Session["UserId"]?.ToString() ?? "0";
                    DatabaseHelper.ExecuteNonQuery(
                        "INSERT INTO activity_logs (user_id, employee_id, action_type, description) VALUES (@UId, @EId, 'Add Family', 'Employee added a family member')",
                        new[] {
                            new SqlParameter("@UId", userId),
                            new SqlParameter("@EId", EmpId)
                        });
                }
                catch { }

                txtRelationship.Text = "";
                txtFullName.Text = "";
                txtDOB.Text = "";
                txtAddress.Text = "";
                txtPhone.Text = "";
                txtSocial.Text = "";
                chkEmergency.Checked = false;

                LoadFamily();

                ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                    "Swal.fire({icon:'success', title:'Added!', text:'Family member added successfully.', confirmButtonColor:'#2563eb'}).then(()=>{ bootstrap.Modal.getOrCreateInstance(document.getElementById('addFamilyModal')).hide(); });", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                    $"Swal.fire('Error', {new JavaScriptSerializer().Serialize(ex.Message)}, 'error');", true);
            }
        }
    }
}