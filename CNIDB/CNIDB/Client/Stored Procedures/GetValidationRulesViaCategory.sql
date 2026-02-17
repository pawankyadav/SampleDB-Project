CREATE Procedure [Client].[GetValidationRulesViaCategory]    
(    
 @CategoryId INT    
)    
AS    
BEGIN    
 Select * From ValidationRule Where CategoryId = @CategoryId And IsActive = 1;    
END