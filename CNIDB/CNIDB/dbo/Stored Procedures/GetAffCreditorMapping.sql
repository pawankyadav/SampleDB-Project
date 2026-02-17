CREATE PROCEDURE [dbo].[GetAffCreditorMapping]        
AS        
BEGIN        
    SELECT         
        Id AS MappingId,         
  AffiliateSourceId AS [AffSourceName],    
        AffLenderID AS [AffCreditorId],         
        AffCreditorName,        
        AtlasMetaId AS AtlasCreditorId,         
        AtlasCreditorName         
    FROM dbo.AffCreditorMapping         
    WHERE IsActive = 1  
 and AffiliateSourceId = 1  
 ORDER BY Id Desc        
END