SET IDENTITY_INSERT [dbo].[ValidationRuleCategory] ON;
GO

MERGE INTO [dbo].[ValidationRuleCategory] AS Target
USING (VALUES
    (1, N'DPP Validation Checks', N'Validation Checks in DPP Against Underwriting Guidelines')

) AS Source ([CategoryId], [CategoryName], [Description])
ON Target.[CategoryId] = Source.[CategoryId]
-- Update matched rows
WHEN MATCHED THEN
UPDATE 
SET 
[CategoryName] = Source.[CategoryName],
[Description] = Source.[Description]
-- Insert new rows
WHEN NOT MATCHED BY TARGET THEN
INSERT ([CategoryId], [CategoryName], [Description])
VALUES (Source.[CategoryId], Source.[CategoryName], Source.[Description])
-- Delete rows that are in the target but not the source
WHEN NOT MATCHED BY SOURCE THEN
DELETE;
GO

SET IDENTITY_INSERT [dbo].[ValidationRuleCategory] OFF;
GO