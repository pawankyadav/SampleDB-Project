CREATE Procedure [client].[DisableDPPContactJsonDetails]    
(    
 @DPPAffiliateClientId BIGINT  
)    
AS    
BEGIN    
  UPDATE  DPPContactJsonDetails Set IsActive = 0 WHERE DPPAffiliateClientId = @DPPAffiliateClientId;    
END