CREATE Procedure [client].[GetDPPValidationResultByContactJsonDetailId]      
(      
 @DPPAffiliateClientId NVARCHAR(255)       
)      
AS      
BEGIN      
 Select ROW_NUMBER() OVER (ORDER BY (SELECT 1)) AS #,      
  vRule.RuleName,vRule.RuleExpression      
  ,vRes.FailedColumn,vRes.ActualValue      
  ,vRes.ErrorMessage,vRes.CreatedAt      
 From dbo.ValidationResult vRes      
 Inner Join dbo.ValidationRule vRule on vRule.RuleId = vRes.RuleId      
 Where vRes.DPPContactJsonDetailId = @DPPAffiliateClientId      
 Order by vRes.ResultId Desc    
END