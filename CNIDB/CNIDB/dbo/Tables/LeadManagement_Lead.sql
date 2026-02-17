CREATE TABLE [dbo].[LeadManagement_Lead] (
    [LeadId]                BIGINT          IDENTITY (1, 1) NOT NULL,
    [LegacySupId]           INT             NULL,
    [LegacyCssId]           INT             NULL,
    [LegacyAtlasId]         INT             NULL,
    [FirstName]             NVARCHAR (100)  NOT NULL,
    [MiddleName]            NVARCHAR (100)  NULL,
    [LastName]              NVARCHAR (100)  NOT NULL,
    [Email]                 NVARCHAR (256)  NULL,
    [PrimaryPhone]          NVARCHAR (25)   NULL,
    [SecondaryPhone]        NVARCHAR (25)   NULL,
    [AddressLine1]          NVARCHAR (150)  NULL,
    [City]                  NVARCHAR (100)  NULL,
    [StateCode]             NVARCHAR (2)    NULL,
    [PostalCode]            NVARCHAR (12)   NULL,
    [AffiliateSource]       NVARCHAR (100)  NULL,
    [CampaignId]            NVARCHAR (100)  NULL,
    [LeadStatus]            NVARCHAR (50)   CONSTRAINT [DF_LeadManagement_Lead_LeadStatus] DEFAULT (N'New') NOT NULL,
    [LeadCreatedAtUtc]      DATETIME2 (0)   CONSTRAINT [DF_LeadManagement_Lead_LeadCreatedAtUtc] DEFAULT (SYSUTCDATETIME()) NOT NULL,
    [LeadUpdatedAtUtc]      DATETIME2 (0)   CONSTRAINT [DF_LeadManagement_Lead_LeadUpdatedAtUtc] DEFAULT (SYSUTCDATETIME()) NOT NULL,
    CONSTRAINT [PK_LeadManagement_Lead] PRIMARY KEY CLUSTERED ([LeadId] ASC),
    CONSTRAINT [UQ_LeadManagement_Lead_LegacySupId] UNIQUE NONCLUSTERED ([LegacySupId] ASC)
);
GO

CREATE NONCLUSTERED INDEX [IX_LeadManagement_Lead_Email]
    ON [dbo].[LeadManagement_Lead]([Email] ASC);
GO

CREATE NONCLUSTERED INDEX [IX_LeadManagement_Lead_LeadStatus]
    ON [dbo].[LeadManagement_Lead]([LeadStatus] ASC);
