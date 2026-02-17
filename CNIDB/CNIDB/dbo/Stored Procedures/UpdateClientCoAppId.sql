CREATE PROCEDURE UpdateClientCoAppId
	@Supid INT = NULL,
	@CoAppDppId VARCHAR(100) = NULL
AS
BEGIN
	UPDATE SETUPCLT SET SalesAffiliateCoClientId = @CoAppDppId WHERE SUPID = @Supid;
END