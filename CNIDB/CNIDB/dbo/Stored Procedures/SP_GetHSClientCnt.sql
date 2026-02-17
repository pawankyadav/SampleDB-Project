
CREATE PROCEDURE SP_GetHSClientCnt 
	@vid int
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

   SELECT HSCLIENT.CLTID FROM HSCLIENT WHERE HSVID = @vid

END
