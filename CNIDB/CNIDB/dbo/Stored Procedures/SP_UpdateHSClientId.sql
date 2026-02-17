
CREATE PROCEDURE SP_UpdateHSClientId 
	@strClientId varchar(50),
	@vid int
AS
BEGIN
	
	SET NOCOUNT ON;

	UPDATE HSCLIENT SET CLTID = @strClientId WHERE HSVID = @vid

END
