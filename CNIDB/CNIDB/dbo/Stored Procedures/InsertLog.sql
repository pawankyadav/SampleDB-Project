CREATE PROCEDURE [dbo].[InsertLog]    
    @HTREF VARCHAR(505) = NULL,    
    @HTDTE SMALLDATETIME = NULL,    
    @HTIP VARCHAR(50) = NULL,    
    @HTCLTID INT = NULL,    
    @HTNOTE NVARCHAR(MAX) = NULL    
AS    
BEGIN    
    SET NOCOUNT ON;    
    
    INSERT INTO HT (htref, htdte, htip, htcltid, HTNOTE)    
    VALUES (@HTREF, @HTDTE, @HTIP, @HTCLTID, @HTNOTE);    
END;