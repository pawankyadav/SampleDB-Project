CREATE PROCEDURE [Client].[GetClientDebtDataForHigbee]    
    @customerId INT = 0              
AS              
BEGIN              
            
 SELECT              
  @customerId AS CustomerId,            
  SUCRID AS AccountId,            
  null AS AccountIdAlt,            
  AccountType AS AccountType,            
  ORCR AS OriginalCreditorName,            
  CASE    WHEN IsEnrolled = 0 AND (NULLIF(LTRIM(RTRIM(CRACCT)), '') IS NULL) THEN 'UnknownAccountNumber'   ELSE ISNULL(CRACCT, 'UnknownAccountNumber')     END AS OriginalAccountNumber,   
  CRNM AS CurrentCreditorName,     
  CASE    WHEN IsEnrolled = 0 AND (NULLIF(LTRIM(RTRIM(CRACCT)), '') IS NULL) THEN 'UnknownAccountNumber'   ELSE ISNULL(CRACCT, 'UnknownAccountNumber')     END AS CurrentAccountNumber,     
  CRBAL AS AccountTotalAmount,           
  setupcr.CRLASTPAY AS DateLastPaid,        
  IsEnrolled AS IsEnrolled          
  FROM SETUPCR            
  WHERE CRCID = @customerId    
 AND ISNULL(crnm, '') <> '';            
END