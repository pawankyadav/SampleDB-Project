CREATE TABLE [dbo].[SetupStatusTracking] (
    [Id]         INT           IDENTITY (1, 1) NOT NULL,
    [SetupCltId] INT           NULL,
    [StatusId]   INT           NULL,
    [StatusName] VARCHAR (25)  NULL,
    [StatusDate] SMALLDATETIME NULL,
    [UpdatedBy]  VARCHAR (50)  NULL
);

