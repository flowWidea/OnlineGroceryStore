using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindCategories();
            BindProducts(0, null);
            BindPopularCategories();
            BindBestSellerTabs();
            BindBestSellers(0);
            BindFreshArrivals();
            BindDeals();
            BindCategoryShowcase(rptMeat, "Meat & Poultry");
            BindCategoryShowcase(rptVegan, "Vegan & Plant-Based");
            BindCategoryShowcase(rptCanned, "Canned & Preserved");
            BindCategoryShowcase(rptCleaning, "Household Cleaning");
        }
    }

    // =====================================================================
    // Existing catalog (search box + category dropdown + full product grid)
    // - UNCHANGED from before this redesign, so none of the existing
    //   search/filter/add-to-cart behavior in this section is at risk.
    // =====================================================================

    private void BindCategories()
    {
        DataTable dt = DBHelper.ExecuteQuery("SELECT CategoryId, CategoryName FROM Categories ORDER BY CategoryName");

        ddlCategory.Items.Clear();
        ddlCategory.Items.Add(new ListItem("All Categories", "0"));
        foreach (DataRow row in dt.Rows)
        {
            ddlCategory.Items.Add(new ListItem(row["CategoryName"].ToString(), row["CategoryId"].ToString()));
        }
    }

    /// <summary>Loads the catalog, optionally narrowed by category and/or a name/description search term.</summary>
    private void BindProducts(int categoryId, string searchTerm)
    {
        string sql = @"SELECT ProductId, ProductName, Price, Unit, Description, ImageUrl, StockQty
                       FROM Products WHERE IsActive = 1";

        List<SqlParameter> parameters = new List<SqlParameter>();

        if (categoryId > 0)
        {
            sql += " AND CategoryId = @CategoryId";
            parameters.Add(new SqlParameter("@CategoryId", categoryId));
        }

        if (!string.IsNullOrWhiteSpace(searchTerm))
        {
            sql += " AND (ProductName LIKE @Search OR Description LIKE @Search)";
            parameters.Add(new SqlParameter("@Search", "%" + searchTerm.Trim() + "%"));
        }

        sql += " ORDER BY ProductName";

        DataTable dt = DBHelper.ExecuteQuery(sql, parameters.ToArray());

        rptProducts.DataSource = dt;
        rptProducts.DataBind();

        lblEmpty.Visible = dt.Rows.Count == 0;
        lblResultCount.Text = dt.Rows.Count == 0 ? "" : dt.Rows.Count + " product(s) found.";
    }

    private int SelectedCategoryId
    {
        get { return Convert.ToInt32(ddlCategory.SelectedValue); }
    }

    protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindProducts(SelectedCategoryId, txtSearch.Text);
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        BindProducts(SelectedCategoryId, txtSearch.Text);
    }

    protected void lnkClearSearch_Click(object sender, EventArgs e)
    {
        txtSearch.Text = string.Empty;
        ddlCategory.SelectedValue = "0";
        BindProducts(0, null);
    }

    // =====================================================================
    // Shared stock-aware card behavior - reused across the main catalog,
    // Best Sellers, and Fresh Arrivals grids (all three product cards use
    // the same lblStock / btnAddToCart control IDs, so one pair of handlers
    // covers all of them - no duplicated logic).
    // =====================================================================

    protected void rptProducts_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem) return;

        DataRowView row = (DataRowView)e.Item.DataItem;
        int stock = Convert.ToInt32(row["StockQty"]);

        Label lblStock = (Label)e.Item.FindControl("lblStock");
        LinkButton btnAddToCart = (LinkButton)e.Item.FindControl("btnAddToCart");
        if (lblStock == null || btnAddToCart == null) return;

        if (stock <= 0)
        {
            lblStock.Text = "Out of stock";
            lblStock.Style["color"] = "#c62828";
            btnAddToCart.Enabled = false;
            btnAddToCart.Text = "Out of Stock";
            btnAddToCart.Style["background"] = "#bbb";
            btnAddToCart.Style["cursor"] = "not-allowed";
        }
        else if (stock <= 5)
        {
            lblStock.Text = "Only " + stock + " left";
            lblStock.Style["color"] = "#f9a825";
        }
        else
        {
            lblStock.Text = "In stock";
            lblStock.Style["color"] = "#2e7d32";
        }
    }

    protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName != "AddToCart") return;

        if (Session["UserId"] == null)
        {
            Response.Redirect("~/Login.aspx");
            return;
        }

        int productId = Convert.ToInt32(e.CommandArgument);
        int userId = Convert.ToInt32(Session["UserId"]);

        // Check current stock and how much is already in the cart, so we
        // never let a member add more than what's actually available.
        DataTable stockDt = DBHelper.ExecuteQuery(
            "SELECT StockQty FROM Products WHERE ProductId = @ProductId",
            new SqlParameter("@ProductId", productId));

        if (stockDt.Rows.Count == 0)
        {
            lblMessage.Text = "That product is no longer available.";
            RefreshAllProductSections();
            return;
        }

        int stock = Convert.ToInt32(stockDt.Rows[0]["StockQty"]);

        object existingQtyObj = DBHelper.ExecuteScalar(
            "SELECT Quantity FROM CartItems WHERE UserId = @UserId AND ProductId = @ProductId",
            new SqlParameter("@UserId", userId), new SqlParameter("@ProductId", productId));

        int currentCartQty = existingQtyObj != null ? Convert.ToInt32(existingQtyObj) : 0;

        if (currentCartQty + 1 > stock)
        {
            lblMessage.Text = "Sorry, only " + stock + " in stock - you already have " + currentCartQty + " in your cart.";
            lblMessage.Style["color"] = "#c62828";
            RefreshAllProductSections();
            return;
        }

        if (existingQtyObj != null)
        {
            DBHelper.ExecuteNonQuery(
                "UPDATE CartItems SET Quantity = Quantity + 1 WHERE UserId = @UserId AND ProductId = @ProductId",
                new SqlParameter("@UserId", userId), new SqlParameter("@ProductId", productId));
        }
        else
        {
            DBHelper.ExecuteNonQuery(
                "INSERT INTO CartItems (UserId, ProductId, Quantity) VALUES (@UserId, @ProductId, 1)",
                new SqlParameter("@UserId", userId), new SqlParameter("@ProductId", productId));
        }

        lblMessage.Text = "Added to cart!";
        lblMessage.Style["color"] = "#2e7d32";
        RefreshAllProductSections();
    }

    /// <summary>
    /// Re-binds every product grid on the page (not just the one the click
    /// came from), so stock labels like "Only 2 left" stay accurate
    /// everywhere after any single Add to Cart click, regardless of which
    /// section (catalog, best sellers, fresh arrivals) it happened in.
    /// </summary>
    private void RefreshAllProductSections()
    {
        BindProducts(SelectedCategoryId, txtSearch.Text);
        BindBestSellers(SelectedBestSellerCategoryId);
        BindFreshArrivals();
        BindDeals();
        BindCategoryShowcase(rptMeat, "Meat & Poultry");
        BindCategoryShowcase(rptVegan, "Vegan & Plant-Based");
        BindCategoryShowcase(rptCanned, "Canned & Preserved");
        BindCategoryShowcase(rptCleaning, "Household Cleaning");
    }

    // =====================================================================
    // Popular Categories tiles (hero section) - clicking one filters the
    // existing catalog below and scrolls to it.
    // =====================================================================

    private static string GetCategoryImageKeyword(string categoryName)
    {
        switch (categoryName)
        {
            case "Fruits & Vegetables": return "fruits,vegetables";
            case "Dairy & Eggs": return "dairy,eggs";
            case "Bakery": return "bakery,bread";
            case "Beverages": return "beverages,drinks";
            case "Snacks": return "snacks,chips";
            case "Meat & Poultry": return "meat,poultry";
            case "Vegan & Plant-Based": return "vegan,plantbased";
            case "Canned & Preserved": return "canned,preserved";
            case "Household Cleaning": return "cleaning,detergent";
            default: return Uri.EscapeDataString(categoryName);
        }
    }

    private void BindPopularCategories()
    {
        DataTable dt = DBHelper.ExecuteQuery("SELECT CategoryId, CategoryName FROM Categories ORDER BY CategoryName");
        dt.Columns.Add("ImageUrl", typeof(string));

        foreach (DataRow row in dt.Rows)
        {
            row["ImageUrl"] = "https://loremflickr.com/300/220/" + GetCategoryImageKeyword(row["CategoryName"].ToString());
        }

        rptCategories.DataSource = dt;
        rptCategories.DataBind();
    }

    protected void rptCategories_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName != "FilterCategory") return;

        int categoryId = Convert.ToInt32(e.CommandArgument);
        ddlCategory.SelectedValue = categoryId.ToString();
        txtSearch.Text = string.Empty;
        BindProducts(categoryId, null);

        ClientScript.RegisterStartupScript(this.GetType(), "scrollToCatalog",
            "var el=document.getElementById('catalogSection'); if(el){ el.scrollIntoView({behavior:'smooth'}); }", true);
    }

    // =====================================================================
    // Weekly Best Sellers - tabs filter by category; ranking comes from
    // REAL sales data (SUM of OrderItems.Quantity), not simulated.
    // =====================================================================

    private int SelectedBestSellerCategoryId
    {
        get { return ViewState["BSCat"] != null ? Convert.ToInt32(ViewState["BSCat"]) : 0; }
        set { ViewState["BSCat"] = value; }
    }

    private void BindBestSellerTabs()
    {
        DataTable dt = DBHelper.ExecuteQuery("SELECT CategoryId, CategoryName FROM Categories ORDER BY CategoryName");

        DataRow allRow = dt.NewRow();
        allRow["CategoryId"] = 0;
        allRow["CategoryName"] = "All";
        dt.Rows.InsertAt(allRow, 0);

        rptBestSellerTabs.DataSource = dt;
        rptBestSellerTabs.DataBind();
    }

    protected void rptBestSellerTabs_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType != ListItemType.Item && e.Item.ItemType != ListItemType.AlternatingItem) return;

        DataRowView row = (DataRowView)e.Item.DataItem;
        int categoryId = Convert.ToInt32(row["CategoryId"]);

        LinkButton btnTab = (LinkButton)e.Item.FindControl("btnTab");
        if (categoryId == SelectedBestSellerCategoryId)
        {
            btnTab.CssClass = "tab-btn tab-active";
        }
    }

    protected void rptBestSellerTabs_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName != "SelectTab") return;

        SelectedBestSellerCategoryId = Convert.ToInt32(e.CommandArgument);
        BindBestSellerTabs();
        BindBestSellers(SelectedBestSellerCategoryId);
    }

    private void BindBestSellers(int categoryId)
    {
        string sql = @"SELECT TOP 8 p.ProductId, p.ProductName, p.Price, p.Unit, p.Description, p.ImageUrl, p.StockQty
                       FROM Products p
                       LEFT JOIN (SELECT ProductId, SUM(Quantity) AS SoldQty FROM OrderItems GROUP BY ProductId) s
                              ON s.ProductId = p.ProductId
                       WHERE p.IsActive = 1";

        List<SqlParameter> parameters = new List<SqlParameter>();
        if (categoryId > 0)
        {
            sql += " AND p.CategoryId = @CategoryId";
            parameters.Add(new SqlParameter("@CategoryId", categoryId));
        }

        sql += " ORDER BY ISNULL(s.SoldQty, 0) DESC, p.ProductName ASC";

        DataTable dt = DBHelper.ExecuteQuery(sql, parameters.ToArray());

        rptBestSellers.DataSource = dt;
        rptBestSellers.DataBind();
        lblBestSellersEmpty.Visible = dt.Rows.Count == 0;
    }

    // =====================================================================
    // Fresh Arrivals - most recently added active products.
    // =====================================================================

    private void BindFreshArrivals()
    {
        DataTable dt = DBHelper.ExecuteQuery(
            @"SELECT TOP 6 ProductId, ProductName, Price, Unit, Description, ImageUrl, StockQty
              FROM Products WHERE IsActive = 1 ORDER BY CreatedDate DESC, ProductId DESC");

        rptFreshArrivals.DataSource = dt;
        rptFreshArrivals.DataBind();
    }

    // =====================================================================
    // % Off Deals - any product with an OriginalPrice higher than its
    // current Price shows up here, biggest discount first.
    // =====================================================================

    private void BindDeals()
    {
        DataTable dt = DBHelper.ExecuteQuery(
            @"SELECT TOP 8 ProductId, ProductName, Price, OriginalPrice, Unit, Description, ImageUrl, StockQty
              FROM Products
              WHERE IsActive = 1 AND OriginalPrice IS NOT NULL AND OriginalPrice > Price
              ORDER BY (OriginalPrice - Price) / OriginalPrice DESC");

        rptDeals.DataSource = dt;
        rptDeals.DataBind();
        lblDealsEmpty.Visible = dt.Rows.Count == 0;
    }

    /// <summary>Used by the Deals card markup to render "20% OFF" style badges.</summary>
    protected string GetDiscountPercent(object priceObj, object originalPriceObj)
    {
        decimal price = Convert.ToDecimal(priceObj);
        decimal original = Convert.ToDecimal(originalPriceObj);
        if (original <= price) return "";

        int percentOff = (int)Math.Round((original - price) / original * 100);
        return percentOff + "% OFF";
    }

    // =====================================================================
    // Meat, Vegan, Canned, and Household Cleaning showcases - all four use
    // this one shared method (parameterized by category name and target
    // Repeater) instead of four near-duplicate bind methods.
    // =====================================================================

    private void BindCategoryShowcase(Repeater target, string categoryName)
    {
        DataTable dt = DBHelper.ExecuteQuery(
            @"SELECT TOP 6 p.ProductId, p.ProductName, p.Price, p.Unit, p.Description, p.ImageUrl, p.StockQty
              FROM Products p JOIN Categories c ON c.CategoryId = p.CategoryId
              WHERE p.IsActive = 1 AND c.CategoryName = @CategoryName
              ORDER BY p.ProductName",
            new SqlParameter("@CategoryName", categoryName));

        target.DataSource = dt;
        target.DataBind();
    }
}