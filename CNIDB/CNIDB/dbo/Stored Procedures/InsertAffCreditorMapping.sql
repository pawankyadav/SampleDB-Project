  
/************************************************************************************************************************************  
CARD :  ATLS-1657 creditor mapping DPP & UW  
DESC :  Procedure to Insert Affiliate Creditor in mapping table  
**************************************************************************************************************************************/  
  
CREATE PROCEDURE [dbo].[InsertAffCreditorMapping]  
    @affiliateSourceId INT,  
    @sucrid INT,  
    @atlasCurrentCreditorName NVARCHAR(MAX),  
    @atlasOriginalCreditorName NVARCHAR(MAX),  
	@affCurrentLenderID NVARCHAR(MAX) OUTPUT,  
    @affOriginalLenderID NVARCHAR(MAX) OUTPUT,  
    @crnm NVARCHAR(MAX) OUTPUT,  
    @crorgmetacr NVARCHAR(MAX) OUTPUT,  
    @orcr NVARCHAR(MAX) OUTPUT,  
    @crcy NVARCHAR(MAX) OUTPUT,  
    @errorFlag BIT OUTPUT  
AS  
BEGIN  
    SET NOCOUNT ON;  
  
    DECLARE @recordCount INT;  
    SET @errorFlag = 0;  
  
    SELECT   
        @crcy = crcy,  
        @crnm = crnm,  
        @crorgmetacr = crorgmetacr,  
        @orcr = orcr,  
        @affCurrentLenderID = CASE   
                               WHEN NULLIF(LTRIM(RTRIM(AffiliateCurrentCreditorId)), '') IS NOT NULL THEN AffiliateCurrentCreditorId   
                               ELSE AffiliateOriginalCreditorId   
                             END,  
        @affOriginalLenderID = NULLIF(LTRIM(RTRIM(AffiliateOriginalCreditorId)), '')  
    FROM SETUPCR  
    WHERE SUCRID = @sucrid;  
  
     -- Check if @crnm contains "*DNI*"     IF CHARINDEX('*DNI*', @crnm) > 0     BEGIN         -- If "*DNI*" is found in @crnm, do nothing and exit         RETURN;     END   
  
    IF ISNULL(@affCurrentLenderID, '') <> ''  
    BEGIN  
		UPDATE [dbo].[AffCreditorMapping]       
		SET IsActive = 0      
		WHERE IsActive = 1 AND AffLenderID = @affCurrentLenderID AND AffiliateSourceId = @affiliateSourceId AND AtlasMetaId <> @crcy;

        SELECT @recordCount = COUNT(*)  
        FROM [dbo].[AffCreditorMapping]  
        WHERE AffiliateSourceId = @affiliateSourceId  
          AND AffLenderID = @affCurrentLenderID AND IsActive = 1 AND AtlasMetaId = @crcy;
  
        IF @recordCount = 0  
        BEGIN  
            INSERT INTO [dbo].[AffCreditorMapping] (AffiliateSourceId, AffLenderID, AffCreditorName, AtlasMetaId, AtlasCreditorName)  
            VALUES (@affiliateSourceId, @affCurrentLenderID, @crnm, @crcy, @atlasCurrentCreditorName);  
        END  
    END  
  
    IF (ISNULL(@affOriginalLenderID, '') <> '' AND @affOriginalLenderID <> @affCurrentLenderID)
    BEGIN  
		UPDATE [dbo].[AffCreditorMapping]       
		  SET IsActive = 0      
		  WHERE IsActive = 1 AND AffLenderID = @affOriginalLenderID AND AffiliateSourceId = @affiliateSourceId AND AtlasMetaId <> @crorgmetacr;
        SELECT @recordCount = COUNT(*)  
        FROM [dbo].[AffCreditorMapping]  
        WHERE AffiliateSourceId = @affiliateSourceId  
          AND AffLenderID = @affOriginalLenderID AND IsActive = 1 AND AtlasMetaId = @crorgmetacr;
  
        IF @recordCount = 0  
        BEGIN  
            INSERT INTO [dbo].[AffCreditorMapping] (AffiliateSourceId, AffLenderID, AffCreditorName, AtlasMetaId, AtlasCreditorName)  
            VALUES (@affiliateSourceId, @affOriginalLenderID, @orcr, @crorgmetacr, @atlasOriginalCreditorName);  
        END  
    END  
  
    IF ISNULL(@affCurrentLenderID, '') = '' AND ISNULL(@affOriginalLenderID, '') = ''  
    BEGIN  
        SET @errorFlag = 1;  
    END  
  
END