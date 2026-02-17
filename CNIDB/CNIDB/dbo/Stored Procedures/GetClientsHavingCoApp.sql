CREATE PROCEDURE GetClientsHavingCoApp
AS
BEGIN
	SELECT CC.SalesaffiliateClientid AS DppId, CLI.Supid FROM [10.3.77.15].[gravitydb].Client.Contract CC
	INNER JOIN [10.3.77.15].[gravitydb].Client.ContractApplicant CA ON CA.ContractId = CC.Id
	INNER JOIN SETUPCLT CLI ON CLI.SUPID = CC.UWClientId
	WHERE CA.ISPrimary = 0 AND IsPOA = 0 AND CC.CompanyId = 66 and cc.affiliateid not in (191, 192)
	AND ISNULL(CC.SalesAffiliateClientId, '') <> '' AND ISNULL(CLI.SalesAffiliateCoClientId, '') = ''
END;