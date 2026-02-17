CREATE TABLE [dbo].[LeadManagement_ClientEnrollment] (
    [ClientEnrollmentId]        BIGINT          IDENTITY (1, 1) NOT NULL,
    [LeadId]                    BIGINT          NOT NULL,
    [LegacySupId]               INT             NULL,
    [EnrollmentDate]            DATE            NOT NULL,
    [ProgramName]               NVARCHAR (100)  NULL,
    [PlanName]                  NVARCHAR (100)  NULL,
    [PaymentFrequency]          NVARCHAR (50)   NULL,
    [MonthlyProgramPayment]     DECIMAL (18, 2) CONSTRAINT [DF_LeadManagement_ClientEnrollment_MonthlyProgramPayment] DEFAULT ((0)) NOT NULL,
    [EnrollmentFeeAmount]       DECIMAL (18, 2) CONSTRAINT [DF_LeadManagement_ClientEnrollment_EnrollmentFeeAmount] DEFAULT ((0)) NOT NULL,
    [SetupFeeAmount]            DECIMAL (18, 2) CONSTRAINT [DF_LeadManagement_ClientEnrollment_SetupFeeAmount] DEFAULT ((0)) NOT NULL,
    [EnrollmentStatus]          NVARCHAR (50)   CONSTRAINT [DF_LeadManagement_ClientEnrollment_EnrollmentStatus] DEFAULT (N'Active') NOT NULL,
    [SubmittedBy]               NVARCHAR (256)  NULL,
    [CreatedAtUtc]              DATETIME2 (0)   CONSTRAINT [DF_LeadManagement_ClientEnrollment_CreatedAtUtc] DEFAULT (SYSUTCDATETIME()) NOT NULL,
    [UpdatedAtUtc]              DATETIME2 (0)   CONSTRAINT [DF_LeadManagement_ClientEnrollment_UpdatedAtUtc] DEFAULT (SYSUTCDATETIME()) NOT NULL,
    CONSTRAINT [PK_LeadManagement_ClientEnrollment] PRIMARY KEY CLUSTERED ([ClientEnrollmentId] ASC),
    CONSTRAINT [FK_LeadManagement_ClientEnrollment_Lead] FOREIGN KEY ([LeadId]) REFERENCES [dbo].[LeadManagement_Lead] ([LeadId]),
    CONSTRAINT [CK_LeadManagement_ClientEnrollment_EnrollmentStatus] CHECK ([EnrollmentStatus] IN (N'Active', N'Paused', N'Completed', N'Cancelled')),
    CONSTRAINT [UQ_LeadManagement_ClientEnrollment_LeadId] UNIQUE NONCLUSTERED ([LeadId] ASC)
);
GO

CREATE NONCLUSTERED INDEX [IX_LeadManagement_ClientEnrollment_StatusDate]
    ON [dbo].[LeadManagement_ClientEnrollment]([EnrollmentStatus] ASC, [EnrollmentDate] ASC);
