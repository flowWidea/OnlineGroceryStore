<%@ Page Title="Payment" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Payment.aspx.cs" Inherits="Member_Payment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">
        <h2>Complete Your Payment</h2>

        <asp:Panel ID="pnlSummary" runat="server">
            <p>Order <strong>#<asp:Label ID="lblOrderId" runat="server" /></strong></p>
            <p>Amount to pay: <strong><asp:Label ID="lblAmount" runat="server" /></strong></p>
            <p style="font-size:0.85em;color:#666;">
                This uses eSewa's official test/sandbox environment - no real money moves.
                Use a test eSewa ID (e.g. 9711111111), password <code>Nepal@123</code>, MPIN <code>1122</code>, and OTP/token <code>123456</code> on the eSewa page.
            </p>
            <asp:Button ID="btnPayEsewa" runat="server" Text="Pay with eSewa" CssClass="btn-primary" OnClick="btnPayEsewa_Click" />
        </asp:Panel>

        <asp:Label ID="lblMessage" runat="server" CssClass="error-text" style="display:block;margin-top:10px;"></asp:Label>
    </div>

</asp:Content>
