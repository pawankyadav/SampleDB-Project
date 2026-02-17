CREATE Procedure [client].[AddDPPContactJsonDetails]        
(        
 @DPPAffiliateClientId BIGINT,        
 @UserId VARCHAR(200),        
 @ContactJsonDetails NVARCHAR(MAX) = NULL,        
 @DebtJsonDetails NVARCHAR(MAX) = NULL,        
 @EnrollmentJsonDetails NVARCHAR(MAX) = NULL,        
 @BankJsonDetails NVARCHAR(2000) = NULL,         
 @Message NVARCHAR(1000) = NULL,        
 @Type VARCHAR(20),      
 @SalesRepName VARCHAR(500) = null,        
 @UserName VARCHAR(200) = null,    
 @DPPContactJsonDetailId int OUTPUT        
)        
AS        
BEGIN        
 DECLARE @IsExisting INT = 0;        
 SET @DPPContactJsonDetailId = 0;        
 SELECT @DPPContactJsonDetailId = Id FROM DPPContactJsonDetails WHERE DPPAffiliateClientId = @DPPAffiliateClientId and IsActive=1;        
      
 IF(@Type = 'Client')        
 BEGIN        
 IF(@DPPContactJsonDetailId > 0)        
 BEGIN        
  UPDATE DPPContactJsonDetails SET        
   ContactJsonDetails = @ContactJsonDetails,        
   UserId = @UserId,    
   UpdatedAt = GETDATE()        
  WHERE Id = @DPPContactJsonDetailId;        
 END        
 ELSE        
 BEGIN        
  INSERT INTO DPPContactJsonDetails(DPPAffiliateClientId, UserId, ContactJsonDetails, CreatedAt, UpdatedAt, UserName, SalesRepName)        
  VALUES (@DPPAffiliateClientId, @UserId, @ContactJsonDetails, GETDATE(), GETDATE(), @UserName, @SalesRepName)     
  SELECT @DPPContactJsonDetailId = SCOPE_IDENTITY()  
  
 END        
 END        
 IF(@Type = 'Debt')        
 BEGIN        
 --SELECT @IsExisting = COUNT(*) FROM DPPContactJsonDetails WHERE DPPAffiliateClientId = @DPPAffiliateClientId;        
 IF(@DPPContactJsonDetailId > 0)        
 BEGIN        
  UPDATE DPPContactJsonDetails SET        
   DebtJsonDetails = @DebtJsonDetails,        
   UserId = @UserId,        
   UpdatedAt = GETDATE()        
  WHERE Id = @DPPContactJsonDetailId;        
 END        
 ELSE        
 BEGIN        
  INSERT INTO DPPContactJsonDetails(DPPAffiliateClientId, UserId, DebtJsonDetails, CreatedAt, UpdatedAt, UserName, SalesRepName)        
  VALUES (@DPPAffiliateClientId, @UserId, @DebtJsonDetails, GETDATE(), GETDATE(), @UserName, @SalesRepName)        
 END        
 END        
 IF(@Type = 'Enrollment')        
 BEGIN        
 --SELECT @IsExisting = COUNT(*) FROM DPPContactJsonDetails WHERE DPPAffiliateClientId = @DPPAffiliateClientId;        
 IF(@DPPContactJsonDetailId > 0)        
 BEGIN        
  UPDATE DPPContactJsonDetails SET        
   EnrollmentJsonDetails = @EnrollmentJsonDetails,        
   UserId = @UserId,        
   UpdatedAt = GETDATE()        
  WHERE Id = @DPPContactJsonDetailId;        
 END        
 ELSE        
 BEGIN        
  INSERT INTO DPPContactJsonDetails(DPPAffiliateClientId, UserId, EnrollmentJsonDetails, CreatedAt, UpdatedAt, UserName, SalesRepName)        
  VALUES (@DPPAffiliateClientId, @UserId, @EnrollmentJsonDetails, GETDATE(), GETDATE(), @UserName, @SalesRepName)        
 END        
 END        
 IF(@Type = 'Bank')        
 BEGIN        
 --SELECT @IsExisting = COUNT(*) FROM DPPContactJsonDetails WHERE DPPAffiliateClientId = @DPPAffiliateClientId;        
 IF(@DPPContactJsonDetailId > 0)        
 BEGIN        
  UPDATE DPPContactJsonDetails SET        
   BankJsonDetails = @BankJsonDetails,        
   UserId = @UserId,        
   UpdatedAt = GETDATE()        
  WHERE Id = @DPPContactJsonDetailId;        
 END        
 ELSE        
 BEGIN        
  INSERT INTO DPPContactJsonDetails(DPPAffiliateClientId, UserId, BankJsonDetails, CreatedAt, UpdatedAt, UserName, SalesRepName)        
  VALUES (@DPPAffiliateClientId, @UserId, @BankJsonDetails, GETDATE(), GETDATE(), @UserName, @SalesRepName)        
 END        
 END        
 IF(@Type = 'Error')        
 BEGIN        
 --SELECT @IsExisting = COUNT(*) FROM DPPContactJsonDetails WHERE DPPAffiliateClientId = @DPPAffiliateClientId;        
 IF(@DPPContactJsonDetailId > 0)        
 BEGIN        
  UPDATE DPPContactJsonDetails SET        
   [Message] = @Message,        
   UserId = @UserId,        
   UpdatedAt = GETDATE()        
  WHERE Id = @DPPContactJsonDetailId;        
 END        
 ELSE        
 BEGIN        
  INSERT INTO DPPContactJsonDetails(DPPAffiliateClientId, UserId, [Message], CreatedAt, UpdatedAt, UserName, SalesRepName)        
  VALUES (@DPPAffiliateClientId, @UserId, @Message, GETDATE(), GETDATE(), @UserName, @SalesRepName)        
 END        
 END        
        
END