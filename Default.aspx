<%@ Page Title="Sajilo Kirana - Online Grocery" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- ============================= HERO ============================= -->
    <section class="hero" data-aos="fade-in">
        <div class="hero-content">
            <h1>Ready to fill your cart<br />with freshness?</h1>
            <p class="hero-sub">Farm-fresh produce and everyday essentials - sajilo (easy), fast, and delivered right to your door.</p>
            <a href="#catalogSection" class="hero-cta">
                Shop Now <i class="fa-solid fa-arrow-right"></i>
            </a>
        </div>
        <div class="hero-image">
            <img src="https://loremflickr.com/600/500/grocery,basket,vegetables" alt="Fresh grocery basket" />
        </div>
    </section>

    <!-- ===================== QUICK SECTION NAVIGATION ===================== -->
    <nav class="section-nav" aria-label="Jump to catalog section">
        <a href="#freshTodaySection"><i class="fa-solid fa-seedling"></i> Fresh Today</a>
        <a href="#dealsSection"><i class="fa-solid fa-tag"></i> Deals</a>
        <a href="#meatSection"><i class="fa-solid fa-drumstick-bite"></i> Meat</a>
        <a href="#veganSection"><i class="fa-solid fa-leaf"></i> Vegan</a>
        <a href="#cannedSection"><i class="fa-solid fa-jar"></i> Canned</a>
        <a href="#cleaningSection"><i class="fa-solid fa-spray-can-sparkles"></i> Cleaning</a>
        <a href="#bestSellersSection"><i class="fa-solid fa-fire"></i> Best Sellers</a>
        <a href="#catalogSection"><i class="fa-solid fa-store"></i> Browse All</a>
    </nav>

    <!-- ======================= POPULAR CATEGORIES ======================= -->
    <section class="section-block" id="categoriesSection" data-aos="fade-up">
        <h2 class="section-title"><i class="fa-solid fa-shapes"></i> Popular Categories</h2>
        <div class="category-grid">
            <asp:Repeater ID="rptCategories" runat="server" OnItemCommand="rptCategories_ItemCommand">
                <ItemTemplate>
                    <asp:LinkButton runat="server" CssClass="category-tile" CommandName="FilterCategory"
                        CommandArgument='<%# Eval("CategoryId") %>'
                        data-aos="zoom-in" data-aos-delay='<%# Container.ItemIndex * 60 %>'>
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("CategoryName") %>' />
                        <span><%# Eval("CategoryName") %></span>
                    </asp:LinkButton>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- ============================= DEALS ============================= -->
    <section class="section-block" id="dealsSection" data-aos="fade-up">
        <h2 class="section-title"><i class="fa-solid fa-tag"></i> % Off Deals</h2>
        <p class="section-sub">Limited-time savings across the store.</p>

        <div class="product-grid">
            <asp:Repeater ID="rptDeals" runat="server" OnItemCommand="rptProducts_ItemCommand" OnItemDataBound="rptProducts_ItemDataBound">
                <ItemTemplate>
                    <div class="product-card" data-aos="fade-up" data-aos-delay='<%# Container.ItemIndex * 60 %>'>
                        <span class="badge-deal"><%# GetDiscountPercent(Eval("Price"), Eval("OriginalPrice")) %></span>
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>'
                            onerror="this.onerror=null;this.src='https://placehold.co/400x300/e8f5e9/2e7d32?text=Sajilo+Kirana';" />
                        <h4><%# Eval("ProductName") %></h4>
                        <div class="price-row">
                            <span class="price-original"><%# Eval("OriginalPrice", "{0:0.00}") %></span>
                            <span class="price"><%# Eval("Price", "{0:0.00}") %></span>
                        </div>
                        <p style="font-size:0.8em;color:#666;"><%# Eval("Description") %></p>
                        <asp:Label ID="lblStock" runat="server" style="font-size:0.75em;display:block;margin-bottom:6px;"></asp:Label>
                        <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn-primary"
                            CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>'>
                            <i class="fa-solid fa-cart-plus"></i> Add to Cart
                        </asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <asp:Label ID="lblDealsEmpty" runat="server" Visible="false" Text="No deals right now - check back soon!" style="display:block;color:#666;"></asp:Label>
    </section>

    <!-- ========================= BEST SELLERS ========================= -->
    <section class="section-block" id="bestSellersSection" data-aos="fade-up">
        <h2 class="section-title"><i class="fa-solid fa-fire"></i> Weekly Best Sellers</h2>
        <p class="section-sub">Just for you - ranked by what Sajilo Kirana shoppers actually buy most.</p>

        <div class="tab-row">
            <asp:Repeater ID="rptBestSellerTabs" runat="server" OnItemCommand="rptBestSellerTabs_ItemCommand" OnItemDataBound="rptBestSellerTabs_ItemDataBound">
                <ItemTemplate>
                    <asp:LinkButton ID="btnTab" runat="server" CssClass="tab-btn" CommandName="SelectTab"
                        CommandArgument='<%# Eval("CategoryId") %>'><%# Eval("CategoryName") %></asp:LinkButton>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div class="product-grid">
            <asp:Repeater ID="rptBestSellers" runat="server" OnItemCommand="rptProducts_ItemCommand" OnItemDataBound="rptProducts_ItemDataBound">
                <ItemTemplate>
                    <div class="product-card" data-aos="fade-up" data-aos-delay='<%# Container.ItemIndex * 60 %>'>
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>'
                            onerror="this.onerror=null;this.src='https://placehold.co/400x300/e8f5e9/2e7d32?text=Sajilo+Kirana';" />
                        <h4><%# Eval("ProductName") %></h4>
                        <div class="price"><%# Eval("Price", "{0:0.00}") %> / <%# Eval("Unit") %></div>
                        <p style="font-size:0.8em;color:#666;"><%# Eval("Description") %></p>
                        <asp:Label ID="lblStock" runat="server" style="font-size:0.75em;display:block;margin-bottom:6px;"></asp:Label>
                        <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn-primary"
                            CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>'>
                            <i class="fa-solid fa-cart-plus"></i> Add to Cart
                        </asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <asp:Label ID="lblBestSellersEmpty" runat="server" Visible="false" Text="No products in this category yet." style="display:block;color:#666;"></asp:Label>
    </section>

    <!-- ========================= FRESH ARRIVALS ========================= -->
    <section class="section-block" id="freshTodaySection" data-aos="fade-up">
        <h2 class="section-title"><i class="fa-solid fa-seedling"></i> Fresh Today</h2>
        <p class="section-sub">Just-stocked produce and daily essentials.</p>

        <div class="product-grid">
            <asp:Repeater ID="rptFreshArrivals" runat="server" OnItemCommand="rptProducts_ItemCommand" OnItemDataBound="rptProducts_ItemDataBound">
                <ItemTemplate>
                    <div class="product-card product-card-new" data-aos="fade-up" data-aos-delay='<%# Container.ItemIndex * 60 %>'>
                        <span class="badge-new">Fresh</span>
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>'
                            onerror="this.onerror=null;this.src='https://placehold.co/400x300/e8f5e9/2e7d32?text=Sajilo+Kirana';" />
                        <h4><%# Eval("ProductName") %></h4>
                        <div class="price"><%# Eval("Price", "{0:0.00}") %> / <%# Eval("Unit") %></div>
                        <p style="font-size:0.8em;color:#666;"><%# Eval("Description") %></p>
                        <asp:Label ID="lblStock" runat="server" style="font-size:0.75em;display:block;margin-bottom:6px;"></asp:Label>
                        <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn-primary"
                            CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>'>
                            <i class="fa-solid fa-cart-plus"></i> Add to Cart
                        </asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- ============================= MEAT ============================= -->
    <section class="section-block" id="meatSection" data-aos="fade-up">
        <h2 class="section-title"><i class="fa-solid fa-drumstick-bite"></i> Meat &amp; Poultry</h2>
        <div class="product-grid">
            <asp:Repeater ID="rptMeat" runat="server" OnItemCommand="rptProducts_ItemCommand" OnItemDataBound="rptProducts_ItemDataBound">
                <ItemTemplate>
                    <div class="product-card" data-aos="fade-up" data-aos-delay='<%# Container.ItemIndex * 60 %>'>
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>'
                            onerror="this.onerror=null;this.src='https://placehold.co/400x300/e8f5e9/2e7d32?text=Sajilo+Kirana';" />
                        <h4><%# Eval("ProductName") %></h4>
                        <div class="price"><%# Eval("Price", "{0:0.00}") %> / <%# Eval("Unit") %></div>
                        <p style="font-size:0.8em;color:#666;"><%# Eval("Description") %></p>
                        <asp:Label ID="lblStock" runat="server" style="font-size:0.75em;display:block;margin-bottom:6px;"></asp:Label>
                        <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn-primary"
                            CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>'>
                            <i class="fa-solid fa-cart-plus"></i> Add to Cart
                        </asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- ============================= VEGAN ============================= -->
    <section class="section-block" id="veganSection" data-aos="fade-up">
        <h2 class="section-title"><i class="fa-solid fa-leaf"></i> Vegan &amp; Plant-Based</h2>
        <div class="product-grid">
            <asp:Repeater ID="rptVegan" runat="server" OnItemCommand="rptProducts_ItemCommand" OnItemDataBound="rptProducts_ItemDataBound">
                <ItemTemplate>
                    <div class="product-card" data-aos="fade-up" data-aos-delay='<%# Container.ItemIndex * 60 %>'>
                        <span class="badge-vegan"><i class="fa-solid fa-leaf"></i> Vegan</span>
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>'
                            onerror="this.onerror=null;this.src='https://placehold.co/400x300/e8f5e9/2e7d32?text=Sajilo+Kirana';" />
                        <h4><%# Eval("ProductName") %></h4>
                        <div class="price"><%# Eval("Price", "{0:0.00}") %> / <%# Eval("Unit") %></div>
                        <p style="font-size:0.8em;color:#666;"><%# Eval("Description") %></p>
                        <asp:Label ID="lblStock" runat="server" style="font-size:0.75em;display:block;margin-bottom:6px;"></asp:Label>
                        <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn-primary"
                            CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>'>
                            <i class="fa-solid fa-cart-plus"></i> Add to Cart
                        </asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- ============================= CANNED ============================= -->
    <section class="section-block" id="cannedSection" data-aos="fade-up">
        <h2 class="section-title"><i class="fa-solid fa-jar"></i> Canned &amp; Preserved</h2>
        <div class="product-grid">
            <asp:Repeater ID="rptCanned" runat="server" OnItemCommand="rptProducts_ItemCommand" OnItemDataBound="rptProducts_ItemDataBound">
                <ItemTemplate>
                    <div class="product-card" data-aos="fade-up" data-aos-delay='<%# Container.ItemIndex * 60 %>'>
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>'
                            onerror="this.onerror=null;this.src='https://placehold.co/400x300/e8f5e9/2e7d32?text=Sajilo+Kirana';" />
                        <h4><%# Eval("ProductName") %></h4>
                        <div class="price"><%# Eval("Price", "{0:0.00}") %> / <%# Eval("Unit") %></div>
                        <p style="font-size:0.8em;color:#666;"><%# Eval("Description") %></p>
                        <asp:Label ID="lblStock" runat="server" style="font-size:0.75em;display:block;margin-bottom:6px;"></asp:Label>
                        <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn-primary"
                            CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>'>
                            <i class="fa-solid fa-cart-plus"></i> Add to Cart
                        </asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- ======================== HOUSEHOLD CLEANING ======================== -->
    <section class="section-block" id="cleaningSection" data-aos="fade-up">
        <h2 class="section-title"><i class="fa-solid fa-spray-can-sparkles"></i> Basic Cleaning Items</h2>
        <div class="product-grid">
            <asp:Repeater ID="rptCleaning" runat="server" OnItemCommand="rptProducts_ItemCommand" OnItemDataBound="rptProducts_ItemDataBound">
                <ItemTemplate>
                    <div class="product-card" data-aos="fade-up" data-aos-delay='<%# Container.ItemIndex * 60 %>'>
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>'
                            onerror="this.onerror=null;this.src='https://placehold.co/400x300/e8f5e9/2e7d32?text=Sajilo+Kirana';" />
                        <h4><%# Eval("ProductName") %></h4>
                        <div class="price"><%# Eval("Price", "{0:0.00}") %> / <%# Eval("Unit") %></div>
                        <p style="font-size:0.8em;color:#666;"><%# Eval("Description") %></p>
                        <asp:Label ID="lblStock" runat="server" style="font-size:0.75em;display:block;margin-bottom:6px;"></asp:Label>
                        <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn-primary"
                            CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>'>
                            <i class="fa-solid fa-cart-plus"></i> Add to Cart
                        </asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- ==================== FULL CATALOG (existing, untouched) ==================== -->
    <section class="section-block" id="catalogSection" data-aos="fade-up">
        <h2 class="section-title"><i class="fa-solid fa-store"></i> Browse All Products</h2>

        <div class="form-box" style="max-width:100%;margin-bottom:16px;">
            <label for="txtSearch">Search products</label>
            <asp:TextBox ID="txtSearch" runat="server" placeholder="e.g. banana, milk, bread..."></asp:TextBox>

            <label for="ddlCategory">Filter by category</label>
            <asp:DropDownList ID="ddlCategory" runat="server" AutoPostBack="true"
                OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
            </asp:DropDownList>

            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn-primary" OnClick="btnSearch_Click" CausesValidation="false" />
            <asp:LinkButton ID="lnkClearSearch" runat="server" Text="Clear search" OnClick="lnkClearSearch_Click"
                CausesValidation="false" style="display:block;margin-top:6px;font-size:0.85em;" />
        </div>

        <asp:Label ID="lblMessage" runat="server" style="display:block;color:#2e7d32;margin-bottom:10px;"></asp:Label>
        <asp:Label ID="lblResultCount" runat="server" style="display:block;color:#666;font-size:0.85em;margin-bottom:10px;"></asp:Label>

        <div class="product-grid">
            <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand" OnItemDataBound="rptProducts_ItemDataBound">
                <ItemTemplate>
                    <div class="product-card">
                        <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>'
                            onerror="this.onerror=null;this.src='https://placehold.co/400x300/e8f5e9/2e7d32?text=Sajilo+Kirana';" />
                        <h4><%# Eval("ProductName") %></h4>
                        <div class="price"><%# Eval("Price", "{0:0.00}") %> / <%# Eval("Unit") %></div>
                        <p style="font-size:0.8em;color:#666;"><%# Eval("Description") %></p>
                        <asp:Label ID="lblStock" runat="server" style="font-size:0.75em;display:block;margin-bottom:6px;"></asp:Label>
                        <asp:LinkButton ID="btnAddToCart" runat="server" CssClass="btn-primary"
                            CommandName="AddToCart" CommandArgument='<%# Eval("ProductId") %>'>
                            <i class="fa-solid fa-cart-plus"></i> Add to Cart
                        </asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Label ID="lblEmpty" runat="server" Visible="false" Text="No products matched your search." style="display:block;margin-top:14px;color:#666;"></asp:Label>
    </section>

</asp:Content>