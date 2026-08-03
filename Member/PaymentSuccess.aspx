<%@ Page Title="Payment Result" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="PaymentSuccess.aspx.cs" Inherits="Member_PaymentSuccess" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">
        <h2><asp:Label ID="lblHeading" runat="server" Text="Payment Result" /></h2>
        <asp:Label ID="lblMessage" runat="server" style="display:block;margin-bottom:14px;"></asp:Label>
        <asp:HyperLink ID="lnkOrders" runat="server" NavigateUrl="~/Member/OrderHistory.aspx" CssClass="btn-primary"
            style="display:inline-block;text-align:center;text-decoration:none;">View My Orders</asp:HyperLink>
    </div>

</asp:Content>
