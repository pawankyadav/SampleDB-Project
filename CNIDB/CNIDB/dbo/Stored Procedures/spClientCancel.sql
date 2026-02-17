-- =============================================
-- Author:		Name
-- Create date: 12/3/2009
-- Description:	spClientCancel
-- =============================================
CREATE PROCEDURE spClientCancel 
	-- Add the parameters for the stored procedure here
	@p1 int = 0 
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	SELECT CLIENTS.CLTID, CLIENTS.DTELDREC 
	FROM CLIENTS
	WHERE CLIENTS.DTELDREC = '10/18/2009'
END

