using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Script.Serialization;

namespace BophaKhmer
{
    public partial class CreateDepartment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            AuthHelper.RequireAdmin(this);
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string code = txtCode.Text.Trim();
            string name = txtName.Text.Trim();
            string desc = txtDesc.Text.Trim();

            if (string.IsNullOrWhiteSpace(code) || string.IsNullOrWhiteSpace(name))
            {
                ClientScript.RegisterStartupScript(GetType(), "req",
                    "Swal.fire({icon:'warning', title:'Required Fields', text:'Department Code and Department Name are required.', heightAuto:false, scrollbarPadding:false});", true);
                return;
            }

            try
            {
                // Server-side duplicate check (ISNULL handles empty departments table)
                DataTable dup = DatabaseHelper.ExecuteQuery(
                    @"SELECT
                        ISNULL(SUM(CASE WHEN UPPER(LTRIM(RTRIM(department_code))) = UPPER(@Code) THEN 1 ELSE 0 END), 0) AS code_cnt,
                        ISNULL(SUM(CASE WHEN LOWER(LTRIM(RTRIM(department_name))) = LOWER(@Name) THEN 1 ELSE 0 END), 0) AS name_cnt
                      FROM departments",
                    new[] {
                        new SqlParameter("@Code", code),
                        new SqlParameter("@Name", name)
                    });

                int codeCnt = (dup.Rows.Count > 0 && dup.Rows[0]["code_cnt"] != DBNull.Value)
                    ? Convert.ToInt32(dup.Rows[0]["code_cnt"])
                    : 0;

                int nameCnt = (dup.Rows.Count > 0 && dup.Rows[0]["name_cnt"] != DBNull.Value)
                    ? Convert.ToInt32(dup.Rows[0]["name_cnt"])
                    : 0;

                if (codeCnt > 0 || nameCnt > 0)
                {
                    string msg = (codeCnt > 0 && nameCnt > 0)
                        ? "Both Department Code and Department Name already exist."
                        : (codeCnt > 0 ? $"Department Code \"{code}\" already exists." : $"Department Name \"{name}\" already exists.");

                    ClientScript.RegisterStartupScript(GetType(), "dup",
                        $"Swal.fire({{icon:'warning', title:'Duplicate Department', text:{new JavaScriptSerializer().Serialize(msg)}, heightAuto:false, scrollbarPadding:false}});", true);
                    return;
                }

                DatabaseHelper.ExecuteNonQuery(
                    "INSERT INTO departments (department_name, department_code, description, department_status) VALUES (@Name, @Code, @Desc, 'Active')",
                    new[] {
                        new SqlParameter("@Name", name),
                        new SqlParameter("@Code", code),
                        new SqlParameter("@Desc", string.IsNullOrEmpty(desc) ? (object)DBNull.Value : desc)
                    });

                ClientScript.RegisterStartupScript(GetType(), "s",
                    "Swal.fire({icon:'success', title:'Success', text:'Department added!', heightAuto:false, scrollbarPadding:false}).then(()=>location.href='DepartmentList.aspx');", true);
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(GetType(), "e",
                    $"Swal.fire({{icon:'error', title:'Error', text:{new JavaScriptSerializer().Serialize(ex.Message)}, heightAuto:false, scrollbarPadding:false}});", true);
            }
        }
    }
}