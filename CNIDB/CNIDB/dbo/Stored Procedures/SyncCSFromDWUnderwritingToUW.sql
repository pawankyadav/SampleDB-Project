CREATE Procedure SyncCSFromDWUnderwritingToUW    
AS    
Begin  
 BEGIN TRY     
  Declare @tblTemp table (SUPID INT,CreditScore INT);    
  Insert into @tblTemp    
  Select top 3500 c.SUPID,c.creditscore    
    FROM [10.3.77.15].CSSDW.dbo.UnderWriting c    
    Inner Join [CNI].[dbo].[SetupClt] cs on cs.SUPID = c.SUPID    
    Where c.CreditScore IS NOT NULL 
	AND ((ISNUMERIC(cs.VantageScore) = 1 AND cs.VantageScore = -1) OR ISNULL(cs.VantageScore,'') = '') 
	AND c.CreditScore>0
    
  Update cs    
  Set cs.VantageScore = t.CreditScore    
  From @tblTemp t    
  Inner Join [CNI].[dbo].[SetupClt] cs on cs.SUPID = t.SUPID    
    
 Insert Into [CNI].[dbo].[CNILOG] ([ProcedureName],[FieldName],[RecordCount] ,[RunTime])                    
 Values ('SyncCreditScoreFromDWToUW','SyncCSFromDWUnderwritingToUW',@@ROWCOUNT,GETDATE())                    
 END TRY                    
 BEGIN CATCH                    
 Insert Into [CNI].[dbo].[CNILOG] ([ProcedureName],[FieldName],[ErrorMessage] ,[RunTime])                    
 Values ('SyncCreditScoreFromDWToUW','SyncCSFromDWUnderwritingToUW',ERROR_MESSAGE(),GETDATE())                    
 END CATCH    
End