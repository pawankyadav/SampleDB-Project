CREATE TABLE [dbo].[DPPContactJsonDetails] (
    [Id]                    BIGINT                IDENTITY (1, 1) NOT NULL,
    [DPPAffiliateClientId]  BIGINT                NOT NULL,
    [ContactJsonDetails]    NVARCHAR (MAX) SPARSE NULL,
    [DebtJsonDetails]       NVARCHAR (MAX) SPARSE NULL,
    [EnrollmentJsonDetails] NVARCHAR (MAX) SPARSE NULL,
    [BankJsonDetails]       NVARCHAR (2000)       NULL,
    [Message]               NVARCHAR (1000)       NULL,
    [CreatedAt]             DATETIME2 (7)         CONSTRAINT [DF__DPPContac__Creat__15E52B55] DEFAULT ((sysdatetime() AT TIME ZONE 'Eastern Standard Time')) NOT NULL,
    [UpdatedAt]             DATETIME2 (7)         CONSTRAINT [DF__DPPContac__Updat__16D94F8E] DEFAULT ((sysdatetime() AT TIME ZONE 'Eastern Standard Time')) NOT NULL,
    [UserId]                VARCHAR (200)         NOT NULL,
    [IsActive]              BIT                   CONSTRAINT [DF_DPPContactJsonDetails_IsActive] DEFAULT ((1)) NULL,
    [SalesRepName]          VARCHAR (500)         NULL,
    [UserName]              VARCHAR (200)         NULL,
    CONSTRAINT [PK__DPPConta__3214EC074BE77A9D] PRIMARY KEY CLUSTERED ([Id] ASC)
);


GO
CREATE NONCLUSTERED INDEX [IX_DPPContactJsonDetails_DPPAffiliateClientId]
    ON [dbo].[DPPContactJsonDetails]([DPPAffiliateClientId] ASC);

