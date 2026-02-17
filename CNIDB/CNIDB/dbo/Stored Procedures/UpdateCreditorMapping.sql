CREATE PROCEDURE [dbo].[UpdateCreditorMapping]    
    @MappingId INT = 0,    
    @AtlasCreditorId INT = 0,    
    @AtlasCreditorName VARCHAR(200)  ,  
 @AffSourceId INT,  
 @AffCreditorId VARCHAR(200),  
 @AffCreditorName VARCHAR(200)  
AS    
BEGIN    
    UPDATE dbo.AffCreditorMapping    
    SET     
  AffiliateSourceId = @AffSourceId,  
        AtlasCreditorName = @AtlasCreditorName,  
        AtlasMetaId = @AtlasCreditorId,  
  @AffCreditorId = @AffCreditorId,  
  @AffCreditorName = @AffCreditorName  
    WHERE     
        Id = @MappingId;    
END