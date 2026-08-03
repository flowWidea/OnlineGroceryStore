using System;
using System.Web.Security;
using System.Web.UI;

public partial class SiteMaster : MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        bool isLoggedIn = Context.User != null && Context.User.Identity.IsAuthenticated;
        bool isAdmin = isLoggedIn && Context.User.IsInRole("Admin");

        lnkLogin.Visible = !isLoggedIn;
        lnkRegister.Visible = !isLoggedIn;
        lnkLogout.Visible = isLoggedIn;
        lnkCart.Visible = isLoggedIn && !isAdmin;
        lnkOrders.Visible = isLoggedIn && !isAdmin;
        lnkProfile.Visible = isLoggedIn;
        lnkAdmin.Visible = isAdmin;

        // Feedback means different things for the two roles: members submit
        // it, admins review and reply to it - same nav slot, different destination.
        lnkFeedback.Visible = isLoggedIn;
        lnkFeedback.NavigateUrl = isAdmin ? "~/Admin/ManageFeedback.aspx" : "~/Feedback.aspx";

        if (isLoggedIn)
        {
            lblWelcome.Text = "Hi, " + Context.User.Identity.Name;
        }
    }

    protected void lnkLogout_Click(object sender, EventArgs e)
    {
        FormsAuthentication.SignOut();
        Session.Clear();
        Response.Redirect("~/Default.aspx");
    }
}
