CREATE PROCEDURE [dbo].[AddSetupCR]          
 @CNIClientId INT = NULL,          
 @AffiliateCurrentCreditorId VARCHAR(200) = NULL,          
 @CurrentCreditorName NVARCHAR(100) = NULL,          
 @AccountStatus NVARCHAR(100) = NULL,          
 @AffiliateOriginalCreditorId VARCHAR(200) = NULL,          
 @OriginalCreditorName NVARCHAR(100) = NULL,          
 @AccountNumber NVARCHAR(100) = NULL,          
 @OriginalBalance MONEY = NULL,          
 @LastPaymentDate SMALLDATETIME = NULL,          
 @AccountHolderName NVARCHAR(100) = NULL,          
 @AccountTypeName NVARCHAR(100) = NULL,          
 @CreditorNotes VARCHAR(5000) = NULL,          
 @BalanceDate SMALLDATETIME = NULL,          
 @DebtType VARCHAR(100) = NULL,          
 @ECOA VARCHAR(100) = NULL,        
 @AffiliateDebtId VARCHAR(50) = NULL,    
 @IsEnrolled BIT  = 1      
AS          
BEGIN          
    INSERT INTO SETUPCR (CRCID, CRNM, CRADDR, ORCR, CRACCT, CRBAL, CRLASTPAY, ACCOUNTHOLDER, ACCOUNTTYPE, CRNOTES, BALANCEDATE, DebtType, ECOA, IsEnrolled, AffiliateCurrentCreditorId, AffiliateOriginalCreditorId, CREDID)          
    VALUES (@CNIClientId, @CurrentCreditorName, @AccountStatus, @OriginalCreditorName, @AccountNumber, @OriginalBalance, @LastPaymentDate, @AccountHolderName,           
   @AccountTypeName, @CreditorNotes, @BalanceDate, @DebtType, @ECOA, @IsEnrolled, @AffiliateCurrentCreditorId, @AffiliateOriginalCreditorId, @AffiliateDebtId)          
END  