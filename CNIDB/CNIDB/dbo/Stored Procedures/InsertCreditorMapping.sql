CREATE PROCEDURE [dbo].[InsertCreditorMapping]  
 @AffSourceId INT,  
    @AffCreditorId VARCHAR(200),  
    @AffCreditorName VARCHAR(200),  
    @AtlasCreditorId INT,  
    @AtlasCreditorName VARCHAR(200)  
AS  
BEGIN  
    SET NOCOUNT ON;  
  
    -- Deactivate existing mappings for this affiliate creditor  
    UPDATE dbo.AffCreditorMapping  
    SET IsActive = 0  
    WHERE AffLenderID = @AffCreditorId;  
  
    -- Insert the new active mapping  
    INSERT INTO dbo.AffCreditorMapping (  
  AffiliateSourceId,  
        AffLenderID,  
        AffCreditorName,  
        AtlasMetaId,  
        AtlasCreditorName,  
        IsActive  
    )  
    VALUES (  
  @AffSourceId,  
        @AffCreditorId,  
        @AffCreditorName,  
        @AtlasCreditorId,  
        @AtlasCreditorName,  
        1  
    );  
END