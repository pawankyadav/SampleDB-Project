CREATE Procedure [client].[AddDPPValidation]    
(    
 @dtValidationResult AS [dbo].[ValidationResult]  READONLY,  
 @DPPContactJsonDetailId int  
)    
AS    
BEGIN    
 IF((Select count(*) from @dtValidationResult) > 0)    
 BEGIN    
  Insert Into dbo.ValidationResult(RuleId, TargetTable, DPPAffiliateClientId, FailedColumn, ActualValue, ErrorMessage, Severity, CreatedAt, DPPContactJsonDetailId)    
  Select RuleId, TargetTable, DPPAffiliateClientId, FailedColumn, ActualValue, ErrorMessage, Severity    
  , GETDATE(), @DPPContactJsonDetailId FROM @dtValidationResult     
 END    
END