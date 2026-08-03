using System;
using System.Data;
using System.Data.SqlClient;

public partial class Member_Profile : System.Web.UI.Page
{
    private int UserId { get { return Convert.ToInt32(Session["UserId"]); } }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadProfile();
    }

    private void LoadProfile()
    {
        DataTable dt = DBHelper.ExecuteQuery(
            "SELECT Username, Email, FullName, Phone, Address FROM Users WHERE UserId = @UserId",
            new SqlParameter("@UserId", UserId));

        if (dt.Rows.Count == 0) return;
        DataRow row = dt.Rows[0];

        txtUsername.Text = row["Username"].ToString();
        txtEmail.Text = row["Email"].ToString();
        txtFullName.Text = row["FullName"].ToString();
        txtPhone.Text = row["Phone"].ToString();
        txtAddress.Text = row["Address"].ToString();
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        DBHelper.ExecuteNonQuery(
            @"UPDATE Users SET Email = @Email, FullName = @FullName, Phone = @Phone, Address = @Address
              WHERE UserId = @UserId",
            new SqlParameter("@Email", txtEmail.Text.Trim()),
            new SqlParameter("@FullName", txtFullName.Text.Trim()),
            new SqlParameter("@Phone", txtPhone.Text.Trim()),
            new SqlParameter("@Address", txtAddress.Text.Trim()),
            new SqlParameter("@UserId", UserId));

        if (!string.IsNullOrEmpty(txtNewPassword.Text))
        {
            string hash = PasswordHelper.HashPassword(txtNewPassword.Text);
            DBHelper.ExecuteNonQuery(
                "UPDATE Users SET PasswordHash = @Hash WHERE UserId = @UserId",
                new SqlParameter("@Hash", hash), new SqlParameter("@UserId", UserId));
        }

        lblMessage.Text = "Profile updated successfully.";
    }
}
