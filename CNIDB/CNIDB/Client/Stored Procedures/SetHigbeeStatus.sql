CREATE PROCEDURE [Client].[SetHigbeeStatus]           
    @ClientId VARCHAR(50),          
    @Status VARCHAR(100),          
    @Note VARCHAR(MAX)          
AS          
BEGIN          
    SET NOCOUNT ON;        
  
    DECLARE @IsUpdated BIT = 0;  
    DECLARE @CURRENT_UW_STATUS INT;        
    DECLARE @CURRENT_REC_SUPID INT = 0;        
    DECLARE @CLG_STATUS INT = 6;   
    DECLARE @CurrHigbeeStatus VARCHAR(100),   
            @RejectedHigbeeStatus VARCHAR(100) = 'HigbeeRejected';  
        
    SELECT   
        @CurrHigbeeStatus = higbeeStatus,   
        @CURRENT_UW_STATUS = LDIMP,   
        @CURRENT_REC_SUPID = SUPID   
    FROM DBO.SETUPCLT   
    WHERE SUPID = @ClientId;        
        
    IF (@CURRENT_REC_SUPID != 0)        
    BEGIN        
        IF (  
            (@Status != @RejectedHigbeeStatus) OR   
            (@Status = @RejectedHigbeeStatus AND @RejectedHigbeeStatus != ISNULL(@CurrHigbeeStatus, ''))  
        )  
        BEGIN  
            UPDATE setupclt        
            SET   
                INOTE = COALESCE(INOTE, '') + CHAR(13) + @Note,        
                higbeeStatus = @Status        
            WHERE SUPID = @ClientId;    
  
            SET @IsUpdated = 1;  
        END  
        
        -- Update status to Completed only if the existing status is not "Done"        
        IF (@Status = 'ClientAcceptedAwaitingFirstPayment' AND @CURRENT_UW_STATUS = @CLG_STATUS)         
        BEGIN        
            UPDATE SETUPCLT        
            SET LDIMP = 5        
            WHERE SUPID = @ClientId;        
         
            INSERT INTO DBO.SetupStatusTracking (  
                SetupCltId, StatusId, StatusName, StatusDate  
            )       
            VALUES (  
                @ClientId, 5, 'Complete', GETDATE()  
            );        
        END        
    END        
    ELSE        
    BEGIN        
        THROW 60001, 'ClientId does not exist', 1;        
    END        
  
    SELECT @IsUpdated AS IsUpdated;  
END