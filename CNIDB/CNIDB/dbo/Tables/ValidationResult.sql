CREATE TABLE [dbo].[ValidationResult] (
    [ResultId]               INT             IDENTITY (1, 1) NOT NULL,
    [RuleId]                 INT             NULL,
    [TargetTable]            NVARCHAR (255)  NULL,
    [DPPAffiliateClientId]   NVARCHAR (255)  NULL,
    [FailedColumn]           NVARCHAR (255)  NULL,
    [ActualValue]            NVARCHAR (255)  NULL,
    [ErrorMessage]           NVARCHAR (1000) NULL,
    [Severity]               NVARCHAR (50)   NULL,
    [Exception]              NVARCHAR (1000) NULL,
    [CreatedAt]              DATETIME        DEFAULT (getdate()) NULL,
    [DPPContactJsonDetailId] INT             NULL,
    PRIMARY KEY CLUSTERED ([ResultId] ASC),
    FOREIGN KEY ([RuleId]) REFERENCES [dbo].[ValidationRule] ([RuleId])
);

