using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class Member_Cart : System.Web.UI.Page
{
    private int UserId { get { return Convert.ToInt32(Session["UserId"]); } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindCart();
        }
    }

    private void BindCart()
    {
        DataTable dt = DBHelper.ExecuteQuery(
            @"SELECT c.CartItemId, p.ProductName, p.Price, c.Quantity, p.StockQty,
                     (p.Price * c.Quantity) AS Subtotal
              FROM CartItems c
              JOIN Products p ON p.ProductId = c.ProductId
              WHERE c.UserId = @UserId
              ORDER BY c.AddedDate",
            new SqlParameter("@UserId", UserId));

        gvCart.DataSource = dt;
        gvCart.DataBind();

        decimal total = 0;
        foreach (DataRow row in dt.Rows) total += Convert.ToDecimal(row["Subtotal"]);
        lblTotal.Text = total.ToString("0.00");
    }

    protected void gvCart_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int cartItemId = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "RemoveItem")
        {
            DBHelper.ExecuteNonQuery(
                "DELETE FROM CartItems WHERE CartItemId = @Id AND UserId = @UserId",
                new SqlParameter("@Id", cartItemId), new SqlParameter("@UserId", UserId));
            lblMessage.Text = "Item removed.";
        }
        else if (e.CommandName == "UpdateQty")
        {
            // Find the row's quantity textbox
            System.Web.UI.WebControls.GridViewRow row =
                (System.Web.UI.WebControls.GridViewRow)((System.Web.UI.WebControls.LinkButton)e.CommandSource).NamingContainer;
            System.Web.UI.WebControls.TextBox txtQty = (System.Web.UI.WebControls.TextBox)row.FindControl("txtQty");

            int qty;
            if (int.TryParse(txtQty.Text, out qty) && qty > 0)
            {
                // Validate against current stock before allowing the update.
                object stockObj = DBHelper.ExecuteScalar(
                    @"SELECT p.StockQty FROM CartItems c JOIN Products p ON p.ProductId = c.ProductId
                      WHERE c.CartItemId = @Id AND c.UserId = @UserId",
                    new SqlParameter("@Id", cartItemId), new SqlParameter("@UserId", UserId));

                int stock = stockObj != null ? Convert.ToInt32(stockObj) : 0;

                if (qty > stock)
                {
                    lblMessage.Text = "Only " + stock + " in stock for that item - quantity not changed.";
                    lblMessage.Style["color"] = "#c62828";
                }
                else
                {
                    DBHelper.ExecuteNonQuery(
                        "UPDATE CartItems SET Quantity = @Qty WHERE CartItemId = @Id AND UserId = @UserId",
                        new SqlParameter("@Qty", qty), new SqlParameter("@Id", cartItemId), new SqlParameter("@UserId", UserId));
                    lblMessage.Text = "Quantity updated.";
                    lblMessage.Style["color"] = "#2e7d32";
                }
            }
            else
            {
                lblMessage.Text = "Enter a valid quantity (whole number greater than 0).";
                lblMessage.Style["color"] = "#c62828";
            }
        }

        BindCart();
    }

    protected void btnCheckout_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        DataTable cart = DBHelper.ExecuteQuery(
            @"SELECT c.ProductId, p.ProductName, p.Price, c.Quantity, p.StockQty
              FROM CartItems c JOIN Products p ON p.ProductId = c.ProductId
              WHERE c.UserId = @UserId",
            new SqlParameter("@UserId", UserId));

        if (cart.Rows.Count == 0)
        {
            lblMessage.Text = "Your cart is empty.";
            lblMessage.Style["color"] = "#c62828";
            return;
        }

        // Validate stock for every line BEFORE touching the database, and
        // collect a clear message covering every short item at once rather
        // than making the member retry one item at a time.
        System.Text.StringBuilder shortages = new System.Text.StringBuilder();
        foreach (DataRow row in cart.Rows)
        {
            int requestedQty = Convert.ToInt32(row["Quantity"]);
            int availableStock = Convert.ToInt32(row["StockQty"]);
            if (requestedQty > availableStock)
            {
                shortages.Append(row["ProductName"]).Append(" (only ").Append(availableStock).Append(" left); ");
            }
        }

        if (shortages.Length > 0)
        {
            lblMessage.Text = "Not enough stock for: " + shortages.ToString().TrimEnd(' ', ';')
                + ". Please update the quantities in your cart before checking out.";
            lblMessage.Style["color"] = "#c62828";
            BindCart();
            return;
        }

        decimal total = 0;
        foreach (DataRow row in cart.Rows)
            total += Convert.ToDecimal(row["Price"]) * Convert.ToInt32(row["Quantity"]);

        // Create the order, add its line items, and decrement stock as one
        // atomic transaction - if anything fails (including a race where
        // someone else bought the last units between our check above and
        // now), the whole checkout rolls back and nothing is left half-done.
        string connString = ConfigurationManager.ConnectionStrings["GroceryDBConnection"].ConnectionString;
        int? newOrderId = null;

        using (SqlConnection conn = new SqlConnection(connString))
        {
            conn.Open();
            using (SqlTransaction tx = conn.BeginTransaction())
            {
                try
                {
                    int orderId;

                    using (SqlCommand cmdOrder = new SqlCommand(
                        @"INSERT INTO Orders (UserId, Status, TotalAmount, DeliveryAddress)
                          OUTPUT INSERTED.OrderId
                          VALUES (@UserId, 'Pending', @Total, @Address)", conn, tx))
                    {
                        cmdOrder.Parameters.AddWithValue("@UserId", UserId);
                        cmdOrder.Parameters.AddWithValue("@Total", total);
                        cmdOrder.Parameters.AddWithValue("@Address", txtDeliveryAddress.Text.Trim());
                        orderId = Convert.ToInt32(cmdOrder.ExecuteScalar());
                    }

                    foreach (DataRow row in cart.Rows)
                    {
                        int productId = Convert.ToInt32(row["ProductId"]);
                        int qty = Convert.ToInt32(row["Quantity"]);
                        decimal price = Convert.ToDecimal(row["Price"]);

                        using (SqlCommand cmdItem = new SqlCommand(
                            @"INSERT INTO OrderItems (OrderId, ProductId, Quantity, UnitPrice)
                              VALUES (@OrderId, @ProductId, @Qty, @Price)", conn, tx))
                        {
                            cmdItem.Parameters.AddWithValue("@OrderId", orderId);
                            cmdItem.Parameters.AddWithValue("@ProductId", productId);
                            cmdItem.Parameters.AddWithValue("@Qty", qty);
                            cmdItem.Parameters.AddWithValue("@Price", price);
                            cmdItem.ExecuteNonQuery();
                        }

                        // Only decrement if enough stock is STILL available right
                        // now (defends against a race with another member's
                        // simultaneous checkout). If 0 rows affected, someone
                        // beat us to it - abort the whole transaction.
                        using (SqlCommand cmdStock = new SqlCommand(
                            @"UPDATE Products SET StockQty = StockQty - @Qty
                              WHERE ProductId = @ProductId AND StockQty >= @Qty", conn, tx))
                        {
                            cmdStock.Parameters.AddWithValue("@Qty", qty);
                            cmdStock.Parameters.AddWithValue("@ProductId", productId);
                            int rowsAffected = cmdStock.ExecuteNonQuery();

                            if (rowsAffected == 0)
                            {
                                throw new InvalidOperationException(
                                    "Stock for '" + row["ProductName"] + "' changed while you were checking out. Please try again.");
                            }
                        }
                    }

                    using (SqlCommand cmdClearCart = new SqlCommand(
                        "DELETE FROM CartItems WHERE UserId = @UserId", conn, tx))
                    {
                        cmdClearCart.Parameters.AddWithValue("@UserId", UserId);
                        cmdClearCart.ExecuteNonQuery();
                    }

                    tx.Commit();
                    newOrderId = orderId; // Redirect happens outside this try/catch - see below.
                }
                catch (InvalidOperationException stockEx)
                {
                    tx.Rollback();
                    lblMessage.Text = stockEx.Message;
                    lblMessage.Style["color"] = "#c62828";
                }
                catch
                {
                    tx.Rollback();
                    lblMessage.Text = "Something went wrong placing your order. Please try again.";
                    lblMessage.Style["color"] = "#c62828";
                }
            }
        }

        // Response.Redirect throws a ThreadAbortException by design - doing it
        // here (outside the try/catch above) means that abort can't be mistaken
        // for a real error and trigger a rollback of a transaction we already committed.
        if (newOrderId.HasValue)
        {
            Response.Redirect("~/Member/Payment.aspx?orderId=" + newOrderId.Value);
        }
        else
        {
            BindCart();
        }
    }
}