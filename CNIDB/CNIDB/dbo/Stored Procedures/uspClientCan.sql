-- =============================================
-- Author:		Name
-- Create date: 12/3/2009
-- Description:	uspClientCan
-- =============================================
CREATE PROCEDURE uspClientCan
	-- Add the parameters for the stored procedure here
	@DTELDREC int = 0 
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT CLTID, DTELDREC 
	FROM CLIENTS
	WHERE DTELDREC = @DTELDREC
END
EXECUTE uspClientCan @DTELDREC = '10/18/2009'

