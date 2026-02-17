/**************************************************************************************************************
Card : ATLS-2152  
Description : Pull Not-Enrolled debts in UW and share with Higbee through API
Purpose :  SP to Insert UnEnrolled Debt Fetched from DPP to SETUPCR Table USING DATA TABLE
***************************************************************************************************************/

CREATE   PROCEDURE [Client].[AddUnEnrolledDebt]
    @UnEnrolledDebtData Client.UnEnrolledDebtType READONLY
AS
BEGIN
    SET NOCOUNT ON;

    -- Insert data from the passed table type
    INSERT INTO [dbo].[SETUPCR]
    (
	    [CRCID],
        [CREDID],
        [IsEnrolled],
        [AccountType],
        [CRNM],
        [OrCr],
        [CRACCT],
        [CRBAL],
        [CRLASTPAY]
    )
    SELECT
	    d.[CRCID],
        d.[CREDID],
        d.[IsEnrolled],
        d.[ACCOUNTTYPE],
        d.[CRNM],
        d.[OrCr],
        d.[CRACCT],
        d.[CRBAL],
        d.[CRLASTPAY]
    FROM
        @UnEnrolledDebtData AS d
    WHERE NOT EXISTS (
        SELECT 1 FROM [dbo].[SETUPCR]
        WHERE [CRNM] = d.[CRNM] AND [CRACCT] = d.[CRACCT] AND  [CRCID] = d.[CRCID]
    );
END;