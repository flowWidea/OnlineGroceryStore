<%@ Page Title="Feedback" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Feedback.aspx.cs" Inherits="Feedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-box">
        <h2>Give Feedback</h2>
        <p style="font-size:0.9em;color:#555;">Let us know what you think about your order or the service overall.</p>

        <label for="ddlRating">Rating</label>
        <asp:DropDownList ID="ddlRating" runat="server">
            <asp:ListItem Text="5 - Excellent" Value="5" />
            <asp:ListItem Text="4 - Good" Value="4" />
            <asp:ListItem Text="3 - Average" Value="3" />
            <asp:ListItem Text="2 - Poor" Value="2" />
            <asp:ListItem Text="1 - Very Poor" Value="1" />
        </asp:DropDownList>

        <label for="txtComments">Comments</label>
        <asp:TextBox ID="txtComments" runat="server" TextMode="MultiLine" Rows="4"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvComments" runat="server" ControlToValidate="txtComments"
            CssClass="error-text" ErrorMessage="Please enter a comment." Display="Dynamic" />

        <asp:Button ID="btnSubmit" runat="server" Text="Submit Feedback" CssClass="btn-primary" OnClick="btnSubmit_Click" />
        <asp:Label ID="lblMessage" runat="server" style="display:block;margin-top:10px;color:#2e7d32;"></asp:Label>
    </div>

</asp:Content>
