<%@ Page Title="Manage Products" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ManageProducts.aspx.cs" Inherits="Admin_ManageProducts" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Manage Products</h2>

    <div class="form-box" style="max-width:100%;">
        <asp:HiddenField ID="hdnProductId" runat="server" Value="0" />

        <label for="txtProductName">Product Name</label>
        <asp:TextBox ID="txtProductName" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtProductName"
            CssClass="error-text" ErrorMessage="Product name is required." Display="Dynamic" />

        <label for="ddlCategory">Category</label>
        <asp:DropDownList ID="ddlCategory" runat="server" DataTextField="CategoryName" DataValueField="CategoryId" />

        <label for="txtPrice">Price</label>
        <asp:TextBox ID="txtPrice" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice"
            CssClass="error-text" ErrorMessage="Price is required." Display="Dynamic" />
        <asp:RangeValidator ID="rvPrice" runat="server" ControlToValidate="txtPrice"
            CssClass="error-text" ErrorMessage="Price must be a positive number." Display="Dynamic"
            Type="Currency" MinimumValue="0.01" MaximumValue="99999" />

        <label for="txtUnit">Unit (e.g. kg, litre, each)</label>
        <asp:TextBox ID="txtUnit" runat="server"></asp:TextBox>

        <label for="txtStock">Stock Quantity</label>
        <asp:TextBox ID="txtStock" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvStock" runat="server" ControlToValidate="txtStock"
            CssClass="error-text" ErrorMessage="Stock quantity is required." Display="Dynamic" />
        <asp:RangeValidator ID="rvStock" runat="server" ControlToValidate="txtStock"
            CssClass="error-text" ErrorMessage="Stock must be zero or more." Display="Dynamic"
            Type="Integer" MinimumValue="0" MaximumValue="999999" />

        <label for="txtImageUrl">Image URL</label>
        <asp:TextBox ID="txtImageUrl" runat="server"></asp:TextBox>

        <label for="txtDescription">Description</label>
        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox>

        <label for="chkIsActive">
            <asp:CheckBox ID="chkIsActive" runat="server" Checked="true" /> Active (visible in catalog)
        </label>

        <asp:Button ID="btnSave" runat="server" Text="Save Product" CssClass="btn-primary" OnClick="btnSave_Click" />
        <asp:Button ID="btnCancel" runat="server" Text="Cancel Edit" CssClass="btn-primary"
            style="background:#888;" OnClick="btnCancel_Click" CausesValidation="false" />
        <asp:Label ID="lblMessage" runat="server" style="display:block;margin-top:10px;color:#2e7d32;"></asp:Label>
    </div>

    <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="false" CssClass="data-table"
        DataKeyNames="ProductId" OnRowCommand="gvProducts_RowCommand" style="margin-top:16px;" GridLines="None">
        <Columns>
            <asp:BoundField DataField="ProductId" HeaderText="ID" />
            <asp:BoundField DataField="ProductName" HeaderText="Name" />
            <asp:BoundField DataField="CategoryName" HeaderText="Category" />
            <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:0.00}" />
            <asp:BoundField DataField="StockQty" HeaderText="Stock" />
            <asp:BoundField DataField="IsActive" HeaderText="Active" />
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:LinkButton runat="server" CommandName="EditProduct" CommandArgument='<%# Eval("ProductId") %>' CausesValidation="false">Edit</asp:LinkButton>
                    &nbsp;|&nbsp;
                    <asp:LinkButton runat="server" CommandName="DeleteProduct" CommandArgument='<%# Eval("ProductId") %>'
                        OnClientClick="return confirm('Delete this product?');" CausesValidation="false">Delete</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

</asp:Content>
