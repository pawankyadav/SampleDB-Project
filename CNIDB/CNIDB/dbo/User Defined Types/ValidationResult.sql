CREATE TYPE [dbo].[ValidationResult] AS TABLE (
    [ResultId]             INT             NULL,
    [RuleId]               INT             NOT NULL,
    [TargetTable]          NVARCHAR (255)  NULL,
    [DPPAffiliateClientId] NVARCHAR (255)  NULL,
    [FailedColumn]         NVARCHAR (255)  NULL,
    [ActualValue]          NVARCHAR (255)  NULL,
    [ErrorMessage]         NVARCHAR (1000) NULL,
    [Severity]             NVARCHAR (50)   NULL);

