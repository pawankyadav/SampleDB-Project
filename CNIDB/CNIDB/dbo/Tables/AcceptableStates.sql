CREATE TABLE [dbo].[AcceptableStates] (
    [stId]         INT          IDENTITY (1, 1) NOT NULL,
    [State]        VARCHAR (50) NULL,
    [Abbreviation] VARCHAR (4)  NULL,
    [Acceptable]   INT          NULL,
    CONSTRAINT [PK_AcceptableStates] PRIMARY KEY CLUSTERED ([stId] ASC)
);



