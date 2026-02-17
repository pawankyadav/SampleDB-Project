CREATE PROCEDURE [dbo].[MigrateLegacySetupToLeadManagement]
AS
BEGIN
    SET NOCOUNT ON;

    ;WITH SourceLead AS (
        SELECT
            sc.SUPID,
            sc.CSSID,
            sc.ATLASID,
            COALESCE(NULLIF(LTRIM(RTRIM(sc.FNAME)), ''), N'Unknown') AS FirstName,
            NULLIF(LTRIM(RTRIM(sc.MiddleName)), '') AS MiddleName,
            COALESCE(NULLIF(LTRIM(RTRIM(sc.LNAME)), ''), N'Unknown') AS LastName,
            NULLIF(LTRIM(RTRIM(sc.EMAIL)), '') AS Email,
            NULLIF(LTRIM(RTRIM(sc.HMEPH)), '') AS PrimaryPhone,
            NULLIF(LTRIM(RTRIM(sc.WKPH)), '') AS SecondaryPhone,
            NULLIF(LTRIM(RTRIM(sc.ADDR)), '') AS AddressLine1,
            NULLIF(LTRIM(RTRIM(sc.CITY)), '') AS City,
            NULLIF(LTRIM(RTRIM(sc.STATE)), '') AS StateCode,
            NULLIF(LTRIM(RTRIM(sc.ZIP)), '') AS PostalCode,
            NULLIF(LTRIM(RTRIM(sc.AffiliateGroupName)), '') AS AffiliateSource,
            NULLIF(LTRIM(RTRIM(sc.CampaignID)), '') AS CampaignId,
            CASE WHEN sc.CANCEL = 1 THEN N'Cancelled' ELSE N'New' END AS LeadStatus
        FROM dbo.SETUPCLT AS sc
    )
    INSERT INTO dbo.LeadManagement_Lead
    (
        LegacySupId,
        LegacyCssId,
        LegacyAtlasId,
        FirstName,
        MiddleName,
        LastName,
        Email,
        PrimaryPhone,
        SecondaryPhone,
        AddressLine1,
        City,
        StateCode,
        PostalCode,
        AffiliateSource,
        CampaignId,
        LeadStatus
    )
    SELECT
        sl.SUPID,
        sl.CSSID,
        sl.ATLASID,
        sl.FirstName,
        sl.MiddleName,
        sl.LastName,
        sl.Email,
        sl.PrimaryPhone,
        sl.SecondaryPhone,
        sl.AddressLine1,
        sl.City,
        sl.StateCode,
        sl.PostalCode,
        sl.AffiliateSource,
        sl.CampaignId,
        sl.LeadStatus
    FROM SourceLead AS sl
    WHERE NOT EXISTS (
        SELECT 1
        FROM dbo.LeadManagement_Lead AS l
        WHERE l.LegacySupId = sl.SUPID
    );

    INSERT INTO dbo.LeadManagement_ClientEnrollment
    (
        LeadId,
        LegacySupId,
        EnrollmentDate,
        ProgramName,
        PlanName,
        PaymentFrequency,
        MonthlyProgramPayment,
        EnrollmentFeeAmount,
        SetupFeeAmount,
        EnrollmentStatus,
        SubmittedBy
    )
    SELECT
        l.LeadId,
        sc.SUPID,
        COALESCE(CONVERT(date, sc.ACQDTE), CONVERT(date, SYSUTCDATETIME())),
        NULLIF(LTRIM(RTRIM(sc.AssignedCompany)), ''),
        NULLIF(LTRIM(RTRIM(sc.PlanName)), ''),
        NULLIF(LTRIM(RTRIM(sc.PayFrequency)), ''),
        COALESCE(CONVERT(decimal(18,2), sc.MONETPAY), 0),
        COALESCE(CONVERT(decimal(18,2), sc.ENROLFEE), 0),
        COALESCE(CONVERT(decimal(18,2), sc.SETUPFEE), 0),
        CASE WHEN sc.CANCEL = 1 THEN N'Cancelled' ELSE N'Active' END,
        sc.SubmittedBy
    FROM dbo.SETUPCLT AS sc
    INNER JOIN dbo.LeadManagement_Lead AS l
        ON l.LegacySupId = sc.SUPID
    WHERE sc.ACQDTE IS NOT NULL
      AND NOT EXISTS (
          SELECT 1
          FROM dbo.LeadManagement_ClientEnrollment AS ce
          WHERE ce.LeadId = l.LeadId
      );

    INSERT INTO dbo.LeadManagement_EnrollmentDebt
    (
        ClientEnrollmentId,
        LegacySucrId,
        CreditorName,
        AccountNumber,
        OriginalCreditorName,
        DebtType,
        CurrentBalanceAmount,
        SettlementOfferAmount,
        IsEnrolled
    )
    SELECT
        ce.ClientEnrollmentId,
        cr.SUCRID,
        COALESCE(NULLIF(LTRIM(RTRIM(cr.CRNM)), ''), N'Unknown Creditor'),
        NULLIF(LTRIM(RTRIM(cr.CRACCT)), ''),
        NULLIF(LTRIM(RTRIM(cr.OrCr)), ''),
        NULLIF(LTRIM(RTRIM(cr.DebtType)), ''),
        COALESCE(CONVERT(decimal(18,2), cr.CRBAL), 0),
        COALESCE(CONVERT(decimal(18,2), cr.PROPAMT), 0),
        cr.IsEnrolled
    FROM dbo.SETUPCR AS cr
    INNER JOIN dbo.SETUPCLT AS sc
        ON sc.CLTID = cr.CRCID
    INNER JOIN dbo.LeadManagement_Lead AS l
        ON l.LegacySupId = sc.SUPID
    INNER JOIN dbo.LeadManagement_ClientEnrollment AS ce
        ON ce.LeadId = l.LeadId
    WHERE NOT EXISTS (
        SELECT 1
        FROM dbo.LeadManagement_EnrollmentDebt AS d
        WHERE d.LegacySucrId = cr.SUCRID
    );
END
