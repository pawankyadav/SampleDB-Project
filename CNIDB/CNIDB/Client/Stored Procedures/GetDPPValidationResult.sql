CREATE Procedure [client].[GetDPPValidationResult]      
(      
 @DPPId NVARCHAR(255)       
)      
AS      
BEGIN      
 Select ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS #,      
  vRule.RuleName, vRes.ActualValue      
  ,vRes.ErrorMessage,vRes.CreatedAt      
 From dbo.ValidationResult vRes      
 Inner Join dbo.ValidationRule vRule on vRule.RuleId = vRes.RuleId      
 Where vRes.DPPAffiliateClientId = @DPPId      
 Order by vRes.ResultId Desc    
END