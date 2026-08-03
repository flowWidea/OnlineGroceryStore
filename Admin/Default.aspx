<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Admin_Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Admin Dashboard</h2>

    <div class="product-grid">
        <div class="product-card">
            <h4>Members</h4>
            <div class="price"><asp:Label ID="lblUserCount" runat="server" /></div>
        </div>
        <div class="product-card">
            <h4>Products</h4>
            <div class="price"><asp:Label ID="lblProductCount" runat="server" /></div>
        </div>
        <div class="product-card">
            <h4>Pending Orders</h4>
            <div class="price"><asp:Label ID="lblPendingCount" runat="server" /></div>
        </div>
        <div class="product-card">
            <h4>Total Orders</h4>
            <div class="price"><asp:Label ID="lblOrderCount" runat="server" /></div>
        </div>
    </div>

    <div class="form-box" style="max-width:100%;margin-top:20px;">
        <h3>Manage</h3>
        <p><a href="ManageProducts.aspx">Manage Products</a></p>
        <p><a href="ManageCategories.aspx">Manage Categories</a></p>
        <p><a href="ManageUsers.aspx">Manage Users</a></p>
        <p><a href="ManageOrders.aspx">Manage Orders</a></p>
    </div>

</asp:Content>