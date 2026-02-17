CREATE TABLE [dbo].[HigbeeStatusLogs] (
    [Id]          INT           IDENTITY (1, 1) NOT NULL,
    [EntityId]    INT           NOT NULL,
    [EntityType]  INT           NOT NULL,
    [Status]      VARCHAR (100) NULL,
    [Note]        VARCHAR (MAX) NULL,
    [CreatedDate] DATETIME      DEFAULT (getdate()) NULL,
    PRIMARY KEY CLUSTERED ([Id] ASC)
);

