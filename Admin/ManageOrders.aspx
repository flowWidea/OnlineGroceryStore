<%@ Page Title="Manage Orders" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ManageOrders.aspx.cs" Inherits="Admin_ManageOrders" %>
<%@ Register Src="~/Controls/OrderStatusBadge.ascx" TagPrefix="uc" TagName="OrderStatusBadge" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Manage Orders</h2>

    <div class="form-box" style="max-width:100%;">
        <label for="ddlStatusFilter">Filter by status</label>
        <asp:DropDownList ID="ddlStatusFilter" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged">
            <asp:ListItem Text="All" Value="All" />
            <asp:ListItem Text="Pending" Value="Pending" />
            <asp:ListItem Text="Out for Delivery" Value="OutForDelivery" />
            <asp:ListItem Text="Delivered" Value="Delivered" />
            <asp:ListItem Text="Cancelled" Value="Cancelled" />
        </asp:DropDownList>
    </div>

    <asp:Label ID="lblMessage" runat="server" style="display:block;margin:10px 0;color:#2e7d32;"></asp:Label>

    <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="false" CssClass="data-table"
        DataKeyNames="OrderId" OnRowCommand="gvOrders_RowCommand" GridLines="None">
        <Columns>
            <asp:BoundField DataField="OrderId" HeaderText="Order #" />
            <asp:BoundField DataField="FullName" HeaderText="Customer" />
            <asp:BoundField DataField="OrderDate" HeaderText="Date" DataFormatString="{0:dd MMM yyyy HH:mm}" />
            <asp:BoundField DataField="TotalAmount" HeaderText="Total" DataFormatString="{0:0.00}" />
            <asp:TemplateField HeaderText="Paid">
    <ItemTemplate>
        <span class='<%# (bool)Eval("IsPaid") ? "paid-badge paid-yes" : "paid-badge paid-no" %>'>
            <i class='<%# (bool)Eval("IsPaid") ? "fa-solid fa-circle-check" : "fa-solid fa-circle-xmark" %>'></i>
            <%# (bool)Eval("IsPaid") ? "Paid (eSewa)" : "Unpaid" %>
        </span>
    </ItemTemplate>
</asp:TemplateField>
            <asp:BoundField DataField="DeliveryAddress" HeaderText="Address" />
            <asp:TemplateField HeaderText="Status">
                <ItemTemplate>
                    <uc:OrderStatusBadge ID="badge1" runat="server" Status='<%# Eval("Status") %>' />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:LinkButton runat="server" CommandName="SetPending" CommandArgument='<%# Eval("OrderId") %>'>Pending</asp:LinkButton> |
                    <asp:LinkButton runat="server" CommandName="SetOutForDelivery" CommandArgument='<%# Eval("OrderId") %>'>Out for Delivery</asp:LinkButton> |
                    <asp:LinkButton runat="server" CommandName="SetDelivered" CommandArgument='<%# Eval("OrderId") %>'>Delivered</asp:LinkButton> |
                    <asp:LinkButton runat="server" CommandName="SetCancelled" CommandArgument='<%# Eval("OrderId") %>'
                        OnClientClick="return confirm('Cancel this order?');">Cancel</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

</asp:Content>
