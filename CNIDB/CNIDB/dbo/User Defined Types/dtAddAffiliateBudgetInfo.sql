CREATE TYPE [dbo].[dtAddAffiliateBudgetInfo] AS TABLE (
    [SourceId]           INT             NULL,
    [Supid]              VARCHAR (100)   NOT NULL,
    [BudgetInfoTypeId]   VARCHAR (100)   NULL,
    [AffiliateItemId]    VARCHAR (100)   NULL,
    [AffiliateItemValue] DECIMAL (18, 2) NULL);

