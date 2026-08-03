/* =========================================================================
   AddEsewaColumns.sql
   Run this ONLY if you already created GroceryDB.mdf and ran the original
   schema BEFORE eSewa payment support was added. If you're setting up the
   database fresh, ignore this file - GroceryDB_Schema.sql already includes
   these columns.
   ========================================================================= */
IF COL_LENGTH('dbo.Orders', 'IsPaid') IS NULL
    ALTER TABLE dbo.Orders ADD IsPaid BIT NOT NULL DEFAULT 0;

IF COL_LENGTH('dbo.Orders', 'PaymentMethod') IS NULL
    ALTER TABLE dbo.Orders ADD PaymentMethod NVARCHAR(20) NULL;

IF COL_LENGTH('dbo.Orders', 'TransactionUuid') IS NULL
    ALTER TABLE dbo.Orders ADD TransactionUuid NVARCHAR(50) NULL;

IF COL_LENGTH('dbo.Orders', 'TransactionCode') IS NULL
    ALTER TABLE dbo.Orders ADD TransactionCode NVARCHAR(50) NULL;
GO
