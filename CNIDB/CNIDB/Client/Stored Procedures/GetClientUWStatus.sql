CREATE PROCEDURE [Client].[GetClientUWStatus]           
    @ClientId INT  
  
AS  
BEGIN  
   
 SET NOCOUNT ON;  
  
 DECLARE @CURRENT_UW_STATUS INT;  
  
  SELECT   
        @CURRENT_UW_STATUS = LDIMP   
    FROM DBO.SETUPCLT   
    WHERE SUPID = @ClientId;   
  
  
 SELECT @CURRENT_UW_STATUS AS UWStatus;  
END