INSERT INTO dbo.Categories (CategoryName, Description)
SELECT 'Meat & Poultry', 'Fresh meat, poultry, and fish'
WHERE NOT EXISTS (SELECT 1 FROM dbo.Categories WHERE CategoryName = 'Meat & Poultry');

INSERT INTO dbo.Categories (CategoryName, Description)
SELECT 'Vegan & Plant-Based', 'Plant-based and vegan-friendly products'
WHERE NOT EXISTS (SELECT 1 FROM dbo.Categories WHERE CategoryName = 'Vegan & Plant-Based');

INSERT INTO dbo.Categories (CategoryName, Description)
SELECT 'Canned & Preserved', 'Canned and preserved goods'
WHERE NOT EXISTS (SELECT 1 FROM dbo.Categories WHERE CategoryName = 'Canned & Preserved');

INSERT INTO dbo.Categories (CategoryName, Description)
SELECT 'Household Cleaning', 'Cleaning and household essentials'
WHERE NOT EXISTS (SELECT 1 FROM dbo.Categories WHERE CategoryName = 'Household Cleaning');
GO

-- Products for each new category, looked up by category name so this works
-- regardless of what CategoryId they happened to land on above.
INSERT INTO dbo.Products (ProductName, CategoryId, Price, OriginalPrice, Unit, Description, ImageUrl, StockQty)
SELECT v.ProductName, c.CategoryId, v.Price, NULL, v.Unit, v.Description, v.ImageUrl, v.StockQty
FROM (VALUES
    ('Chicken Breast', 'Meat & Poultry', 4.50, 'kg', 'Skinless boneless chicken breast', 'https://loremflickr.com/400/300/chicken,meat', 35),
    ('Mutton Curry Cut', 'Meat & Poultry', 9.00, 'kg', 'Fresh mutton, curry cut', 'https://loremflickr.com/400/300/mutton,meat', 20),
    ('Boneless Fish Fillet', 'Meat & Poultry', 6.50, 'kg', 'Fresh boneless fish fillet', 'https://loremflickr.com/400/300/fish,fillet', 25),
    ('Tofu Block', 'Vegan & Plant-Based', 2.10, 'pack', 'Firm plant-based tofu', 'https://loremflickr.com/400/300/tofu', 40),
    ('Soy Milk', 'Vegan & Plant-Based', 1.80, 'litre', 'Unsweetened soy milk', 'https://loremflickr.com/400/300/soymilk', 35),
    ('Plant-Based Burger Patties', 'Vegan & Plant-Based', 3.60, 'pack', 'Vegan burger patties, 4 pack', 'https://loremflickr.com/400/300/veganburger', 22),
    ('Canned Chickpeas', 'Canned & Preserved', 1.30, 'can', 'Ready-to-eat canned chickpeas', 'https://loremflickr.com/400/300/cannedchickpeas', 55),
    ('Canned Tomatoes', 'Canned & Preserved', 1.10, 'can', 'Diced canned tomatoes', 'https://loremflickr.com/400/300/cannedtomatoes', 60),
    ('Canned Tuna', 'Canned & Preserved', 2.40, 'can', 'Tuna chunks in oil', 'https://loremflickr.com/400/300/cannedtuna', 45),
    ('Dish Wash Liquid', 'Household Cleaning', 1.90, 'bottle', 'Grease-cutting dish wash liquid', 'https://loremflickr.com/400/300/dishwashliquid', 50),
    ('Floor Cleaner', 'Household Cleaning', 2.50, 'bottle', 'Multi-surface floor cleaner', 'https://loremflickr.com/400/300/floorcleaner', 38),
    ('Laundry Detergent Powder', 'Household Cleaning', 3.80, 'kg', 'Stain-removing detergent powder', 'https://loremflickr.com/400/300/detergent', 30)
) AS v(ProductName, CategoryName, Price, Unit, Description, ImageUrl, StockQty)
JOIN dbo.Categories c ON c.CategoryName = v.CategoryName
WHERE NOT EXISTS (SELECT 1 FROM dbo.Products p WHERE p.ProductName = v.ProductName);
GO

-- Seed a few deal prices on existing products for the Deals section.
UPDATE dbo.Products SET OriginalPrice = 1.50 WHERE ProductName = 'Banana' AND OriginalPrice IS NULL;
UPDATE dbo.Products SET OriginalPrice = 1.40 WHERE ProductName = 'White Bread' AND OriginalPrice IS NULL;
UPDATE dbo.Products SET OriginalPrice = 1.30 WHERE ProductName = 'Potato Chips' AND OriginalPrice IS NULL;
GO