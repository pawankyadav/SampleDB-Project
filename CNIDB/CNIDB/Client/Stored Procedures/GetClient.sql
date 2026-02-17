create procedure Client.GetClient   
@ClientId int  
  
As  
  
BEGIN  
select * from setupclt where supid = @ClientId;  
END