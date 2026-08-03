IF COL_LENGTH('dbo.Products', 'OriginalPrice') IS NULL
    ALTER TABLE dbo.Products ADD OriginalPrice DECIMAL(10,2) NULL;
GO