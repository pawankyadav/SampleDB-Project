CREATE TABLE [dbo].[ValidationRule] (
    [RuleId]          INT             IDENTITY (1, 1) NOT NULL,
    [RuleName]        NVARCHAR (255)  NOT NULL,
    [RuleDescription] NVARCHAR (700)  NULL,
    [InvalidMessage]  NVARCHAR (1000) NULL,
    [TargetTable]     NVARCHAR (255)  NOT NULL,
    [TargetColumn]    NVARCHAR (255)  NULL,
    [RuleType]        NVARCHAR (50)   NOT NULL,
    [RuleExpression]  NVARCHAR (MAX)  NOT NULL,
    [Severity]        NVARCHAR (50)   NULL,
    [AppliedTo]       NVARCHAR (10)   NULL,
    [IsActive]        BIT             DEFAULT ((1)) NULL,
    [CreatedAt]       DATETIME        DEFAULT (getdate()) NULL,
    [CategoryId]      INT             NULL,
    PRIMARY KEY CLUSTERED ([RuleId] ASC),
    FOREIGN KEY ([CategoryId]) REFERENCES [dbo].[ValidationRuleCategory] ([CategoryId])
);

