CREATE TYPE [Client].[UnEnrolledDebtType] AS TABLE (
    [CRCID]       VARCHAR (50)  NULL,
    [CREDID]      VARCHAR (50)  NULL,
    [IsEnrolled]  BIT           NULL,
    [ACCOUNTTYPE] VARCHAR (100) NULL,
    [CRNM]        NVARCHAR (50) NULL,
    [OrCr]        NVARCHAR (50) NULL,
    [CRACCT]      NVARCHAR (50) NULL,
    [CRBAL]       MONEY         NULL,
    [CRLASTPAY]   DATETIME      NULL);

