using System;
using System.Data;
using System.Data.SqlClient;

public partial class Member_OrderHistory : System.Web.UI.Page
{
    private int UserId { get { return Convert.ToInt32(Session["UserId"]); } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["placed"] == "1") lblPlacedNotice.Visible = true;

        if (!IsPostBack) BindOrders();
    }

    private void BindOrders()
    {
        DataTable dt = DBHelper.ExecuteQuery(
            @"SELECT OrderId, OrderDate, Status, TotalAmount, DeliveryAddress, IsPaid
              FROM Orders WHERE UserId = @UserId ORDER BY OrderDate DESC",
            new SqlParameter("@UserId", UserId));

        rptOrders.DataSource = dt;
        rptOrders.DataBind();

        lblEmpty.Visible = dt.Rows.Count == 0;
    }

    protected void rptOrders_ItemDataBound(object sender, System.Web.UI.WebControls.RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType != System.Web.UI.WebControls.ListItemType.Item &&
            e.Item.ItemType != System.Web.UI.WebControls.ListItemType.AlternatingItem) return;

        DataRowView row = (DataRowView)e.Item.DataItem;
        bool isPaid = Convert.ToBoolean(row["IsPaid"]);
        string status = row["Status"].ToString();
        int orderId = Convert.ToInt32(row["OrderId"]);

        System.Web.UI.WebControls.Label lblPaid = (System.Web.UI.WebControls.Label)e.Item.FindControl("lblPaid");
        System.Web.UI.WebControls.HyperLink lnkPayNow = (System.Web.UI.WebControls.HyperLink)e.Item.FindControl("lnkPayNow");
        System.Web.UI.WebControls.LinkButton btnCancelOrder = (System.Web.UI.WebControls.LinkButton)e.Item.FindControl("btnCancelOrder");

        lblPaid.Visible = isPaid;
        lnkPayNow.Visible = !isPaid;
        if (!isPaid)
        {
            lnkPayNow.NavigateUrl = ResolveUrl("~/Member/Payment.aspx") + "?orderId=" + orderId;
        }

        // Members can only cancel while an order is still Pending - once
        // it's out for delivery/delivered/already cancelled, cancelling
        // from here no longer makes sense.
        btnCancelOrder.Visible = status == "Pending";
    }

    protected void rptOrders_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
    {
        if (e.CommandName != "CancelOrder") return;

        int orderId = Convert.ToInt32(e.CommandArgument);
        CancelOrder(orderId);
        BindOrders();
    }

    /// <summary>
    /// Cancels a member's own order (only while it's still Pending) and
    /// restores the stock that was reserved for it when the order was placed.
    /// </summary>
    private void CancelOrder(int orderId)
    {
        // Only allow cancelling your OWN pending order - re-check both
        // conditions server-side rather than trusting the hidden button state.
        object statusObj = DBHelper.ExecuteScalar(
            "SELECT Status FROM Orders WHERE OrderId = @OrderId AND UserId = @UserId",
            new SqlParameter("@OrderId", orderId), new SqlParameter("@UserId", UserId));

        if (statusObj == null || statusObj.ToString() != "Pending")
        {
            lblPlacedNotice.Visible = false;
            return; // Nothing to do - already moving, already cancelled, or not this member's order.
        }

        DataTable items = DBHelper.ExecuteQuery(
            "SELECT ProductId, Quantity FROM OrderItems WHERE OrderId = @OrderId",
            new SqlParameter("@OrderId", orderId));

        foreach (DataRow row in items.Rows)
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE Products SET StockQty = StockQty + @Qty WHERE ProductId = @ProductId",
                new SqlParameter("@Qty", row["Quantity"]), new SqlParameter("@ProductId", row["ProductId"]));
        }

        DBHelper.ExecuteNonQuery(
            "UPDATE Orders SET Status = 'Cancelled' WHERE OrderId = @OrderId AND UserId = @UserId",
            new SqlParameter("@OrderId", orderId), new SqlParameter("@UserId", UserId));
    }

    /// <summary>Used by the nested repeater in the markup to fetch line items for one order.</summary>
    protected DataTable GetItems(object orderId)
    {
        return DBHelper.ExecuteQuery(
            @"SELECT p.ProductName, oi.Quantity, oi.UnitPrice
              FROM OrderItems oi JOIN Products p ON p.ProductId = oi.ProductId
              WHERE oi.OrderId = @OrderId",
            new SqlParameter("@OrderId", Convert.ToInt32(orderId)));
    }
}