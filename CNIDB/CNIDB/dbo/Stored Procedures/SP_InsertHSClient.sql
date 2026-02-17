
CREATE PROCEDURE SP_InsertHSClient 
	@strClientID varchar(50),
	@vid int,
	@strEmail varchar(50),
	@strFName varchar(50),
	@strLName varchar(50)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

   INSERT INTO HSCLIENT (CLTID,HSVID,HSEMAIL,HSFNAME,HSLNAME) VALUES (@strClientID,@vid,@strEmail,@strFName,@strLName)
END
