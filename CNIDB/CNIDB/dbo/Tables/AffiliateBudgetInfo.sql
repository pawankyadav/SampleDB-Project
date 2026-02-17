CREATE TABLE [dbo].[AffiliateBudgetInfo] (
    [Id]                 INT           IDENTITY (1, 1) NOT NULL,
    [SourceId]           INT           NOT NULL,
    [SetupId]            INT           NOT NULL,
    [BudgetInfoTypeId]   VARCHAR (100) NOT NULL,
    [AffiliateItemId]    VARCHAR (100) NOT NULL,
    [AffiliateItemValue] DECIMAL (18)  NOT NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

