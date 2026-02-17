CREATE TABLE [dbo].[LeadManagement_EnrollmentDebt] (
    [EnrollmentDebtId]           BIGINT          IDENTITY (1, 1) NOT NULL,
    [ClientEnrollmentId]         BIGINT          NOT NULL,
    [LegacySucrId]               INT             NULL,
    [CreditorName]               NVARCHAR (255)  NOT NULL,
    [AccountNumber]              NVARCHAR (50)   NULL,
    [OriginalCreditorName]       NVARCHAR (255)  NULL,
    [DebtType]                   NVARCHAR (100)  NULL,
    [CurrentBalanceAmount]       DECIMAL (18, 2) CONSTRAINT [DF_LeadManagement_EnrollmentDebt_CurrentBalanceAmount] DEFAULT ((0)) NOT NULL,
    [SettlementOfferAmount]      DECIMAL (18, 2) NULL,
    [IsEnrolled]                 BIT             CONSTRAINT [DF_LeadManagement_EnrollmentDebt_IsEnrolled] DEFAULT ((1)) NOT NULL,
    [CreatedAtUtc]               DATETIME2 (0)   CONSTRAINT [DF_LeadManagement_EnrollmentDebt_CreatedAtUtc] DEFAULT (SYSUTCDATETIME()) NOT NULL,
    [UpdatedAtUtc]               DATETIME2 (0)   CONSTRAINT [DF_LeadManagement_EnrollmentDebt_UpdatedAtUtc] DEFAULT (SYSUTCDATETIME()) NOT NULL,
    CONSTRAINT [PK_LeadManagement_EnrollmentDebt] PRIMARY KEY CLUSTERED ([EnrollmentDebtId] ASC),
    CONSTRAINT [FK_LeadManagement_EnrollmentDebt_ClientEnrollment] FOREIGN KEY ([ClientEnrollmentId]) REFERENCES [dbo].[LeadManagement_ClientEnrollment] ([ClientEnrollmentId]),
    CONSTRAINT [UQ_LeadManagement_EnrollmentDebt_LegacySucrId] UNIQUE NONCLUSTERED ([LegacySucrId] ASC)
);
GO

CREATE NONCLUSTERED INDEX [IX_LeadManagement_EnrollmentDebt_CreditorName]
    ON [dbo].[LeadManagement_EnrollmentDebt]([CreditorName] ASC);
