/* =========================================================================
   UpdateToAccuratePhotosAndNPR.sql
   Run this if your database was seeded BEFORE this update. It:
     1. Fixes product photos that were using broken compound-word keywords
        (e.g. "orangejuice" -> "orange,juice") so they show accurate photos.
     2. Reprices every seeded product to realistic Nepali Rupee (NPR) values
        (previous prices were placeholder-scale, not localized).
   Safe to run multiple times - every statement matches by exact
   ProductName, so it only ever touches the specific seeded products below
   and never touches anything you've added yourself via Admin.
   ========================================================================= */

-- ---- Photo accuracy fixes ----
UPDATE dbo.Products SET ImageUrl = 'https://loremflickr.com/400/300/orange,juice' WHERE ProductName = 'Orange Juice';
UPDATE dbo.Products SET ImageUrl = 'https://loremflickr.com/400/300/potato,chips' WHERE ProductName = 'Potato Chips';
UPDATE dbo.Products SET ImageUrl = 'https://loremflickr.com/400/300/soy,milk' WHERE ProductName = 'Soy Milk';
UPDATE dbo.Products SET ImageUrl = 'https://loremflickr.com/400/300/veggie,burger' WHERE ProductName = 'Plant-Based Burger Patties';
UPDATE dbo.Products SET ImageUrl = 'https://loremflickr.com/400/300/chickpeas' WHERE ProductName = 'Canned Chickpeas';
UPDATE dbo.Products SET ImageUrl = 'https://loremflickr.com/400/300/tomato,can' WHERE ProductName = 'Canned Tomatoes';
UPDATE dbo.Products SET ImageUrl = 'https://loremflickr.com/400/300/tuna,can' WHERE ProductName = 'Canned Tuna';
UPDATE dbo.Products SET ImageUrl = 'https://loremflickr.com/400/300/dish,soap' WHERE ProductName = 'Dish Wash Liquid';
UPDATE dbo.Products SET ImageUrl = 'https://loremflickr.com/400/300/mop,cleaning' WHERE ProductName = 'Floor Cleaner';
GO

-- ---- Realistic NPR pricing ----
UPDATE dbo.Products SET Price = 140.00, OriginalPrice = 170.00 WHERE ProductName = 'Banana';
UPDATE dbo.Products SET Price = 80.00                          WHERE ProductName = 'Tomato';
UPDATE dbo.Products SET Price = 95.00                          WHERE ProductName = 'Full Cream Milk';
UPDATE dbo.Products SET Price = 210.00                         WHERE ProductName = 'Farm Eggs';
UPDATE dbo.Products SET Price = 90.00,  OriginalPrice = 115.00 WHERE ProductName = 'White Bread';
UPDATE dbo.Products SET Price = 260.00                         WHERE ProductName = 'Orange Juice';
UPDATE dbo.Products SET Price = 90.00,  OriginalPrice = 120.00 WHERE ProductName = 'Potato Chips';
UPDATE dbo.Products SET Price = 420.00                         WHERE ProductName = 'Chicken Breast';
UPDATE dbo.Products SET Price = 950.00                         WHERE ProductName = 'Mutton Curry Cut';
UPDATE dbo.Products SET Price = 600.00                         WHERE ProductName = 'Boneless Fish Fillet';
UPDATE dbo.Products SET Price = 150.00                         WHERE ProductName = 'Tofu Block';
UPDATE dbo.Products SET Price = 180.00                         WHERE ProductName = 'Soy Milk';
UPDATE dbo.Products SET Price = 380.00                         WHERE ProductName = 'Plant-Based Burger Patties';
UPDATE dbo.Products SET Price = 140.00                         WHERE ProductName = 'Canned Chickpeas';
UPDATE dbo.Products SET Price = 120.00                         WHERE ProductName = 'Canned Tomatoes';
UPDATE dbo.Products SET Price = 320.00                         WHERE ProductName = 'Canned Tuna';
UPDATE dbo.Products SET Price = 180.00                         WHERE ProductName = 'Dish Wash Liquid';
UPDATE dbo.Products SET Price = 220.00                         WHERE ProductName = 'Floor Cleaner';
UPDATE dbo.Products SET Price = 340.00                         WHERE ProductName = 'Laundry Detergent Powder';
GO