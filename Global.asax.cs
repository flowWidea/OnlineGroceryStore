using System;
using System.Security.Principal;
using System.Web;
using System.Web.Security;

public partial class Global : HttpApplication
{
    protected void Application_AuthenticateRequest(object sender, EventArgs e)
    {
        HttpCookie authCookie = Context.Request.Cookies[FormsAuthentication.FormsCookieName];
        if (authCookie == null) return;

        try
        {
            FormsAuthenticationTicket ticket = FormsAuthentication.Decrypt(authCookie.Value);
            if (ticket == null || ticket.Expired) return;

            string role = ticket.UserData;
            string[] roles = string.IsNullOrEmpty(role) ? new string[0] : new[] { role };

            GenericIdentity identity = new GenericIdentity(ticket.Name, "Forms");
            Context.User = new GenericPrincipal(identity, roles);
        }
        catch
        {
        }
    }
}