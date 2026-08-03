using System;
using System.Data;
using System.Data.SqlClient;

public partial class Member_PaymentSuccess : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        int orderId;
        int.TryParse(Request.QueryString["orderId"], out orderId);
        string data = Request.QueryString["data"];

        if (orderId == 0 || string.IsNullOrEmpty(data))
        {
            Fail("Missing payment information. If you completed a payment, check My Orders before retrying.");
            return;
        }

        int userId = Convert.ToInt32(Session["UserId"]);

        DataTable dt = DBHelper.ExecuteQuery(
            "SELECT TotalAmount, TransactionUuid, IsPaid FROM Orders WHERE OrderId = @OrderId AND UserId = @UserId",
            new SqlParameter("@OrderId", orderId), new SqlParameter("@UserId", userId));

        if (dt.Rows.Count == 0)
        {
            Fail("Order not found.");
            return;
        }

        DataRow row = dt.Rows[0];

        if (Convert.ToBoolean(row["IsPaid"]))
        {
            Succeed("This order was already marked as paid.");
            return;
        }

        decimal expectedAmount = Convert.ToDecimal(row["TotalAmount"]);
        string expectedUuid = row["TransactionUuid"].ToString();

        EsewaCallback callback;
        try
        {
            callback = EsewaHelper.DecodeAndVerify(data);
        }
        catch
        {
            Fail("Could not read the response from eSewa. Please contact support with your order number.");
            return;
        }

        // 1) Signature must be valid, 2) the transaction must be for THIS order
        // (matching transaction_uuid), and 3) eSewa must report it complete.
        if (!callback.SignatureValid)
        {
            Fail("Payment could not be verified (signature mismatch). Please try again or contact support.");
            return;
        }

        if (callback.TransactionUuid != expectedUuid)
        {
            Fail("Payment response did not match this order. Please contact support with your order number.");
            return;
        }

        if (callback.Status != "COMPLETE")
        {
            Fail("eSewa reported this payment as: " + callback.Status + ". Please try again.");
            return;
        }

        // Defence in depth: independently ask eSewa's server whether the
        // transaction really completed, rather than trusting the redirect alone.
        string serverStatus;
        try
        {
            serverStatus = EsewaHelper.CheckStatus(expectedAmount, expectedUuid);
        }
        catch
        {
            serverStatus = null; // eSewa's status endpoint could not be reached
        }

        if (serverStatus != null && serverStatus != "COMPLETE")
        {
            Fail("Payment verification failed with eSewa's server. Please contact support with your order number.");
            return;
        }

        DBHelper.ExecuteNonQuery(
            @"UPDATE Orders SET IsPaid = 1, PaymentMethod = 'eSewa', TransactionCode = @Code
              WHERE OrderId = @OrderId",
            new SqlParameter("@Code", (object)callback.TransactionCode ?? DBNull.Value),
            new SqlParameter("@OrderId", orderId));

        Succeed("Payment received via eSewa. Your order is now being processed.");
    }

    private void Succeed(string message)
    {
        lblHeading.Text = "Payment Successful";
        lblMessage.Text = message;
        lblMessage.Style["color"] = "#2e7d32";
    }

    private void Fail(string message)
    {
        lblHeading.Text = "Payment Not Confirmed";
        lblMessage.Text = message;
        lblMessage.Style["color"] = "#c62828";
    }
}
