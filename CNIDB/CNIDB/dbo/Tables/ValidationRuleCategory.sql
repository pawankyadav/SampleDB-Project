CREATE TABLE [dbo].[ValidationRuleCategory] (
    [CategoryId]   INT            IDENTITY (1, 1) NOT NULL,
    [CategoryName] NVARCHAR (255) NOT NULL,
    [Description]  NVARCHAR (MAX) NULL,
    [CreatedAt]    DATETIME       DEFAULT (getdate()) NULL,
    PRIMARY KEY CLUSTERED ([CategoryId] ASC)
);

