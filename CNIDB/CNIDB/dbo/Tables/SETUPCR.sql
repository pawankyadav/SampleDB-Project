CREATE TABLE [dbo].[SETUPCR] (
    [SUCRID]                      INT            IDENTITY (1, 1) NOT FOR REPLICATION NOT NULL,
    [CRCID]                       INT            NULL,
    [CRNM]                        NVARCHAR (255) NULL,
    [CRACCT]                      NVARCHAR (50)  NULL,
    [CRBAL]                       MONEY          NULL,
    [CRADDR]                      NVARCHAR (50)  NULL,
    [CRCY]                        NVARCHAR (255) NULL,
    [CRST]                        NVARCHAR (2)   NULL,
    [CRZIP]                       NVARCHAR (50)  NULL,
    [CRPH]                        NVARCHAR (50)  NULL,
    [CRLASTPAY]                   SMALLDATETIME  NULL,
    [CRWGT]                       FLOAT (53)     NULL,
    [CRMDLQ]                      INT            NULL,
    [CRGRP]                       VARCHAR (50)   NULL,
    [CREDID]                      VARCHAR (50)   NULL,
    [PROPAMT]                     MONEY          NULL,
    [CRDTSET]                     SMALLDATETIME  NULL,
    [CRNOTES]                     VARCHAR (5000) NULL,
    [OrCr]                        NVARCHAR (50)  NULL,
    [SecuredAccountsWaiver]       INT            CONSTRAINT [DF_SETUPCR_SecuredAccountsWaiver] DEFAULT ((0)) NULL,
    [SameBankWaiver]              INT            CONSTRAINT [DF_SETUPCR_SameBankWaiver] DEFAULT ((0)) NULL,
    [StudentLoanWaiver]           INT            CONSTRAINT [DF_SETUPCR_StudentLoanWaiver] DEFAULT ((0)) NULL,
    [DifficultCreditorWaiver]     INT            CONSTRAINT [DF_SETUPCR_DifficultCreditorWaiver] DEFAULT ((0)) NULL,
    [CRREFERENCE]                 NVARCHAR (50)  NULL,
    [CRWITHDRAWLREASON]           NVARCHAR (50)  NULL,
    [CRORGMETACR]                 NVARCHAR (50)  NULL,
    [CRORGACCTNO]                 NVARCHAR (50)  NULL,
    [UwCrCheck]                   INT            NULL,
    [CLGCRID]                     NVARCHAR (150) NULL,
    [ACCOUNTHOLDER]               NVARCHAR (50)  NULL,
    [ACCOUNTTYPE]                 NVARCHAR (50)  NULL,
    [BALANCEDATE]                 SMALLDATETIME  NULL,
    [DebtType]                    VARCHAR (100)  NULL,
    [ECOA]                        VARCHAR (100)  NULL,
    [IsEnrolled]                  BIT            DEFAULT ((1)) NOT NULL,
    [AffiliateOriginalCreditorId] VARCHAR (200)  NULL,
    [AffiliateCurrentCreditorId]  VARCHAR (200)  NULL,
    [CRSOLDate]                   DATE           NULL,
    CONSTRAINT [PK_SETUPCR] PRIMARY KEY CLUSTERED ([SUCRID] ASC)
);






GO
CREATE TRIGGER trgAuditSetupCr
ON dbo.setupcr
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @ClientIPAddress NVARCHAR(45);

    -- Get the client IP address
    SELECT @ClientIPAddress = client_net_address
    FROM sys.dm_exec_connections 
    WHERE session_id = @@SPID;

    -- Insert into audit table if CRNM is null
    INSERT INTO dbo.AuditSetupCR
    (
        LoginName, SUCRID, UserName, HostName, ApplicationName, SessionID, 
        ClientIPAddress, InsertedDate, SystemUser
    )
    SELECT 
        SUSER_SNAME() AS LoginName,          -- SQL Server login name
        i.SUCRID,
        USER_NAME() AS UserName,             -- Database user name
        HOST_NAME() AS HostName,             -- Machine name
        PROGRAM_NAME() AS ApplicationName,   -- Name of the application
        @@SPID AS SessionID,                 -- Session ID
        @ClientIPAddress AS ClientIPAddress, -- Client IP address
        GETDATE() AS InsertedDate,           -- Capturing the inserted date/time
        SYSTEM_USER AS SystemUser            -- System user under which SQL Server is running
    FROM 
        INSERTED i
    WHERE 
        i.CRNM IS NULL;                      -- Checking if CRNM is NULL
END
GO
DISABLE TRIGGER [dbo].[trgAuditSetupCr]
    ON [dbo].[SETUPCR];

