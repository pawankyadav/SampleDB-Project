CREATE PROCEDURE [Client].[InsertClientData]              
    @NCAID VARCHAR(50) = NULL,              
    @DTELDREC SMALLDATETIME = NULL,              
    @PD1ST DATETIME = NULL,              
    @PD1EN DATETIME = NULL,              
    @DRDTED VARCHAR(50) = NULL,              
    @FNAME VARCHAR(100) = NULL,              
    @LNAME VARCHAR(100) = NULL,              
    @CLTSSI VARCHAR(20) = NULL,              
    @COFNME VARCHAR(100) = NULL,              
    @COLNME VARCHAR(100) = NULL,              
    @COCLTSSI VARCHAR(20) = NULL,              
    @DOB DATETIME = NULL,              
    @CODOB DATETIME = NULL,              
    @HMEPH VARCHAR(20) = NULL,              
    @WKPH VARCHAR(20) = NULL,              
    @EMAIL VARCHAR(100) = NULL,              
    @ADDR VARCHAR(200) = NULL,              
    @CITY VARCHAR(100) = NULL,              
    @STATE VARCHAR(50) = NULL,              
    @ZIP VARCHAR(24) = NULL,              
    @BNK VARCHAR(100) = NULL,              
    @CKRTENO VARCHAR(50) = NULL,              
    @CKACCTNO VARCHAR(50) = NULL,              
    @BNKTYP VARCHAR(50) = NULL,              
    @PNOTE VARCHAR(MAX) = NULL,              
    @FDREM2 VARCHAR(100) = NULL,              
    @FDREM1 VARCHAR(100) = NULL,              
    @NOTES VARCHAR(MAX) = NULL,              
    @COMP VARCHAR(100) = NULL,              
    @ACQDTE DATETIME = NULL,              
    @FEEP INT = NULL,              
    @PD1AD MONEY = NULL,              
    @DRAMT MONEY = NULL,              
    @MONS INT = NULL,              
    @RESBNK VARCHAR(100) = NULL,              
    @DRTYP VARCHAR(50) = NULL,              
    @HARDSHIP varchar(max) = NULL,              
    @AGTNM VARCHAR(100) = NULL,              
    @CampaignID VARCHAR(100) = NULL,              
    @sUTMTarget VARCHAR(200) = NULL,              
    @sUTMMedium VARCHAR(200) = NULL,              
    @sUTMCampaign VARCHAR(200) = NULL,              
    @sUTMSource VARCHAR(200) = NULL,              
    @sUTMContent VARCHAR(200) = NULL,              
    @sReferredBy VARCHAR(200) = NULL,              
    @sReferredByEmail VARCHAR(200) = NULL,              
    @PD3ST DATETIME = NULL,              
    @AssignedCompany VARCHAR(100) = NULL,              
    @PlanName VARCHAR(100) = NULL,              
    @sDRTYP VARCHAR(100) = NULL              
AS              
BEGIN              
    SET NOCOUNT ON;              
              
    INSERT INTO SETUPCLT (              
        NCAID, DTELDREC, PD1ST, PD1EN, DRDTED, FNAME, LNAME, CLTSSI, COFNME, COLNME, COCLTSSI,              
        DOB, CODOB, HMEPH, WKPH, EMAIL, ADDR, CITY, STATE, ZIP, BNK, CKRTENO, CKACCTNO, BNKTYP,              
        PNOTE, FDREM2, FDREM1, NOTES, COMP, ACQDTE, FEEP, PD1AD, DRAMT, MONS, RESBNK, DRTYP,              
        HARDSHIP, AGTNM, CampaignID, sUTMTarget, sUTMMedium, sUTMCampaign, sUTMSource, sUTMContent,              
        sReferredBy, sReferredByEmail, PD3ST, AssignedCompany, PlanName, sDRTYP              
    )              
    VALUES (              
        @NCAID, @DTELDREC, @PD1ST, @PD1EN, @DRDTED, @FNAME, @LNAME, @CLTSSI, @COFNME, @COLNME, @COCLTSSI,              
        @DOB, @CODOB, @HMEPH, @WKPH, @EMAIL, @ADDR, @CITY, @STATE, @ZIP, @BNK, @CKRTENO, @CKACCTNO, @BNKTYP,              
        @PNOTE, @FDREM2, @FDREM1, @NOTES, @COMP, @ACQDTE, @FEEP, @PD1AD, @DRAMT, @MONS, @RESBNK, @DRTYP,              
        @HARDSHIP, @AGTNM, @CampaignID, @sUTMTarget, @sUTMMedium, @sUTMCampaign, @sUTMSource, @sUTMContent,              
        @sReferredBy, @sReferredByEmail, @PD3ST, @AssignedCompany, @PlanName, @sDRTYP              
    )              
            
 SELECT TOP 1 SUPID FROM SETUPCLT WHERE NCAID = @NCAID ORDER BY SUPID DESC;          
END