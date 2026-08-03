<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">
        <h2>Create an Account</h2>

        <label for="txtUsername">Username</label>
        <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername"
            CssClass="error-text" ErrorMessage="Username is required." Display="Dynamic" />

        <label for="txtEmail">Email</label>
        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
            CssClass="error-text" ErrorMessage="Email is required." Display="Dynamic" />
        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
            CssClass="error-text" ErrorMessage="Enter a valid email address." Display="Dynamic"
            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" />

        <label for="txtFullName">Full Name</label>
        <asp:TextBox ID="txtFullName" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName"
            CssClass="error-text" ErrorMessage="Full name is required." Display="Dynamic" />

        <label for="txtPhone">Phone</label>
        <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>

        <label for="txtAddress">Delivery Address</label>
        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress"
            CssClass="error-text" ErrorMessage="Address is required." Display="Dynamic" />

        <label for="txtPassword">Password</label>
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
            CssClass="error-text" ErrorMessage="Password is required." Display="Dynamic" />

        <label for="txtConfirmPassword">Confirm Password</label>
        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password"></asp:TextBox>
        <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword"
            ControlToCompare="txtPassword" CssClass="error-text" ErrorMessage="Passwords do not match."
            Display="Dynamic" />

        <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-primary" OnClick="btnRegister_Click" />
        <asp:Label ID="lblMessage" runat="server" CssClass="error-text" style="display:block;margin-top:10px;"></asp:Label>

        <p style="margin-top:14px;font-size:0.9em;">Already have an account?
            <a href="Login.aspx">Login here</a>
        </p>
    </div>

</asp:Content>
