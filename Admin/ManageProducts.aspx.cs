using System;
using System.Data.SqlClient;

public partial class Admin_ManageProducts : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindCategoryDropdown();
            BindGrid();
        }
    }

    private void BindCategoryDropdown()
    {
        ddlCategory.DataSource = DBHelper.ExecuteQuery("SELECT CategoryId, CategoryName FROM Categories ORDER BY CategoryName");
        ddlCategory.DataBind();
    }

    private void BindGrid()
    {
        gvProducts.DataSource = DBHelper.ExecuteQuery(
            @"SELECT p.ProductId, p.ProductName, c.CategoryName, p.Price, p.StockQty, p.IsActive
              FROM Products p JOIN Categories c ON c.CategoryId = p.CategoryId
              ORDER BY p.ProductName");
        gvProducts.DataBind();
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        int productId = Convert.ToInt32(hdnProductId.Value);
        decimal price = Convert.ToDecimal(txtPrice.Text.Trim());
        int stock = Convert.ToInt32(txtStock.Text.Trim());
        int categoryId = Convert.ToInt32(ddlCategory.SelectedValue);

        if (productId == 0)
        {
            DBHelper.ExecuteNonQuery(
                @"INSERT INTO Products (ProductName, CategoryId, Price, Unit, Description, ImageUrl, StockQty, IsActive)
                  VALUES (@Name, @CategoryId, @Price, @Unit, @Desc, @Image, @Stock, @Active)",
                new SqlParameter("@Name", txtProductName.Text.Trim()),
                new SqlParameter("@CategoryId", categoryId),
                new SqlParameter("@Price", price),
                new SqlParameter("@Unit", txtUnit.Text.Trim()),
                new SqlParameter("@Desc", txtDescription.Text.Trim()),
                new SqlParameter("@Image", txtImageUrl.Text.Trim()),
                new SqlParameter("@Stock", stock),
                new SqlParameter("@Active", chkIsActive.Checked));
            lblMessage.Text = "Product added.";
        }
        else
        {
            DBHelper.ExecuteNonQuery(
                @"UPDATE Products SET ProductName = @Name, CategoryId = @CategoryId, Price = @Price,
                         Unit = @Unit, Description = @Desc, ImageUrl = @Image, StockQty = @Stock, IsActive = @Active
                  WHERE ProductId = @Id",
                new SqlParameter("@Name", txtProductName.Text.Trim()),
                new SqlParameter("@CategoryId", categoryId),
                new SqlParameter("@Price", price),
                new SqlParameter("@Unit", txtUnit.Text.Trim()),
                new SqlParameter("@Desc", txtDescription.Text.Trim()),
                new SqlParameter("@Image", txtImageUrl.Text.Trim()),
                new SqlParameter("@Stock", stock),
                new SqlParameter("@Active", chkIsActive.Checked),
                new SqlParameter("@Id", productId));
            lblMessage.Text = "Product updated.";
        }

        ResetForm();
        BindGrid();
    }

    protected void gvProducts_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int productId = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "EditProduct")
        {
            var dt = DBHelper.ExecuteQuery(
                @"SELECT ProductName, CategoryId, Price, Unit, Description, ImageUrl, StockQty, IsActive
                  FROM Products WHERE ProductId = @Id",
                new SqlParameter("@Id", productId));

            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                hdnProductId.Value = productId.ToString();
                txtProductName.Text = row["ProductName"].ToString();
                ddlCategory.SelectedValue = row["CategoryId"].ToString();
                txtPrice.Text = Convert.ToDecimal(row["Price"]).ToString("0.00");
                txtUnit.Text = row["Unit"].ToString();
                txtDescription.Text = row["Description"].ToString();
                txtImageUrl.Text = row["ImageUrl"].ToString();
                txtStock.Text = row["StockQty"].ToString();
                chkIsActive.Checked = Convert.ToBoolean(row["IsActive"]);
            }
        }
        else if (e.CommandName == "DeleteProduct")
        {
            DBHelper.ExecuteNonQuery("DELETE FROM Products WHERE ProductId = @Id",
                new SqlParameter("@Id", productId));
            lblMessage.Text = "Product deleted.";
        }

        BindGrid();
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        ResetForm();
    }

    private void ResetForm()
    {
        hdnProductId.Value = "0";
        txtProductName.Text = string.Empty;
        txtPrice.Text = string.Empty;
        txtUnit.Text = string.Empty;
        txtStock.Text = string.Empty;
        txtImageUrl.Text = string.Empty;
        txtDescription.Text = string.Empty;
        chkIsActive.Checked = true;
    }
}
