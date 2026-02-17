CREATE PROCEDURE [Client].[GetClientBudgetInfoDataForHigbee]                
    @customerId INT = NULL
AS                                                
BEGIN                        
    DECLARE @TotalEnrolledDebt MONEY;                      
    SET NOCOUNT ON;                        
                  
    -- Calculate the total enrolled debt                  
    SELECT @TotalEnrolledDebt = SUM(CRBAL)                          
    FROM SETUPCR                          
    WHERE CRCID = @customerId  
 AND ISNULL(crnm, '') <> '';                      
                            
    -- Main query to get client budget info data                  
    SELECT                         
        SUPID AS CustomerId,                        
        DRAMT AS ProgramPayment,        
        MONS AS PlanTermInMonths,                        
        FEEP AS SettlementFeePercent,                        
        0 AS EscrowBalance,                      
        @TotalEnrolledDebt AS TotalEnrolledDebt,                
        0 AS NumOfAccountsPastDue,                   
        0 AS NumberOfAccountsInCollection,                     
        PivotTable.primary_applicant_net_monthly_income AS PrimaryApplicantNetMonthlyIncome,                        
        PivotTable.co_applicant_net_monthly_income AS CoApplicantNetMonthlyIncome,                        
        PivotTable.housing_expense AS HousingExpense,                        
        PivotTable.utility_expense AS UtilityExpense,                        
        PivotTable.grocery_expense AS GroceryExpense,                        
        PivotTable.child_care_expense AS ChildCareExpense,                        
        PivotTable.medical_expense AS MedicalExpense,                        
        PivotTable.insurance_expense AS InsuranceExpense,                        
        PivotTable.auto_loan_expense AS AutoLoanExpense,                        
        PivotTable.student_loan_expense AS StudentLoanExpense,                        
        PivotTable.personal_loan_expense AS PersonalLoanExpense,                        
        PivotTable.credit_card_expense AS CreditCardExpense,                        
        PivotTable.other_expense AS OtherExpense,                        
        PivotTable.cash_flow_after_program_payment AS CashFlowAfterProgramPayment,                        
        Hardship AS Hardship,                        
        '' AS DetailedHardshipReason,                        
        '' AS SalesRepName,                  
        FDREM1 AS SalesRepEmail,          
        CASE WHEN ISNULL(VantageScore, '') = '' THEN NULL ELSE VantageScore END AS CreditScore                        
    FROM                        
    (                        
        SELECT CLT.*,                        
			ISNULL(FieldsMap.[HigbeeBudgetField], 'other_expense') AS HigbeeBudgetInfoKey,                        
			Expense.Amount AS AffiliateItemValue
		FROM Setupclt AS CLT
		LEFT JOIN [10.3.80.78].[CSSCentralDB].[budget].[Expense] ON Expense.UWSetupId = CLT.SUPID AND Expense.IsActive = 1
		LEFT JOIN [10.3.80.78].[CSSCentralDB].[dbo].[ExpenseType] ON ExpenseType.Id = Expense.ExpenseTypeId  
		LEFT JOIN [10.3.80.78].[CSSCentralDB].[Higbee].[AtlasBudgetFieldsMapping] AS FieldsMap   
			ON FieldsMap.BudgetInfoTypeId = 2 AND FieldsMap.[AtlasFieldId] = ExpenseType.[Id]   
		WHERE CLT.SUPID = @customerId
	UNION ALL
		SELECT CLT.*,         
			COALESCE(FieldsMap.[HigbeeBudgetField], 
			CASE WHEN IncomeType.[Name] LIKE '%co-app%' THEN 'co_applicant_net_monthly_income'  
			ELSE 'primary_applicant_net_monthly_income' END) AS HigbeeBudgetInfoKey,                        
			UEI.Amount AS AffiliateItemValue
		FROM Setupclt AS CLT
		LEFT JOIN [10.3.80.78].[CSSCentralDB].[budget].[UnEarnedIncome] AS UEI ON UEI.UWSetupId = CLT.SUPID AND UEI.IsActive = 1
		LEFT JOIN [10.3.80.78].[CSSCentralDB].[dbo].[IncomeType] IncomeType ON IncomeType.Id = UEI.IncomeTypeId  
		LEFT JOIN [10.3.80.78].[CSSCentralDB].[Higbee].[AtlasBudgetFieldsMapping] AS FieldsMap   
			ON FieldsMap.BudgetInfoTypeId = 1 AND FieldsMap.[AtlasFieldId] = IncomeType.[Id]   
		WHERE CLT.SUPID = @customerId                        
    ) AS SourceTable                        
    PIVOT                        
    (                        
        SUM(AffiliateItemValue)                        
        FOR HigbeeBudgetInfoKey IN (                        
            [primary_applicant_net_monthly_income],                        
            [co_applicant_net_monthly_income],                        
            [housing_expense],        
            [utility_expense],                        
            [grocery_expense],                        
            [child_care_expense],              
            [medical_expense],                        
            [insurance_expense],                        
            [auto_loan_expense],                        
            [student_loan_expense],                        
            [personal_loan_expense],         
            [credit_card_expense],                                    
			[other_expense],                        
            [cash_flow_after_program_payment]                        
        )                        
    ) AS PivotTable;                  
END