<%@ Page Title="My Cart" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Cart.aspx.cs" Inherits="Member_Cart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>My Cart</h2>

    <asp:Label ID="lblMessage" runat="server" style="display:block;color:#2e7d32;margin-bottom:10px;"></asp:Label>

    <asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="false" CssClass="data-table"
        DataKeyNames="CartItemId" OnRowCommand="gvCart_RowCommand" GridLines="None">
        <Columns>
            <asp:BoundField DataField="ProductName" HeaderText="Product" />
            <asp:BoundField DataField="Price" HeaderText="Unit Price" DataFormatString="{0:0.00}" />
            <asp:TemplateField HeaderText="Quantity">
                <ItemTemplate>
                    <asp:TextBox ID="txtQty" runat="server" Text='<%# Eval("Quantity") %>' Width="50" />
                    <asp:LinkButton ID="btnUpdate" runat="server" CommandName="UpdateQty"
                        CommandArgument='<%# Eval("CartItemId") %>' Text="Update" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Subtotal">
                <ItemTemplate>
                    <%# Eval("Subtotal", "{0:0.00}") %>
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="">
                <ItemTemplate>
                    <asp:LinkButton ID="btnRemove" runat="server" CommandName="RemoveItem"
                        CommandArgument='<%# Eval("CartItemId") %>' Text="Remove"
                        OnClientClick="return confirm('Remove this item from your cart?');" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
        <EmptyDataTemplate>Your cart is empty. <a href="~/Default.aspx" runat="server">Browse products</a>.</EmptyDataTemplate>
    </asp:GridView>

    <h3 style="margin-top:16px;">Total: <asp:Label ID="lblTotal" runat="server" /></h3>

    <div class="form-box" style="max-width:100%;">
        <label for="txtDeliveryAddress">Delivery Address</label>
        <asp:TextBox ID="txtDeliveryAddress" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtDeliveryAddress"
            CssClass="error-text" ErrorMessage="Delivery address is required to checkout." Display="Dynamic" />
        <asp:Button ID="btnCheckout" runat="server" Text="Checkout" CssClass="btn-primary" OnClick="btnCheckout_Click" />
    </div>

</asp:Content>
