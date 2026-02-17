CREATE TABLE [dbo].[AffiliateBudgetInfoMappingWithAtlas] (
    [Id]                  INT           IDENTITY (1, 1) NOT NULL,
    [BudgetInfoTypeId]    VARCHAR (100) NULL,
    [AffiliateSourceId]   INT           NULL,
    [AffiliateItemName]   VARCHAR (500) NULL,
    [ATLASItemName]       VARCHAR (500) NULL,
    [AffiliateItemId]     VARCHAR (100) NULL,
    [AtlasItemId]         INT           NULL,
    [HigbeeBudgetInfoKey] VARCHAR (500) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

