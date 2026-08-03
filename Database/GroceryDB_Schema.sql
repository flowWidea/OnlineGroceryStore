/* =========================================================================
   GroceryDB_Schema.sql
   Online Grocery Shop - Database Schema
   CT081-3-3-MWM Individual Assignment

   HOW TO USE:
   1. Open Visual Studio -> View -> SQL Server Object Explorer (or SSMS)
   2. Create a new LocalDB database file named GroceryDB.mdf inside the
      App_Data folder of the web site (right click App_Data -> Add ->
      New Item -> SQL Server Database).
   3. Open the new .mdf, right click -> New Query, paste this whole file,
      and execute it. This creates all tables + seed data.
   ========================================================================= */

IF OBJECT_ID('dbo.Feedback', 'U') IS NOT NULL DROP TABLE dbo.Feedback;
IF OBJECT_ID('dbo.OrderItems', 'U') IS NOT NULL DROP TABLE dbo.OrderItems;
IF OBJECT_ID('dbo.Orders', 'U') IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID('dbo.CartItems', 'U') IS NOT NULL DROP TABLE dbo.CartItems;
IF OBJECT_ID('dbo.Products', 'U') IS NOT NULL DROP TABLE dbo.Products;
IF OBJECT_ID('dbo.Categories', 'U') IS NOT NULL DROP TABLE dbo.Categories;
IF OBJECT_ID('dbo.Users', 'U') IS NOT NULL DROP TABLE dbo.Users;
GO

/* ---------------------------------------------------------------------
   Users  (members + admins live in the same table, distinguished by Role)
   --------------------------------------------------------------------- */
CREATE TABLE dbo.Users
(
    UserId          INT IDENTITY(1,1) PRIMARY KEY,
    Username        NVARCHAR(50)  NOT NULL UNIQUE,
    PasswordHash    NVARCHAR(200) NOT NULL,
    Email           NVARCHAR(100) NOT NULL,
    FullName        NVARCHAR(100) NOT NULL,
    Phone           NVARCHAR(20)  NULL,
    Address         NVARCHAR(250) NULL,
    Role            NVARCHAR(20)  NOT NULL DEFAULT 'Member',  -- 'Member' or 'Admin'
    IsActive        BIT           NOT NULL DEFAULT 1,
    CreatedDate     DATETIME      NOT NULL DEFAULT GETDATE()
);
GO

/* ---------------------------------------------------------------------
   Categories
   --------------------------------------------------------------------- */
CREATE TABLE dbo.Categories
(
    CategoryId      INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName    NVARCHAR(100) NOT NULL UNIQUE,
    Description     NVARCHAR(300) NULL
);
GO

/* ---------------------------------------------------------------------
   Products
   --------------------------------------------------------------------- */
CREATE TABLE dbo.Products
(
    ProductId       INT IDENTITY(1,1) PRIMARY KEY,
    ProductName     NVARCHAR(150) NOT NULL,
    CategoryId      INT NOT NULL FOREIGN KEY REFERENCES dbo.Categories(CategoryId),
    Price           DECIMAL(10,2) NOT NULL,
    Unit            NVARCHAR(20)  NOT NULL DEFAULT 'each',   -- e.g. kg, litre, each
    Description     NVARCHAR(500) NULL,
    ImageUrl        NVARCHAR(250) NULL,
    StockQty        INT NOT NULL DEFAULT 0,
    IsActive        BIT NOT NULL DEFAULT 1,
    CreatedDate     DATETIME NOT NULL DEFAULT GETDATE()
);
GO

/* ---------------------------------------------------------------------
   CartItems  (current shopping cart, one row per user/product)
   --------------------------------------------------------------------- */
CREATE TABLE dbo.CartItems
(
    CartItemId      INT IDENTITY(1,1) PRIMARY KEY,
    UserId          INT NOT NULL FOREIGN KEY REFERENCES dbo.Users(UserId),
    ProductId       INT NOT NULL FOREIGN KEY REFERENCES dbo.Products(ProductId),
    Quantity        INT NOT NULL DEFAULT 1,
    AddedDate       DATETIME NOT NULL DEFAULT GETDATE()
);
GO

/* ---------------------------------------------------------------------
   Orders
   --------------------------------------------------------------------- */
CREATE TABLE dbo.Orders
(
    OrderId         INT IDENTITY(1,1) PRIMARY KEY,
    UserId          INT NOT NULL FOREIGN KEY REFERENCES dbo.Users(UserId),
    OrderDate       DATETIME NOT NULL DEFAULT GETDATE(),
    Status          NVARCHAR(20) NOT NULL DEFAULT 'Pending', -- Pending, Cancelled, OutForDelivery, Delivered
    TotalAmount     DECIMAL(10,2) NOT NULL,
    DeliveryAddress NVARCHAR(250) NOT NULL,
    IsPaid          BIT NOT NULL DEFAULT 0,
    PaymentMethod   NVARCHAR(20) NULL,        -- e.g. 'eSewa'
    TransactionUuid NVARCHAR(50) NULL,        -- eSewa transaction_uuid, for tracing/verification
    TransactionCode NVARCHAR(50) NULL         -- eSewa's own transaction_code (their receipt ref)
);
GO

/* ---------------------------------------------------------------------
   OrderItems  (line items, snapshot of price at time of order)
   --------------------------------------------------------------------- */
CREATE TABLE dbo.OrderItems
(
    OrderItemId     INT IDENTITY(1,1) PRIMARY KEY,
    OrderId         INT NOT NULL FOREIGN KEY REFERENCES dbo.Orders(OrderId),
    ProductId       INT NOT NULL FOREIGN KEY REFERENCES dbo.Products(ProductId),
    Quantity        INT NOT NULL,
    UnitPrice       DECIMAL(10,2) NOT NULL
);
GO

/* ---------------------------------------------------------------------
   Feedback  (ratings/comments on a product or an order)
   --------------------------------------------------------------------- */
CREATE TABLE dbo.Feedback
(
    FeedbackId      INT IDENTITY(1,1) PRIMARY KEY,
    UserId          INT NOT NULL FOREIGN KEY REFERENCES dbo.Users(UserId),
    OrderId         INT NULL FOREIGN KEY REFERENCES dbo.Orders(OrderId),
    Rating          INT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Comments        NVARCHAR(500) NULL,
    FeedbackDate    DATETIME NOT NULL DEFAULT GETDATE()
);
GO

/* =========================================================================
   SEED DATA
   Default admin login -> Username: admin   Password: Admin@123
   (SHA256 hash of "Admin@123" generated by PasswordHelper.HashPassword)
   ========================================================================= */
INSERT INTO dbo.Users (Username, PasswordHash, Email, FullName, Phone, Address, Role)
VALUES ('admin', 'E86F78A8A3CAF0B60D8E74E5942AA6D86DC150CD3C03338AEF25B7D2D7E3ACC7',
        'admin@grocerystore.com', 'Site Administrator', '9800000000', 'Kathmandu', 'Admin');
-- Login as: Username = admin   Password = Admin@123
-- (this hash is the SHA256 of "Admin@123", matching App_Code/PasswordHelper.HashPassword)

INSERT INTO dbo.Categories (CategoryName, Description) VALUES
('Fruits & Vegetables', 'Fresh produce'),
('Dairy & Eggs', 'Milk, cheese, yogurt, eggs'),
('Bakery', 'Bread, buns, pastries'),
('Beverages', 'Juices, soft drinks, water'),
('Snacks', 'Chips, biscuits, namkeen');

INSERT INTO dbo.Products (ProductName, CategoryId, Price, Unit, Description, ImageUrl, StockQty) VALUES
('Banana', 1, 1.20, 'kg', 'Fresh ripe bananas', 'https://loremflickr.com/400/300/banana', 100),
('Tomato', 1, 0.90, 'kg', 'Locally grown tomatoes', 'https://loremflickr.com/400/300/tomato', 80),
('Full Cream Milk', 2, 1.50, 'litre', 'Pasteurized full cream milk', 'https://loremflickr.com/400/300/milk,bottle', 60),
('Farm Eggs', 2, 3.00, 'dozen', 'Free range eggs', 'https://loremflickr.com/400/300/eggs', 50),
('White Bread', 3, 1.10, 'loaf', 'Soft sandwich bread', 'https://loremflickr.com/400/300/bread,loaf', 40),
('Orange Juice', 4, 2.20, 'litre', '100% natural orange juice', 'https://loremflickr.com/400/300/orangejuice', 45),
('Potato Chips', 5, 1.00, 'pack', 'Salted potato chips', 'https://loremflickr.com/400/300/potatochips', 70);
GO
