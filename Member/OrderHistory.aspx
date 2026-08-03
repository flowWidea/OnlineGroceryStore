<%@ Page Title="My Orders" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="OrderHistory.aspx.cs" Inherits="Member_OrderHistory" %>
<%@ Register Src="~/Controls/OrderStatusBadge.ascx" TagPrefix="uc" TagName="OrderStatusBadge" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>My Orders</h2>

    <asp:Label ID="lblPlacedNotice" runat="server" Visible="false"
        style="display:block;color:#2e7d32;margin-bottom:10px;"
        Text="Order placed successfully! You can track its status below." />

    <asp:Repeater ID="rptOrders" runat="server" OnItemDataBound="rptOrders_ItemDataBound" OnItemCommand="rptOrders_ItemCommand">
        <ItemTemplate>
            <div class="product-card" style="text-align:left;margin-bottom:12px;">
                <strong>Order #<%# Eval("OrderId") %></strong>
                &nbsp;|&nbsp; <%# Eval("OrderDate", "{0:dd MMM yyyy, HH:mm}") %>
                &nbsp;|&nbsp; Status:
                <uc:OrderStatusBadge ID="badge1" runat="server" Status='<%# Eval("Status") %>' />
                <br />
                Total: <%# Eval("TotalAmount", "{0:0.00}") %>
                &nbsp;|&nbsp; Deliver to: <%# Eval("DeliveryAddress") %>
                <br />
                Payment:
                <asp:Label ID="lblPaid" runat="server" Text="Paid via eSewa" style="color:#2e7d32;font-weight:bold;" />
                <asp:HyperLink ID="lnkPayNow" runat="server" CssClass="btn-primary"
                    style="display:inline-block;padding:4px 10px;text-decoration:none;">Pay Now</asp:HyperLink>

                <table class="data-table" style="margin-top:8px;">
                    <tr><th>Product</th><th>Qty</th><th>Unit Price</th></tr>
                    <asp:Repeater ID="rptItems" runat="server" DataSource='<%# GetItems(Eval("OrderId")) %>'>
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("ProductName") %></td>
                                <td><%# Eval("Quantity") %></td>
                                <td><%# Eval("UnitPrice", "{0:0.00}") %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </table>

                <a href='<%# ResolveUrl("~/Feedback.aspx") %>?orderId=<%# Eval("OrderId") %>' style="font-size:0.85em;">Leave feedback for this order</a>

                <asp:LinkButton ID="btnCancelOrder" runat="server" CommandName="CancelOrder" CommandArgument='<%# Eval("OrderId") %>'
                    style="display:block;margin-top:8px;color:#c62828;font-size:0.85em;"
                    OnClientClick="return confirm('Cancel this order? This cannot be undone.');">Cancel this order</asp:LinkButton>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <asp:Label ID="lblEmpty" runat="server" Visible="false" Text="You haven't placed any orders yet." />

</asp:Content>