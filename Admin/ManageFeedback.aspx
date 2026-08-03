<%@ Page Title="Manage Feedback" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ManageFeedback.aspx.cs" Inherits="Admin_ManageFeedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Customer Feedback</h2>

    <asp:Label ID="lblMessage" runat="server" style="display:block;margin-bottom:10px;color:#2e7d32;"></asp:Label>

    <asp:Repeater ID="rptFeedback" runat="server" OnItemCommand="rptFeedback_ItemCommand">
        <ItemTemplate>
            <div class="product-card" style="text-align:left;margin-bottom:14px;">
                <strong><%# Eval("FullName") %></strong>
                &nbsp;|&nbsp; <%# Eval("FeedbackDate", "{0:dd MMM yyyy, HH:mm}") %>
                <%# FormatOrderRef(Eval("OrderId")) %>
                <br />
                Rating:
                <span style="color:#f9a825;font-weight:bold;"><%# new string('*', Convert.ToInt32(Eval("Rating"))) %></span>
                (<%# Eval("Rating") %>/5)
                <p style="margin:8px 0;"><%# Eval("Comments") %></p>

                <asp:Panel ID="pnlExistingReply" runat="server" Visible='<%# !string.IsNullOrEmpty(Eval("AdminReply").ToString()) %>'
                    style="background:#e8f5e9;padding:10px;border-radius:6px;margin-bottom:8px;">
                    <strong style="font-size:0.85em;color:#2e7d32;">Your reply</strong>
                    <span style="font-size:0.8em;color:#666;"> - <%# Eval("RepliedDate", "{0:dd MMM yyyy, HH:mm}") %></span>
                    <p style="margin:4px 0 0;font-size:0.9em;"><%# Eval("AdminReply") %></p>
                </asp:Panel>

                <asp:TextBox ID="txtReply" runat="server" TextMode="MultiLine" Rows="2"
                    Text='<%# Eval("AdminReply") %>' placeholder="Write a reply..."></asp:TextBox>
                <asp:LinkButton ID="btnReply" runat="server" CssClass="btn-primary"
                    style="display:inline-block;margin-top:6px;text-decoration:none;"
                    CommandName="SaveReply" CommandArgument='<%# Eval("FeedbackId") %>'>Save Reply</asp:LinkButton>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <asp:Label ID="lblEmpty" runat="server" Visible="false" Text="No feedback has been submitted yet." />

</asp:Content>