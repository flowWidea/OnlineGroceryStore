using System;
using System.Data.SqlClient;

public partial class Feedback : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Feedback requires a logged-in user; bounce anonymous visitors to login.
        if (Session["UserId"] == null)
        {
            Response.Redirect("~/Login.aspx?returnUrl=Feedback.aspx");
            return;
        }

        // Feedback is a member/customer action - admins review and reply to
        // it from Manage Feedback instead of submitting it themselves.
        if (Session["Role"] != null && Session["Role"].ToString() == "Admin")
        {
            Response.Redirect("~/Admin/ManageFeedback.aspx");
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        int userId = Convert.ToInt32(Session["UserId"]);
        int rating = Convert.ToInt32(ddlRating.SelectedValue);

        object orderIdParam = DBNull.Value;
        int orderId;
        if (int.TryParse(Request.QueryString["orderId"], out orderId)) orderIdParam = orderId;

        DBHelper.ExecuteNonQuery(
            @"INSERT INTO Feedback (UserId, OrderId, Rating, Comments)
              VALUES (@UserId, @OrderId, @Rating, @Comments)",
            new SqlParameter("@UserId", userId),
            new SqlParameter("@OrderId", orderIdParam),
            new SqlParameter("@Rating", rating),
            new SqlParameter("@Comments", txtComments.Text.Trim()));

        lblMessage.Text = "Thank you for your feedback!";
        txtComments.Text = string.Empty;
    }
}
