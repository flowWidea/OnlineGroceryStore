<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">
        <h2>Login</h2>

        <asp:Label ID="lblRegisteredNotice" runat="server" Visible="false"
            style="display:block;color:#2e7d32;margin-bottom:8px;"
            Text="Registration successful! Please login." />

        <label for="txtUsername">Username</label>
        <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername"
            CssClass="error-text" ErrorMessage="Username is required." Display="Dynamic" />

        <label for="txtPassword">Password</label>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
            CssClass="error-text" ErrorMessage="Password is required." Display="Dynamic" />

        <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-primary" OnClick="btnLogin_Click" />
        <asp:Label ID="lblMessage" runat="server" CssClass="error-text" style="display:block;margin-top:10px;"></asp:Label>

        <p style="margin-top:14px;font-size:0.9em;">New here?
            <a href="Register.aspx">Create an account</a>
        </p>
    </div>

</asp:Content>
