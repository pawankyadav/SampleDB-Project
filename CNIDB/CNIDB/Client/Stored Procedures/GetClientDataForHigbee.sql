CREATE PROCEDURE [Client].[GetClientDataForHigbee]
    @customerId INT = 0                    
AS                    
BEGIN                    
    DECLARE @NumberOfAccounts INT;                    
                    
    SELECT @NumberOfAccounts = COUNT(CRCID)                    
    FROM SETUPCR                    
    WHERE CRCID = @customerId  
 AND ISNULL(crnm, '') <> '';                    
                    
    SELECT
		CSSId,                     
        SUPID AS CustomerId,                     
        Ncaid AS CustomerIdAlt,        
        FNAME AS FirstName,                     
        LNAME AS LastName,                     
        ADDR AS [Address],                     
        null AS [Address2],                     
        CITY AS City,                     
        [State] AS [State],                     
        ZIP AS Zip,                     
        textph AS Phone,                     
        Email AS Email,                     
        DOB AS Dob,                     
  CASE WHEN LEN(CLTSSI) <= 4 THEN CLTSSI                    
  ELSE RIGHT(CLTSSI, 4)                    
  END AS Last4Ssn,                    
        PD1ST AS FirstDepositDate,                     
        PD1ST AS ScheduleDepositDate,                     
        --CASE WHEN [Language] = 'spanish' THEN 1 ELSE 0 END AS SpanishSpeakingOnly,    
        -- NEW  
        CASE WHEN LOWER(ISNULL([Language], '')) = 'english' THEN 1 ELSE 0 END AS EnglishSpeaking,  
        CASE LOWER(ISNULL([Language], ''))  
            WHEN 'spanish'   THEN 'spa'  
            WHEN 'english'   THEN 'eng'  
            ELSE 'und'  -- undetermined  
        END AS NativeLanguage3,  
        0 AS NeedDistinction,                     
  '' AS VendorId,                    
  'Both' AS RequestedService,                    
        @NumberOfAccounts AS NumberOfAccounts,                     
        'Hold' AS [Status],                     
        '202407CLGB' AS [contract],                    
  NCAID AS SalesAffiliateClientID,                    
  COMP AS AssignedCompany,
  VantageScore AS creditscore   
    FROM setupclt                     
    WHERE supid = @customerId;                    
                    
 IF EXISTS (SELECT 1 FROM SETUPCLT WHERE ISNULL(COCLTSSI, '') != '' AND supid = @customerId)                    
 BEGIN                    
  SELECT
   CSSId,                 
   SUPID AS CustomerId,                     
   Ncaid AS CustomerIdAlt,        
   COFNME AS FirstName,                     
   COLNME AS LastName,                     
   ADDR AS [Address],                     
   null AS [Address2],                     
   CITY AS City,                     
   [State] AS [State],                     
   ZIP AS Zip,                     
   textph AS Phone,                     
   COEmail AS Email,                     
   CODOB AS Dob,                     
   CASE                     
   WHEN LEN(COCLTSSI) <= 4 THEN COCLTSSI                    
   ELSE RIGHT(COCLTSSI, 4)                    
   END AS Last4Ssn,                    
   PD1ST AS FirstDepositDate,                     
   PD1ST AS ScheduleDepositDate,                     
   --CASE WHEN [Language] = 'spanish' THEN 1 ELSE 0 END AS SpanishSpeakingOnly,     
   -- NEW  
      CASE WHEN LOWER(ISNULL([Language], '')) = 'english' THEN 1 ELSE 0 END AS EnglishSpeaking,  
      CASE LOWER(ISNULL([Language], ''))  
          WHEN 'spanish'   THEN 'spa'  
          WHEN 'english'   THEN 'eng'  
          ELSE 'und'  
      END AS NativeLanguage3,  
   1 AS NeedDistinction,                    
   '' AS VendorId,                    
   'Both' AS RequestedService,                    
   @NumberOfAccounts AS NumberOfAccounts,                     
   'Hold' AS [Status],                     
   '202407CLGB' AS [contract]                 
  FROM setupclt                     
  WHERE supid = @customerId;                    
 END                    
END