CREATE PROCEDURE dbo.UpsertAffCreditorMappings  
    @Mappings dbo.AffCreditorMappingTVP READONLY  
AS  
BEGIN  
    SET NOCOUNT ON;  
  
    -- Temp table with mapped AffiliateSourceId  
    WITH MappedData AS (  
        SELECT   
            MappingId,  
            CASE   
                WHEN AffSourceName = 'DPP' THEN 1  
                WHEN AffSourceName = 'Creditone' THEN 2  
                WHEN AffSourceName = 'Americor' THEN 3  
                ELSE NULL  
            END AS AffiliateSourceId,  
            AffCreditorId,  
            AffCreditorName,  
            AtlasCreditorId,  
            AtlasCreditorName  
        FROM @Mappings  
    )  
    MERGE dbo.AffCreditorMapping AS Target  
    USING MappedData AS Source  
    ON Target.Id = Source.MappingId  
    WHEN MATCHED THEN  
        UPDATE SET   
            AffiliateSourceId = Source.AffiliateSourceId,  
            AffLenderID = Source.AffCreditorId,  
            AffCreditorName = Source.AffCreditorName,  
            AtlasMetaId = Source.AtlasCreditorId,  
            AtlasCreditorName = Source.AtlasCreditorName,  
            IsActive = 1  
    WHEN NOT MATCHED BY TARGET THEN  
        INSERT (AffiliateSourceId, AffLenderID, AffCreditorName, AtlasMetaId, AtlasCreditorName, IsActive)  
        VALUES (AffiliateSourceId, AffCreditorId, AffCreditorName, AtlasCreditorId, AtlasCreditorName, 1);  
END