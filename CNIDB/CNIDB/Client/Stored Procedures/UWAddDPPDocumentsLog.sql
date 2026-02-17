
Create PROCEDURE [client].[UWAddDPPDocumentsLog]  
    @supId      int,  
    @dppId      VarChar(50),
	@documentTypeId int,
	@step VarChar(100),
	@dppDocumentName VarChar(120) = NULL,
	@convertedDocumentName VarChar(70) = NULL,
	@isSuccess bit,
	@message VarChar(1000) = NULL	 
AS  
BEGIN
	  Insert Into dbo.DocumentLog(SUPID, DPPID, DocTypeId, Step, DppDocumentName
	  ,UWDocumentName, IsSuccess, [Message], ProcessedDate) Values
	  (@supId, @dppId, @documentTypeId, @step, @dppDocumentName, @convertedDocumentName
	  , @isSuccess, @message, GETDATE())
END