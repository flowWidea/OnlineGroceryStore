using System;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_ManageFeedback : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindFeedback();
    }

    private void BindFeedback()
    {
        DataTable dt = DBHelper.ExecuteQuery(
            @"SELECT f.FeedbackId, f.OrderId, f.Rating, f.Comments, f.FeedbackDate,
                     f.AdminReply, f.RepliedDate, u.FullName
              FROM Feedback f JOIN Users u ON u.UserId = f.UserId
              ORDER BY f.FeedbackDate DESC");

        rptFeedback.DataSource = dt;
        rptFeedback.DataBind();

        lblEmpty.Visible = dt.Rows.Count == 0;
    }

    /// <summary>Used by the markup to show "| Order #123" only when the feedback is tied to an order.</summary>
    protected string FormatOrderRef(object orderId)
    {
        if (orderId == null || orderId == DBNull.Value) return "";
        return "&nbsp;|&nbsp; Order #" + orderId;
    }

    protected void rptFeedback_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
    {
        if (e.CommandName != "SaveReply") return;

        int feedbackId = Convert.ToInt32(e.CommandArgument);

        System.Web.UI.WebControls.TextBox txtReply =
            (System.Web.UI.WebControls.TextBox)e.Item.FindControl("txtReply");

        string replyText = txtReply.Text.Trim();

        if (string.IsNullOrEmpty(replyText))
        {
            lblMessage.Text = "Reply can't be empty.";
            lblMessage.Style["color"] = "#c62828";
            BindFeedback();
            return;
        }

        DBHelper.ExecuteNonQuery(
            "UPDATE Feedback SET AdminReply = @Reply, RepliedDate = GETDATE() WHERE FeedbackId = @Id",
            new SqlParameter("@Reply", replyText), new SqlParameter("@Id", feedbackId));

        lblMessage.Text = "Reply saved.";
        lblMessage.Style["color"] = "#2e7d32";
        BindFeedback();
    }
}