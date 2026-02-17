CREATE procedure [dbo].[GetAtlasCreditors]  
AS    
BEGIN    
 SELECT Id AS CreditorId, Name AS CreditorName From [10.3.77.15].[GravityDB].[loan].[Lender]   
 WHERE DebtTypeId NOT IN (2,4,5,6,8,10,11,12,13) order by id desc    
END