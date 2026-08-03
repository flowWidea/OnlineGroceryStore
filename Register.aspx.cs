using System;
using System.Data;
using System.Data.SqlClient;

public partial class Register : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string username = txtUsername.Text.Trim();

        // Check username isn't already taken
        object existing = DBHelper.ExecuteScalar(
            "SELECT COUNT(*) FROM Users WHERE Username = @Username",
            new SqlParameter("@Username", username));

        if (Convert.ToInt32(existing) > 0)
        {
            lblMessage.Text = "That username is already taken. Please choose another.";
            return;
        }

        string hash = PasswordHelper.HashPassword(txtPassword.Text);

        DBHelper.ExecuteNonQuery(
            @"INSERT INTO Users (Username, PasswordHash, Email, FullName, Phone, Address, Role)
              VALUES (@Username, @PasswordHash, @Email, @FullName, @Phone, @Address, 'Member')",
            new SqlParameter("@Username", username),
            new SqlParameter("@PasswordHash", hash),
            new SqlParameter("@Email", txtEmail.Text.Trim()),
            new SqlParameter("@FullName", txtFullName.Text.Trim()),
            new SqlParameter("@Phone", (object)txtPhone.Text.Trim() ?? DBNull.Value),
            new SqlParameter("@Address", txtAddress.Text.Trim()));

        Response.Redirect("~/Login.aspx?registered=1");
    }
}
