<%@ Page Title="Payment Failed" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="PaymentFailure.aspx.cs" Inherits="Member_PaymentFailure" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">
        <h2 style="color:#c62828;">Payment Cancelled or Failed</h2>
        <p>Your payment wasn't completed, so your order hasn't been charged. You can try again from your order history.</p>
        <asp:HyperLink ID="lnkRetry" runat="server" CssClass="btn-primary"
            style="display:inline-block;text-align:center;text-decoration:none;">Try Payment Again</asp:HyperLink>
        <asp:HyperLink ID="lnkOrders" runat="server" NavigateUrl="~/Member/OrderHistory.aspx" CssClass="btn-primary"
            style="display:inline-block;text-align:center;text-decoration:none;background:#888;margin-top:8px;">View My Orders</asp:HyperLink>
    </div>

</asp:Content>
