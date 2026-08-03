using System;
using System.Data.SqlClient;

public partial class Admin_ManageCategories : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) BindGrid();
    }

    private void BindGrid()
    {
        gvCategories.DataSource = DBHelper.ExecuteQuery(
            "SELECT CategoryId, CategoryName, Description FROM Categories ORDER BY CategoryName");
        gvCategories.DataBind();
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        int categoryId = Convert.ToInt32(hdnCategoryId.Value);

        if (categoryId == 0)
        {
            DBHelper.ExecuteNonQuery(
                "INSERT INTO Categories (CategoryName, Description) VALUES (@Name, @Desc)",
                new SqlParameter("@Name", txtCategoryName.Text.Trim()),
                new SqlParameter("@Desc", txtDescription.Text.Trim()));
            lblMessage.Text = "Category added.";
        }
        else
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE Categories SET CategoryName = @Name, Description = @Desc WHERE CategoryId = @Id",
                new SqlParameter("@Name", txtCategoryName.Text.Trim()),
                new SqlParameter("@Desc", txtDescription.Text.Trim()),
                new SqlParameter("@Id", categoryId));
            lblMessage.Text = "Category updated.";
        }

        ResetForm();
        BindGrid();
    }

    protected void gvCategories_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int categoryId = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "EditCategory")
        {
            var dt = DBHelper.ExecuteQuery(
                "SELECT CategoryName, Description FROM Categories WHERE CategoryId = @Id",
                new SqlParameter("@Id", categoryId));

            if (dt.Rows.Count > 0)
            {
                hdnCategoryId.Value = categoryId.ToString();
                txtCategoryName.Text = dt.Rows[0]["CategoryName"].ToString();
                txtDescription.Text = dt.Rows[0]["Description"].ToString();
            }
        }
        else if (e.CommandName == "DeleteCategory")
        {
            DBHelper.ExecuteNonQuery("DELETE FROM Categories WHERE CategoryId = @Id",
                new SqlParameter("@Id", categoryId));
            lblMessage.Text = "Category deleted.";
        }

        BindGrid();
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        ResetForm();
    }

    private void ResetForm()
    {
        hdnCategoryId.Value = "0";
        txtCategoryName.Text = string.Empty;
        txtDescription.Text = string.Empty;
    }
}
