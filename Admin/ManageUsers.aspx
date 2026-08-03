<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ManageUsers.aspx.cs" Inherits="Admin_ManageUsers" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Manage Users</h2>
    <p style="font-size:0.9em;color:#666;">New members register themselves via the Register page. From here you can update details, deactivate, or delete accounts.</p>

    <asp:Label ID="lblMessage" runat="server" style="display:block;margin-bottom:10px;color:#2e7d32;"></asp:Label>

    <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false" CssClass="data-table"
        DataKeyNames="UserId" OnRowCommand="gvUsers_RowCommand" GridLines="None">
        <Columns>
            <asp:BoundField DataField="UserId" HeaderText="ID" />
            <asp:BoundField DataField="Username" HeaderText="Username" />
            <asp:BoundField DataField="FullName" HeaderText="Full Name" />
            <asp:BoundField DataField="Email" HeaderText="Email" />
            <asp:BoundField DataField="Role" HeaderText="Role" />
            <asp:BoundField DataField="IsActive" HeaderText="Active" />
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:LinkButton runat="server" CommandName="ToggleActive" CommandArgument='<%# Eval("UserId") %>'>
                        <%# (bool)Eval("IsActive") ? "Deactivate" : "Activate" %>
                    </asp:LinkButton>
                    &nbsp;|&nbsp;
                    <asp:LinkButton runat="server" CommandName="DeleteUser" CommandArgument='<%# Eval("UserId") %>'
                        OnClientClick="return confirm('Delete this user permanently?');">Delete</asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

</asp:Content>
