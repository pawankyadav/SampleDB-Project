CREATE Procedure SyncCreditScoreFromDWToUW    
AS    
Begin    
    
 BEGIN TRY     
  Declare @tblTemp table (CSSID INT,CreditScore INT);    
  Insert into @tblTemp    
  Select top 3500 c.CSSID,c.creditscore    
    FROM [10.3.77.15].CSSDW.dbo.client c     
    Inner Join [10.3.77.15].GravityDB.Client.Contract ac on ac.FriendlyId = c.CSSID and ac.CompanyId = 66    
    Inner Join [CNI].[dbo].[SetupClt] cs on cs.CSSID = c.CSSID    
    Where c.creditscore IS NOT NULL And ISNULL(cs.VantageScore,'') = ''  
    
  Update cs    
  Set cs.VantageScore = t.CreditScore    
  From @tblTemp t    
  Inner Join [CNI].[dbo].[SetupClt] cs on cs.CSSID = t.CSSID    
    
 Insert Into [CNI].[dbo].[CNILOG] ([ProcedureName],[FieldName],[RecordCount] ,[RunTime])                    
 Values ('SyncCreditScoreFromDWToUW','UpdateCreditScoreCNI',@@ROWCOUNT,GETDATE())                    
 END TRY                    
 BEGIN CATCH                    
 Insert Into [CNI].[dbo].[CNILOG] ([ProcedureName],[FieldName],[ErrorMessage] ,[RunTime])                    
 Values ('SyncCreditScoreFromDWToUW','UpdateCreditScoreCNI',ERROR_MESSAGE(),GETDATE())                    
 END CATCH    

  BEGIN TRY

   Update c SET
		c.creditscore = cs.VantageScore    
   FROM [10.3.77.15].CSSDW.dbo.client c
   Inner Join [CNI].[dbo].[SetupClt] cs on cs.CSSID = c.CSSID    
   Where c.creditscore IS NULL And ISNULL(cs.VantageScore,'') <> ''
    
 Insert Into [CNI].[dbo].[CNILOG] ([ProcedureName],[FieldName],[RecordCount] ,[RunTime])                    
 Values ('SyncCreditScoreFromDWToUW','UpdateCreditScoreFromCNI',@@ROWCOUNT,GETDATE())                    
 END TRY                    
 BEGIN CATCH                    
 Insert Into [CNI].[dbo].[CNILOG] ([ProcedureName],[FieldName],[ErrorMessage] ,[RunTime])                    
 Values ('SyncCreditScoreFromDWToUW','UpdateCreditScoreFromCNI',ERROR_MESSAGE(),GETDATE())                    
 END CATCH   
End