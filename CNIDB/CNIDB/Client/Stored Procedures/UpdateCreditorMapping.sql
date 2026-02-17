CREATE PROCEDURE [Client].[UpdateCreditorMapping]      
    @SetupId  INT = 80694,      
    @SourceId INT = 1      
AS      
BEGIN      
    SET NOCOUNT ON;      
      
    /*=================================================================      
       1.  Temp-table to hold all mappings      
    =================================================================*/      
    CREATE TABLE #CreditorMappings      
    (      
        UWDebtId     INT,      
        CreditorType NVARCHAR(50),      
        CrcId        INT,      
        AffLenderId  VARCHAR(200),      
        AtlasMetaId  INT,      
        LenderName   NVARCHAR(255)      
    );      
      
    /*---------------------------------------------------------------      
        1-A  ORIGINAL  (fallback → Current when Original is blank)      
    ---------------------------------------------------------------*/      
    INSERT INTO #CreditorMappings      
        (UWDebtId, CreditorType, CrcId, AffLenderId, AtlasMetaId, LenderName)      
    SELECT  C.Sucrid,      
            'AffiliateOriginalCreditorId',      
            C.CrcId,      
            -- pick Original; if blank, take Current      
            CASE       
                WHEN ISNULL(C.AffiliateOriginalCreditorId, '') = ''       
                     THEN C.AffiliateCurrentCreditorId       
                ELSE  C.AffiliateOriginalCreditorId       
            END                                                  AS AffLenderId,      
            L.Id,      
            L.Name      
    FROM    SETUPCR                         AS C      
    JOIN    AffCreditorMapping              AS M      
           ON M.AffLenderId =      
                  CASE       
                      WHEN ISNULL(C.AffiliateOriginalCreditorId, '') = ''       
                           THEN C.AffiliateCurrentCreditorId       
                      ELSE  C.AffiliateOriginalCreditorId       
                  END      
          AND M.AffiliateSourceId = @SourceId      
    JOIN    [10.3.77.15].[GravityDB].[Loan].[Lender]     AS L ON L.Id = M.AtlasMetaId      
    WHERE   C.CrcId             = @SetupId      
      AND   ISNULL(C.CRORGMETACR, '') = ''          -- update only if empty      
      AND   L.DebtTypeId NOT IN (2,4,5,6,8,10,11,12,13)
	  AND M.IsActive = 1;    
      
    /*---------------------------------------------------------------      
        1-B  CURRENT  (fallback → Original when Current is blank)      
    ---------------------------------------------------------------*/      
    INSERT INTO #CreditorMappings      
        (UWDebtId, CreditorType, CrcId, AffLenderId, AtlasMetaId, LenderName)      
    SELECT  C.Sucrid,      
            'AffiliateCurrentCreditorId',      
            C.CrcId,      
            -- pick Current; if blank, take Original      
            CASE       
                WHEN ISNULL(C.AffiliateCurrentCreditorId, '') = ''       
                     THEN C.AffiliateOriginalCreditorId       
                ELSE  C.AffiliateCurrentCreditorId       
            END                                                  AS AffLenderId,      
            L.Id,      
            L.Name      
    FROM    SETUPCR                         AS C      
    JOIN    AffCreditorMapping              AS M      
           ON M.AffLenderId =      
                  CASE       
                      WHEN ISNULL(C.AffiliateCurrentCreditorId, '') = ''       
                           THEN C.AffiliateOriginalCreditorId       
                      ELSE  C.AffiliateCurrentCreditorId       
                  END      
          AND M.AffiliateSourceId = @SourceId      
    JOIN    [10.3.77.15].[GravityDB].[Loan].[Lender]     AS L ON L.Id = M.AtlasMetaId      
    WHERE   C.CrcId         = @SetupId      
      AND   ISNULL(C.CRCY, '') = ''                    -- update only if empty      
      AND   L.DebtTypeId NOT IN (2,4,5,6,8,10,11,12,13)
	  AND M.IsActive = 1;    
      
    /*=================================================================      
       2.  Update SETUPCR from our temp-table      
    =================================================================*/      
    UPDATE C      
    SET    C.CRORGMETACR = M.AtlasMetaId,      
           C.ORCR        = M.LenderName      
    FROM   SETUPCR               AS C      
    JOIN   #CreditorMappings     AS M      
           ON M.CreditorType = 'AffiliateOriginalCreditorId'      
          AND C.Sucrid       = M.UWDebtId;      
      
    UPDATE C      
    SET  C.CRCY = M.AtlasMetaId,      
           C.CRNM = M.LenderName      
    FROM   SETUPCR               AS C      
    JOIN   #CreditorMappings     AS M      
           ON M.CreditorType = 'AffiliateCurrentCreditorId'      
          AND C.Sucrid       = M.UWDebtId;      
      
    /*=================================================================      
       3.  Persist JSON log (only if we inserted anything)      
    =================================================================*/      
    DECLARE @Json NVARCHAR(MAX);      
      
    SELECT @Json =      
    (      
        SELECT  UWDebtId,      
                CreditorType,      
                AffLenderId,      
                AtlasMetaId,      
                LenderName      
        FROM    #CreditorMappings      
        FOR JSON PATH, ROOT('CreditorMappings'), INCLUDE_NULL_VALUES      
    );      
      
    IF (@Json IS NOT NULL AND LEN(@Json) > 2)      
    BEGIN      
        INSERT INTO dbo.DataChangeLog (EntityId, EntityType, DataLog)      
        VALUES (@SetupId, 'SetupCR', @Json);      
    END      
      
    DROP TABLE #CreditorMappings;      
END;