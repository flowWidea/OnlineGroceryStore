using System;
using System.Data.SqlClient;

public partial class Admin_ManageOrders : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindGrid("All");
    }

    private void BindGrid(string status)
    {
        string sql = @"SELECT o.OrderId, u.FullName, o.OrderDate, o.TotalAmount, o.DeliveryAddress, o.Status, o.IsPaid
                       FROM Orders o JOIN Users u ON u.UserId = o.UserId";
        if (status != "All") sql += " WHERE o.Status = @Status";
        sql += " ORDER BY o.OrderDate DESC";

        gvOrders.DataSource = status == "All"
            ? DBHelper.ExecuteQuery(sql)
            : DBHelper.ExecuteQuery(sql, new SqlParameter("@Status", status));
        gvOrders.DataBind();
    }

    protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindGrid(ddlStatusFilter.SelectedValue);
    }

    protected void gvOrders_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int orderId = Convert.ToInt32(e.CommandArgument);
        string newStatus = null;

        switch (e.CommandName)
        {
            case "SetPending": newStatus = "Pending"; break;
            case "SetOutForDelivery": newStatus = "OutForDelivery"; break;
            case "SetDelivered": newStatus = "Delivered"; break;
            case "SetCancelled": newStatus = "Cancelled"; break;
        }

        if (newStatus != null)
        {
            using (System.Data.DataTable currentStatusDt = DBHelper.ExecuteQuery(
                "SELECT Status FROM Orders WHERE OrderId = @Id", new SqlParameter("@Id", orderId)))
            {
                string currentStatus = currentStatusDt.Rows.Count > 0 ? currentStatusDt.Rows[0]["Status"].ToString() : null;

                // Only restore stock the FIRST time an order moves into
                // Cancelled - guards against double-crediting stock if an
                // admin clicks Cancel more than once on an already-cancelled order.
                if (newStatus == "Cancelled" && currentStatus != "Cancelled")
                {
                    System.Data.DataTable items = DBHelper.ExecuteQuery(
                        "SELECT ProductId, Quantity FROM OrderItems WHERE OrderId = @OrderId",
                        new SqlParameter("@OrderId", orderId));

                    foreach (System.Data.DataRow row in items.Rows)
                    {
                        DBHelper.ExecuteNonQuery(
                            "UPDATE Products SET StockQty = StockQty + @Qty WHERE ProductId = @ProductId",
                            new SqlParameter("@Qty", row["Quantity"]), new SqlParameter("@ProductId", row["ProductId"]));
                    }
                }
            }

            DBHelper.ExecuteNonQuery(
                "UPDATE Orders SET Status = @Status WHERE OrderId = @Id",
                new SqlParameter("@Status", newStatus), new SqlParameter("@Id", orderId));
            lblMessage.Text = "Order #" + orderId + " updated to " + newStatus + ".";
        }

        BindGrid(ddlStatusFilter.SelectedValue);
    }
}
