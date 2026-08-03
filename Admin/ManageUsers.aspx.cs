using System;
using System.Data.SqlClient;

public partial class Admin_ManageUsers : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindGrid();
    }

    private void BindGrid()
    {
        gvUsers.DataSource = DBHelper.ExecuteQuery(
            "SELECT UserId, Username, FullName, Email, Role, IsActive FROM Users WHERE Role = 'Member' ORDER BY FullName");
        gvUsers.DataBind();
    }

    protected void gvUsers_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int userId = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "ToggleActive")
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE Users SET IsActive = ~IsActive WHERE UserId = @Id",
                new SqlParameter("@Id", userId));
            lblMessage.Text = "User status updated.";
        }
        else if (e.CommandName == "DeleteUser")
        {
            DBHelper.ExecuteNonQuery("DELETE FROM Users WHERE UserId = @Id",
                new SqlParameter("@Id", userId));
            lblMessage.Text = "User deleted.";
        }

        BindGrid();
    }
}
