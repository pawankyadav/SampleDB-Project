CREATE PROCEDURE dbo.DeleteCreditorMapping  
 @MappingId INT = 0  
AS  
BEGIN  
 UPDATE AffCreditorMapping SET IsActive = 0 WHERE Id = @MappingId  
END