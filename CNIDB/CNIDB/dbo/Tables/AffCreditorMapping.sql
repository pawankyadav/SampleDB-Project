CREATE TABLE [dbo].[AffCreditorMapping] (
    [Id]                INT           IDENTITY (1, 1) NOT NULL,
    [AffiliateSourceId] INT           NULL,
    [AffLenderID]       VARCHAR (200) NOT NULL,
    [AffCreditorName]   VARCHAR (500) NULL,
    [AtlasMetaId]       INT           NOT NULL,
    [AtlasCreditorName] VARCHAR (500) NULL,
    [IsActive]          BIT           CONSTRAINT [DF_AffCreditorMapping_IsActive] DEFAULT ((1)) NOT NULL,
    CONSTRAINT [FK_AffiliateSourceId] FOREIGN KEY ([AffiliateSourceId]) REFERENCES [dbo].[AffiliateSource] ([Id])
);

