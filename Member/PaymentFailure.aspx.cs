using System;

public partial class Member_PaymentFailure : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string orderId = Request.QueryString["orderId"];
        lnkRetry.NavigateUrl = "~/Member/Payment.aspx?orderId=" + Server.UrlEncode(orderId ?? "");
    }
}
