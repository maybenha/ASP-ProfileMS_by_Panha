using System;
using System.Web;
using System.Web.UI;

public class AuthHelper
{
    public static bool IsLoggedIn
    {
        get { return HttpContext.Current.Session["UserId"] != null; }
    }

    public static string UserRole
    {
        get { return HttpContext.Current.Session["Role"]?.ToString(); }
    }

    public static string EmployeeId
    {
        get { return HttpContext.Current.Session["EmployeeId"]?.ToString(); }
    }

    public static int UserId
    {
        get { return Convert.ToInt32(HttpContext.Current.Session["UserId"]); }
    }

    public static void RequireLogin(Page page)
    {
        if (!IsLoggedIn)
        {
            HttpContext.Current.Response.Redirect("Login.aspx");
        }
    }

    public static void RequireAdmin(Page page)
    {
        RequireLogin(page);
        if (UserRole != "Admin")
        {
            HttpContext.Current.Response.Redirect("EmployeeHome.aspx");
        }
    }
}