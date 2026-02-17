CREATE PROCEDURE [Client].[SetHigbeeDebtStatus]     
 @DebtId Varchar(50),    
 @category_2_debt bit,    
 @settled_date DATE    
    
AS    
BEGIN    
     
 SET NOCOUNT ON;    
  
   
        
 IF @category_2_debt = 'true'    
    
 BEGIN    
    
 IF Exists(    
 select SUCRID from setupcr where sucrid = @DebtId    
 )    
 BEGIN    
  Update setupcr set CRADDR = 'Category 2 - Active', CRSOLDate = @settled_date where SUCRID = @DebtId;    
    
 END    
 ELSE    
 BEGIN    
  ;THROW 60001,'DebtId does not exist',1    
 END    
    
    
END     
END 