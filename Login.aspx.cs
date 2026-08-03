using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.Security;

public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack && Request.QueryString["registered"] == "1")
        {
            lblRegisteredNotice.Visible = true;
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string username = txtUsername.Text.Trim();

        DataTable dt = DBHelper.ExecuteQuery(
            "SELECT UserId, PasswordHash, Role, IsActive FROM Users WHERE Username = @Username",
            new SqlParameter("@Username", username));

        if (dt.Rows.Count == 0)
        {
            lblMessage.Text = "Invalid username or password.";
            return;
        }

        DataRow row = dt.Rows[0];
        string storedHash = row["PasswordHash"].ToString();
        bool isActive = Convert.ToBoolean(row["IsActive"]);

        if (!isActive)
        {
            lblMessage.Text = "This account has been deactivated. Contact the administrator.";
            return;
        }

        if (!PasswordHelper.Verify(txtPassword.Text, storedHash))
        {
            lblMessage.Text = "Invalid username or password.";
            return;
        }

        string role = row["Role"].ToString();

        // Build a forms-auth ticket that carries the Role in UserData, so
        // Global.asax can reconstruct roles on later requests.
        FormsAuthenticationTicket ticket = new FormsAuthenticationTicket(
            1, username, DateTime.Now, DateTime.Now.AddMinutes(60), false, role);

        string encryptedTicket = FormsAuthentication.Encrypt(ticket);
        HttpCookie authCookie = new HttpCookie(FormsAuthentication.FormsCookieName, encryptedTicket);
        Response.Cookies.Add(authCookie);

        Session["UserId"] = row["UserId"];
        Session["Role"] = role;

        Response.Redirect(role == "Admin" ? "~/Admin/Default.aspx" : "~/Default.aspx");
    }
}
