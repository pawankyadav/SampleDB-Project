/************************************************************************************************************************************
CARD :  ATLS-932: Income & Expense data from client profile DPP to Atlas
DESC :  Create Procedure [dbo].[AddAffiliateBudgetInfo] to insert AddAffiliateBudgetInfo Data.
NOTE :  For AMERICOR  SalesAffiliateClientID is received
**************************************************************************************************************************************/

CREATE PROCEDURE [dbo].[AddAffiliateBudgetInfo]  
    @dtAffiliateBudgetInfoData AS [dbo].[dtAddAffiliateBudgetInfo] READONLY
AS
BEGIN
    INSERT INTO [dbo].[AffiliateBudgetInfo] (SourceId, Setupid, BudgetInfoTypeId, AffiliateItemId, AffiliateItemValue)
    SELECT 
	   abid.SourceId AS SourceId,
        CASE 
            WHEN abid.SourceId = 3 THEN sc.SUPID  -- For AMERICOR  SalesAffiliateClientID is received and hence lookup is done
            ELSE abid.Supid 
        END AS Supid,     
        abid.BudgetInfoTypeId,
        abid.AffiliateItemId,
        abid.AffiliateItemValue
    FROM 
        @dtAffiliateBudgetInfoData abid
        LEFT JOIN SETUPCLT sc ON abid.SourceId = 3 AND abid.Supid = sc.NCAID
    
END;