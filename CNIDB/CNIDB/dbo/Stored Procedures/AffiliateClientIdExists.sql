CREATE PROCEDURE [dbo].[AffiliateClientIdExists]
    @AffiliateClientId VARCHAR(100)  
AS  
BEGIN  
    DECLARE @doesClientExist BIT = 0;  
      
    IF EXISTS (SELECT 1 FROM setupclt   
               WHERE ncaid = @AffiliateClientId  
               AND LDIMP = 0)  
    BEGIN  
        SET @doesClientExist = 1;  
    END  
      
    SELECT @doesClientExist AS IsExist;  
END