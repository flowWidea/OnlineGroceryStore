using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web;

public partial class Member_Payment : System.Web.UI.Page
{
    private int OrderId
    {
        get
        {
            int id;
            int.TryParse(Request.QueryString["orderId"], out id);
            return id;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadOrder();
    }

    private void LoadOrder()
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        DataTable dt = DBHelper.ExecuteQuery(
            "SELECT OrderId, TotalAmount, IsPaid FROM Orders WHERE OrderId = @OrderId AND UserId = @UserId",
            new SqlParameter("@OrderId", OrderId), new SqlParameter("@UserId", userId));

        if (dt.Rows.Count == 0)
        {
            pnlSummary.Visible = false;
            lblMessage.Text = "Order not found.";
            return;
        }

        DataRow row = dt.Rows[0];

        if (Convert.ToBoolean(row["IsPaid"]))
        {
            pnlSummary.Visible = false;
            lblMessage.Text = "This order has already been paid for.";
            return;
        }

        lblOrderId.Text = row["OrderId"].ToString();
        lblAmount.Text = "Rs. " + Convert.ToDecimal(row["TotalAmount"]).ToString("0.00");
    }

    protected void btnPayEsewa_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        DataTable dt = DBHelper.ExecuteQuery(
            "SELECT TotalAmount, IsPaid FROM Orders WHERE OrderId = @OrderId AND UserId = @UserId",
            new SqlParameter("@OrderId", OrderId), new SqlParameter("@UserId", userId));

        if (dt.Rows.Count == 0 || Convert.ToBoolean(dt.Rows[0]["IsPaid"]))
        {
            lblMessage.Text = "This order can't be paid for right now.";
            return;
        }

        decimal totalAmount = Convert.ToDecimal(dt.Rows[0]["TotalAmount"]);
        string transactionUuid = EsewaHelper.GenerateTransactionUuid(OrderId);

        // Remember which transaction_uuid belongs to this order, so the
        // callback page can look the order back up and verify amounts match.
        DBHelper.ExecuteNonQuery(
            "UPDATE Orders SET TransactionUuid = @Uuid WHERE OrderId = @OrderId",
            new SqlParameter("@Uuid", transactionUuid), new SqlParameter("@OrderId", OrderId));

        string signature = EsewaHelper.BuildInitiationSignature(totalAmount, transactionUuid);

        string baseUrl = Request.Url.GetLeftPart(UriPartial.Authority) + ResolveUrl("~/");
        string successUrl = baseUrl + "Member/PaymentSuccess.aspx?orderId=" + OrderId;
        string failureUrl = baseUrl + "Member/PaymentFailure.aspx?orderId=" + OrderId;

        RenderAutoSubmitForm(totalAmount, transactionUuid, signature, successUrl, failureUrl);
    }

    /// <summary>
    /// ASP.NET Web Forms pages only allow one server-side &lt;form runat="server"&gt;,
    /// and HTML doesn't allow nested &lt;form&gt; tags, so we can't POST straight
    /// to eSewa from inside Payment.aspx's own form. Instead we render a tiny
    /// standalone HTML "bridge" page here with its own plain form that
    /// auto-submits itself to eSewa on load.
    /// </summary>
    private void RenderAutoSubmitForm(decimal totalAmount, string transactionUuid, string signature,
        string successUrl, string failureUrl)
    {
        Response.Clear();
        Response.ContentType = "text/html";

        StringBuilder html = new StringBuilder();
        html.Append("<!DOCTYPE html><html><head><meta charset='utf-8'><title>Redirecting to eSewa...</title></head><body>");
        html.Append("<p>Redirecting you to eSewa, please wait...</p>");
        html.Append("<form id='esewaForm' method='POST' action='").Append(EsewaHelper.PaymentFormUrl).Append("'>");

        AppendHidden(html, "amount", EsewaHelper.FormatAmount(totalAmount));
        AppendHidden(html, "tax_amount", "0");
        AppendHidden(html, "total_amount", EsewaHelper.FormatAmount(totalAmount));
        AppendHidden(html, "transaction_uuid", transactionUuid);
        AppendHidden(html, "product_code", EsewaHelper.ProductCode);
        AppendHidden(html, "product_service_charge", "0");
        AppendHidden(html, "product_delivery_charge", "0");
        AppendHidden(html, "success_url", successUrl);
        AppendHidden(html, "failure_url", failureUrl);
        AppendHidden(html, "signed_field_names", "total_amount,transaction_uuid,product_code");
        AppendHidden(html, "signature", signature);

        html.Append("</form>");
        html.Append("<script>document.getElementById('esewaForm').submit();</script>");
        html.Append("</body></html>");

        Response.Write(html.ToString());
        Response.End();
    }

    private void AppendHidden(StringBuilder html, string name, string value)
    {
        html.Append("<input type='hidden' name='").Append(name)
            .Append("' value='").Append(HttpUtility.HtmlAttributeEncode(value)).Append("' />");
    }
}
