CREATE TABLE [dbo].[SETUPCLT] (
    [SUPID]                    INT             IDENTITY (1, 1) NOT FOR REPLICATION NOT NULL,
    [CLTID]                    INT             NULL,
    [NCDEID]                   INT             NULL,
    [FNAME]                    NVARCHAR (50)   NULL,
    [LNAME]                    NVARCHAR (50)   NULL,
    [ADDR]                     NVARCHAR (50)   NULL,
    [CITY]                     NVARCHAR (50)   NULL,
    [STATE]                    NVARCHAR (2)    NULL,
    [ZIP]                      NVARCHAR (12)   NULL,
    [COFNME]                   NVARCHAR (50)   NULL,
    [COLNME]                   NVARCHAR (50)   NULL,
    [HMEPH]                    NVARCHAR (20)   NULL,
    [WKPH]                     NVARCHAR (20)   NULL,
    [FAX]                      NVARCHAR (20)   NULL,
    [EMAIL]                    NVARCHAR (50)   NULL,
    [BNK]                      NVARCHAR (50)   NULL,
    [CKACCTNO]                 NVARCHAR (50)   NULL,
    [CKRTENO]                  NVARCHAR (50)   NULL,
    [BNKTYP]                   NVARCHAR (50)   NULL,
    [DRTYP]                    NVARCHAR (50)   NULL,
    [DTELDREC]                 SMALLDATETIME   NULL,
    [DRAMT]                    MONEY           CONSTRAINT [DF_SETUPCLT_DRAMT] DEFAULT ((0)) NULL,
    [ENROLFEE]                 MONEY           CONSTRAINT [DF_SETUPCLT_ENROLFEE] DEFAULT ((0)) NULL,
    [CLTSSI]                   NVARCHAR (15)   NULL,
    [COCLTSSI]                 NVARCHAR (15)   NULL,
    [SETUPFEE]                 MONEY           CONSTRAINT [DF_SETUPCLT_SETUPFEE] DEFAULT ((0)) NULL,
    [SUFDTE]                   SMALLDATETIME   NULL,
    [PD1ST]                    SMALLDATETIME   NULL,
    [PD1EN]                    SMALLDATETIME   NULL,
    [PD1AD]                    MONEY           CONSTRAINT [DF_SETUPCLT_PD1AD] DEFAULT ((0)) NULL,
    [PD2ST]                    SMALLDATETIME   NULL,
    [PD2EN]                    SMALLDATETIME   NULL,
    [PD2AD]                    MONEY           CONSTRAINT [DF_SETUPCLT_PD2AD] DEFAULT ((0)) NULL,
    [PD3ST]                    SMALLDATETIME   NULL,
    [PD3EN]                    SMALLDATETIME   NULL,
    [PD3AD]                    MONEY           CONSTRAINT [DF_SETUPCLT_PD3AD] DEFAULT ((0)) NULL,
    [PRGREAS]                  NVARCHAR (150)  NULL,
    [MONETPAY]                 MONEY           CONSTRAINT [DF_SETUPCLT_MONETPAY] DEFAULT ((0)) NULL,
    [FIXEDINC]                 NVARCHAR (25)   NULL,
    [SSIPAY]                   NVARCHAR (25)   NULL,
    [DISABPAY]                 NVARCHAR (25)   NULL,
    [OWNHME]                   NVARCHAR (25)   NULL,
    [HMEVAL]                   MONEY           CONSTRAINT [DF_SETUPCLT_HMEVAL] DEFAULT ((0)) NULL,
    [HMEOWE]                   MONEY           CONSTRAINT [DF_SETUPCLT_HMEOWE] DEFAULT ((0)) NULL,
    [NOTES]                    VARCHAR (MAX)   NULL,
    [STDTE]                    SMALLDATETIME   NULL,
    [DRDTED]                   NVARCHAR (2)    NULL,
    [COMP]                     NVARCHAR (50)   NULL,
    [PNOTE]                    NVARCHAR (MAX)  NULL,
    [INOTE]                    NVARCHAR (MAX)  NULL,
    [MONS]                     INT             CONSTRAINT [DF_SETUPCLT_MONS] DEFAULT ((0)) NULL,
    [FDRID]                    NVARCHAR (50)   NULL,
    [LDIMP]                    INT             CONSTRAINT [DF_SETUPCLT_LDIMP] DEFAULT ((0)) NOT NULL,
    [PWKDONE]                  INT             CONSTRAINT [DF_SETUPCLT_PWKDONE] DEFAULT ((0)) NULL,
    [RESBNK]                   NVARCHAR (50)   NULL,
    [APPREP]                   NVARCHAR (50)   NULL,
    [FEEP]                     FLOAT (53)      CONSTRAINT [DF_SETUPCLT_FEEP] DEFAULT ((0)) NULL,
    [DOB]                      SMALLDATETIME   NULL,
    [HARDSHIP]                 NVARCHAR (2500) NULL,
    [CODOB]                    SMALLDATETIME   NULL,
    [NODR]                     INT             CONSTRAINT [DF_SETUPCLT_NODR] DEFAULT ((0)) NULL,
    [SPAMT1]                   MONEY           CONSTRAINT [DF_SETUPCLT_SPAMT1] DEFAULT ((0)) NULL,
    [SPAMT2]                   MONEY           CONSTRAINT [DF_SETUPCLT_SPAMT2] DEFAULT ((0)) NULL,
    [SPDRDAY1]                 NCHAR (2)       NULL,
    [SPDRDAY2]                 NCHAR (2)       NULL,
    [HOLDDATE]                 SMALLDATETIME   NULL,
    [ADDSVCFEE]                MONEY           CONSTRAINT [DF_SETUPCLT_ADDSVCFEE] DEFAULT ((0)) NULL,
    [ADDFEERATE]               FLOAT (53)      CONSTRAINT [DF_SETUPCLT_ADDFEERATE] DEFAULT ((0)) NULL,
    [ADDSVCFEEMO]              NVARCHAR (10)   NULL,
    [ADDSVCAVGFEEMO]           MONEY           CONSTRAINT [DF_SETUPCLT_ADDSVCAVGFEEMO] DEFAULT ((0)) NULL,
    [INCOME]                   MONEY           CONSTRAINT [DF_SETUPCLT_INCOME] DEFAULT ((0)) NULL,
    [OTHERINC]                 MONEY           CONSTRAINT [DF_SETUPCLT_OTHERINC] DEFAULT ((0)) NULL,
    [HOUSING]                  MONEY           CONSTRAINT [DF_SETUPCLT_HOUSING] DEFAULT ((0)) NULL,
    [CAR]                      MONEY           CONSTRAINT [DF_SETUPCLT_CAR] DEFAULT ((0)) NULL,
    [INSURANCE]                MONEY           CONSTRAINT [DF_SETUPCLT_INSURANCE] DEFAULT ((0)) NULL,
    [UTILITIES]                MONEY           CONSTRAINT [DF_SETUPCLT_UTILITIES] DEFAULT ((0)) NULL,
    [LIVGEXP]                  MONEY           CONSTRAINT [DF_SETUPCLT_LIVGEXP] DEFAULT ((0)) NULL,
    [GASEXP]                   MONEY           CONSTRAINT [DF_SETUPCLT_GASEXP] DEFAULT ((0)) NULL,
    [CCARE]                    MONEY           CONSTRAINT [DF_SETUPCLT_CCARE] DEFAULT ((0)) NULL,
    [ALIMONY]                  MONEY           CONSTRAINT [DF_SETUPCLT_ALIMONY] DEFAULT ((0)) NULL,
    [PHINTEXP]                 MONEY           CONSTRAINT [DF_SETUPCLT_PHINTEXP] DEFAULT ((0)) NULL,
    [HEALTHEXP]                MONEY           CONSTRAINT [DF_SETUPCLT_HEALTHEXP] DEFAULT ((0)) NULL,
    [CLOTHEXP]                 MONEY           CONSTRAINT [DF_SETUPCLT_CLOTHEXP] DEFAULT ((0)) NULL,
    [DONATIONS]                MONEY           CONSTRAINT [DF_SETUPCLT_DONATIONS] DEFAULT ((0)) NULL,
    [EDUEXP]                   MONEY           CONSTRAINT [DF_SETUPCLT_EDUEXP] DEFAULT ((0)) NULL,
    [OTHEREXP]                 MONEY           CONSTRAINT [DF_SETUPCLT_OTHEREXP] DEFAULT ((0)) NULL,
    [BKFILEYR]                 VARCHAR (20)    NULL,
    [BKDISCYR]                 VARCHAR (20)    NULL,
    [BKTYPE]                   VARCHAR (20)    NULL,
    [MONLATE]                  INT             CONSTRAINT [DF_SETUPCLT_MONLATE] DEFAULT ((0)) NULL,
    [FILEBK]                   VARCHAR (20)    NULL,
    [AGT]                      INT             CONSTRAINT [DF_SETUPCLT_AGT] DEFAULT ((0)) NULL,
    [AGTNM]                    VARCHAR (50)    NULL,
    [FDREM1]                   VARCHAR (50)    NULL,
    [FDREM2]                   VARCHAR (50)    NULL,
    [INITDBT]                  SMALLDATETIME   NULL,
    [INITDBT2]                 SMALLDATETIME   NULL,
    [INITDBT2AMT]              MONEY           NULL,
    [GBID]                     VARCHAR (50)    NULL,
    [WELCATMPT]                INT             CONSTRAINT [DF_SETUPCLT_WELCATMPT] DEFAULT ((0)) NULL,
    [CANCEL]                   SMALLDATETIME   NULL,
    [ACQDTE]                   SMALLDATETIME   NULL,
    [CANREAS]                  VARCHAR (50)    NULL,
    [LANGUAGE]                 VARCHAR (50)    NULL,
    [NCAID]                    VARCHAR (100)   NULL,
    [hphext]                   VARCHAR (20)    NULL,
    [wkphext]                  VARCHAR (20)    NULL,
    [faxext]                   VARCHAR (20)    NULL,
    [textph]                   VARCHAR (20)    NULL,
    [textcry]                  VARCHAR (20)    NULL,
    [Consent]                  INT             NULL,
    [CCell]                    INT             NULL,
    [CLandline]                INT             NULL,
    [CText]                    INT             NULL,
    [CEmail]                   INT             NULL,
    [CPost]                    INT             NULL,
    [COther]                   INT             NULL,
    [COtherT]                  VARCHAR (50)    NULL,
    [PADDR]                    VARCHAR (50)    NULL,
    [PCITY]                    VARCHAR (50)    NULL,
    [PSTATE]                   VARCHAR (2)     NULL,
    [PZIP]                     VARCHAR (12)    NULL,
    [EmploymentWaiver]         INT             CONSTRAINT [DF_SETUPCLT_EmploymentWaiver] DEFAULT ((0)) NULL,
    [AmountLessWaiver]         INT             CONSTRAINT [DF_SETUPCLT_AmountLessWaiver] DEFAULT ((0)) NULL,
    [LegalDisclaimer]          INT             CONSTRAINT [DF_SETUPCLT_LegalDisclaimer] DEFAULT ((0)) NULL,
    [SingleAccountWaiver]      INT             CONSTRAINT [DF_SETUPCLT_SingleAccountWaiver] DEFAULT ((0)) NULL,
    [ThirdParty]               VARCHAR (50)    NULL,
    [DifficultCreditorWaiver]  INT             CONSTRAINT [DF_SETUPCLT_DifficultCreditorWaiver] DEFAULT ((0)) NULL,
    [CSSID]                    INT             NULL,
    [ATLASID]                  INT             NULL,
    [CampaignID]               VARCHAR (100)   NULL,
    [sSERIES]                  VARCHAR (100)   NULL,
    [sUTMTarget]               VARCHAR (100)   NULL,
    [sUTMMedium]               VARCHAR (100)   NULL,
    [sUTMCampaign]             VARCHAR (100)   NULL,
    [sUTMSource]               VARCHAR (100)   NULL,
    [sUTMContent]              VARCHAR (100)   NULL,
    [sReferredBy]              VARCHAR (100)   NULL,
    [sReferredByEmail]         VARCHAR (100)   NULL,
    [MiddleName]               VARCHAR (50)    NULL,
    [CoMiddleName]             VARCHAR (50)    NULL,
    [MaidenName]               VARCHAR (50)    NULL,
    [CoMaidenName]             VARCHAR (50)    NULL,
    [CoEmail]                  VARCHAR (50)    NULL,
    [AffiliateGroup]           VARCHAR (100)   NULL,
    [AffiliateGroupName]       VARCHAR (100)   NULL,
    [AssignedCompany]          VARCHAR (100)   NULL,
    [PlanName]                 VARCHAR (100)   NULL,
    [UpdatedDate]              SMALLDATETIME   NULL,
    [VantageScore]             VARCHAR (200)   NULL,
    [DPPContactTriggered]      BIT             NULL,
    [AffiliateClientMetaInfo]  VARCHAR (100)   NULL,
    [FirstPayDay]              VARCHAR (50)    DEFAULT (NULL) NULL,
    [SecondPayDay]             VARCHAR (50)    DEFAULT (NULL) NULL,
    [PayFrequency]             VARCHAR (50)    DEFAULT (NULL) NULL,
    [sDRTYP]                   VARCHAR (50)    NULL,
    [PushToCLGTriggered]       BIT             NULL,
    [HigbeeStatus]             VARCHAR (50)    NULL,
    [IsCreditorMappingDone]    BIT             CONSTRAINT [DF_IsCreditorMappingDone_DefaultValue] DEFAULT ((0)) NOT NULL,
    [Comment]                  VARCHAR (MAX)   NULL,
    [MPE]                      BIT             DEFAULT ((1)) NOT NULL,
    [SalesAffiliateCoClientId] VARCHAR (100)   NULL,
    [SubmittedBy]              NVARCHAR (MAX)  NULL,
    [FrozenCredit]             BIT             NULL,
    [ThirdPartyFName]          VARCHAR (100)   NULL,
    [ThirdPartyLName]          VARCHAR (100)   NULL,
    [ThirdPartyPhone]          VARCHAR (100)   NULL,
    [ThirdPartyEmail]          VARCHAR (100)   NULL,
    [ThirdPartyType]           VARCHAR (100)   NULL,
    [IsDPPDocumentsProcessed]  BIT             NULL,
    [DocProcessedCnt]          INT             DEFAULT ((0)) NULL,
    CONSTRAINT [PK_SETUPCLT] PRIMARY KEY CLUSTERED ([SUPID] ASC)
);






GO

CREATE TRIGGER trg_AfterDelete_Setupclt
ON setupclt
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO setupcltAudit (
        AuditDateTime, 
        LoggedInUser,
        SUPID, CLTID, NCDEID, FNAME, LNAME, ADDR, CITY, STATE, ZIP, COFNME, COLNME,
        HMEPH, WKPH, FAX, EMAIL, BNK, CKACCTNO, CKRTENO, BNKTYP, DRTYP, DTELDREC, DRAMT,
        ENROLFEE, CLTSSI, COCLTSSI, SETUPFEE, SUFDTE, PD1ST, PD1EN, PD1AD, PD2ST, PD2EN,
        PD2AD, PD3ST, PD3EN, PD3AD, PRGREAS, MONETPAY, FIXEDINC, SSIPAY, DISABPAY, OWNHME,
        HMEVAL, HMEOWE, NOTES, STDTE, DRDTED, COMP, PNOTE, INOTE, MONS, FDRID, LDIMP,
        PWKDONE, RESBNK, APPREP, FEEP, DOB, HARDSHIP, CODOB, NODR, SPAMT1, SPAMT2,
        SPDRDAY1, SPDRDAY2, HOLDDATE, ADDSVCFEE, ADDFEERATE, ADDSVCFEEMO, ADDSVCAVGFEEMO,
        INCOME, OTHERINC, HOUSING, CAR, INSURANCE, UTILITIES, LIVGEXP, GASEXP, CCARE,
        ALIMONY, PHINTEXP, HEALTHEXP, CLOTHEXP, DONATIONS, EDUEXP, OTHEREXP, BKFILEYR,
        BKDISCYR, BKTYPE, MONLATE, FILEBK, AGT, AGTNM, FDREM1, FDREM2, INITDBT,
        INITDBT2, INITDBT2AMT, GBID, WELCATMPT, CANCEL, ACQDTE, CANREAS, LANGUAGE, NCAID,
        hphext, wkphext, faxext, textph, textcry, Consent, CCell, CLandline, CText,
        CEmail, CPost, COther, COtherT, PADDR, PCITY, PSTATE, PZIP, EmploymentWaiver,
        AmountLessWaiver, LegalDisclaimer, SingleAccountWaiver, ThirdParty, DifficultCreditorWaiver,
        CSSID, ATLASID, CampaignID, sSERIES, sUTMTarget, sUTMMedium, sUTMCampaign,
        sUTMSource, sUTMContent, sReferredBy, sReferredByEmail, MiddleName, CoMiddleName,
        MaidenName, CoMaidenName, CoEmail, AffiliateGroup, AffiliateGroupName,
        AssignedCompany, PlanName, UpdatedDate, VantageScore, DPPContactTriggered, AffiliateClientMetaInfo,
        FirstPayDay, SecondPayDay, PayFrequency, sDRTYP
    )
    SELECT 
        GETDATE(),
        SYSTEM_USER,
        SUPID, CLTID, NCDEID, FNAME, LNAME, ADDR, CITY, STATE, ZIP, COFNME, COLNME,
        HMEPH, WKPH, FAX, EMAIL, BNK, CKACCTNO, CKRTENO, BNKTYP, DRTYP, DTELDREC, DRAMT,
        ENROLFEE, CLTSSI, COCLTSSI, SETUPFEE, SUFDTE, PD1ST, PD1EN, PD1AD, PD2ST, PD2EN,
        PD2AD, PD3ST, PD3EN, PD3AD, PRGREAS, MONETPAY, FIXEDINC, SSIPAY, DISABPAY, OWNHME,
        HMEVAL, HMEOWE, NOTES, STDTE, DRDTED, COMP, PNOTE, INOTE, MONS, FDRID, LDIMP,
        PWKDONE, RESBNK, APPREP, FEEP, DOB, HARDSHIP, CODOB, NODR, SPAMT1, SPAMT2,
        SPDRDAY1, SPDRDAY2, HOLDDATE, ADDSVCFEE, ADDFEERATE, ADDSVCFEEMO, ADDSVCAVGFEEMO,
        INCOME, OTHERINC, HOUSING, CAR, INSURANCE, UTILITIES, LIVGEXP, GASEXP, CCARE,
        ALIMONY, PHINTEXP, HEALTHEXP, CLOTHEXP, DONATIONS, EDUEXP, OTHEREXP, BKFILEYR,
        BKDISCYR, BKTYPE, MONLATE, FILEBK, AGT, AGTNM, FDREM1, FDREM2, INITDBT,
        INITDBT2, INITDBT2AMT, GBID, WELCATMPT, CANCEL, ACQDTE, CANREAS, LANGUAGE, NCAID,
        hphext, wkphext, faxext, textph, textcry, Consent, CCell, CLandline, CText,
        CEmail, CPost, COther, COtherT, PADDR, PCITY, PSTATE, PZIP, EmploymentWaiver,
        AmountLessWaiver, LegalDisclaimer, SingleAccountWaiver, ThirdParty, DifficultCreditorWaiver,
        CSSID, ATLASID, CampaignID, sSERIES, sUTMTarget, sUTMMedium, sUTMCampaign,
        sUTMSource, sUTMContent, sReferredBy, sReferredByEmail, MiddleName, CoMiddleName,
        MaidenName, CoMaidenName, CoEmail, AffiliateGroup, AffiliateGroupName,
        AssignedCompany, PlanName, UpdatedDate, VantageScore, DPPContactTriggered, AffiliateClientMetaInfo,
        FirstPayDay, SecondPayDay, PayFrequency, sDRTYP
    FROM DELETED;
END;



GO
GRANT UPDATE
    ON OBJECT::[dbo].[SETUPCLT] TO [PIFFF\Domain Users]
    AS [dbo];



GO
GRANT SELECT
    ON OBJECT::[dbo].[SETUPCLT] TO [PIFFF\Domain Users]
    AS [dbo];



GO
GRANT INSERT
    ON OBJECT::[dbo].[SETUPCLT] TO [PIFFF\Domain Users]
    AS [dbo];



GO
GRANT DELETE
    ON OBJECT::[dbo].[SETUPCLT] TO [PIFFF\Domain Users]
    AS [dbo];

