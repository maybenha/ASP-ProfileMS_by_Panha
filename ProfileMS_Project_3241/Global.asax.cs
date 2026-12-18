using System;
using System.Web;

namespace ProfileMS_Project_3241
{
    public class Global : HttpApplication
    {
        protected void Application_Start(object sender, EventArgs e)
        {
        }

        // We do NOT need Application_AuthenticateRequest here.
        // Security is handled perfectly by MasterPage.master.cs and AuthHelper.cs.
    }
}