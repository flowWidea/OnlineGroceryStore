IF COL_LENGTH('dbo.Feedback', 'AdminReply') IS NULL
    ALTER TABLE dbo.Feedback ADD AdminReply NVARCHAR(500) NULL;

IF COL_LENGTH('dbo.Feedback', 'RepliedDate') IS NULL
    ALTER TABLE dbo.Feedback ADD RepliedDate DATETIME NULL;
GO