CREATE PROCEDURE [dbo].[InsertHigbeeStatusLog]  
    @EntityId INT,  
    @EntityType INT,  
    @Status NVARCHAR(100) = NULL,  
    @Note NVARCHAR(MAX) = NULL  
AS  
BEGIN  
    SET NOCOUNT ON;  
  
    INSERT INTO HigbeeStatusLogs (EntityId, EntityType, Status, Note)  
    VALUES (@EntityId, @EntityType, @Status, @Note);  
END