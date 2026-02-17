CREATE PROCEDURE [Client].[GetSalesAffiliateId]  
 @ClientId INT = 0  
AS  
BEGIN  
 SELECT NCAID AS SalesAffiliateClientId   
 FROM SETUPCLT   
 WHERE SUPID = @ClientId  
END  