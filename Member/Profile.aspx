<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Profile.aspx.cs" Inherits="Member_Profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">
        <h2>My Profile</h2>

        <label for="txtUsername">Username</label>
        <asp:TextBox ID="txtUsername" runat="server" Enabled="false"></asp:TextBox>

        <label for="txtEmail">Email</label>
        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
            CssClass="error-text" ErrorMessage="Email is required." Display="Dynamic" />

        <label for="txtFullName">Full Name</label>
        <asp:TextBox ID="txtFullName" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName"
            CssClass="error-text" ErrorMessage="Full name is required." Display="Dynamic" />

        <label for="txtPhone">Phone</label>
        <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>

        <label for="txtAddress">Delivery Address</label>
        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox>

        <h4 style="margin-top:18px;">Change Password (optional)</h4>
        <label for="txtNewPassword">New Password</label>
        <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password"></asp:TextBox>
        <label for="txtConfirmNewPassword">Confirm New Password</label>
        <asp:TextBox ID="txtConfirmNewPassword" runat="server" TextMode="Password"></asp:TextBox>
        <asp:CompareValidator ID="cvNewPassword" runat="server" ControlToValidate="txtConfirmNewPassword"
            ControlToCompare="txtNewPassword" CssClass="error-text" ErrorMessage="Passwords do not match."
            Display="Dynamic" Operator="Equal" />

        <asp:Button ID="btnSave" runat="server" Text="Save Changes" CssClass="btn-primary" OnClick="btnSave_Click" />
        <asp:Label ID="lblMessage" runat="server" style="display:block;margin-top:10px;color:#2e7d32;"></asp:Label>
    </div>

</asp:Content>
