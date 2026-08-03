<%@ Page Title="Manage Categories" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ManageCategories.aspx.cs" Inherits="Admin_ManageCategories" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Manage Categories</h2>

    <div class="form-box" style="max-width:100%;">
        <asp:HiddenField ID="hdnCategoryId" runat="server" Value="0" />

        <label for="txtCategoryName">Category Name</label>
        <asp:TextBox ID="txtCategoryName" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtCategoryName"
            CssClass="error-text" ErrorMessage="Category name is required." Display="Dynamic" />

        <label for="txtDescription">Description</label>
        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox>

        <asp:Button ID="btnSave" runat="server" Text="Save Category" CssClass="btn-primary" OnClick="btnSave_Click" />
        <asp:Button ID="btnCancel" runat="server" Text="Cancel Edit" CssClass="btn-primary"
            style="background:#888;" OnClick="btnCancel_Click" CausesValidation="false" />
        <asp:Label ID="lblMessage" runat="server" style="display:block;margin-top:10px;color:#2e7d32;"></asp:Label>
    </div>

    <asp:GridView ID="gvCategories" runat="server" AutoGenerateColumns="false" CssClass="data-table"
        DataKeyNames="CategoryId" OnRowCommand="gvCategories_RowCommand" style="margin-top:16px;" GridLines="None">
        <Columns>
            <asp:BoundField DataField="CategoryId" HeaderText="ID" />
            <asp:BoundField DataField="CategoryName" HeaderText="Name" />
            <asp:BoundField DataField="Description" HeaderText="Description" />
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:LinkButton runat="server" CommandName="EditCategory" CommandArgument='<%# Eval("CategoryId") %>' CausesValidation="false">Edit</asp:LinkButton>
                    &nbsp;|&nbsp;
                    <asp:LinkButton runat="server" CommandName="DeleteCategory" CommandArgument='<%# Eval("CategoryId") %>'
                        OnClientClick="return confirm('Delete this category? Products in it will not be removed automatically.');" CausesValidation="false">Delete</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

</asp:Content>
