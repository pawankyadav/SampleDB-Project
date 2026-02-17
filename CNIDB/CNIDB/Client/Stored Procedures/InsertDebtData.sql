CREATE PROCEDURE [Client].[InsertDebtData]        
    @CRCID INT = NULL,        
    @CRNM NVARCHAR(100) = NULL,        
    @CRACCT NVARCHAR(100) = NULL,        
    @CRBAL MONEY = NULL,        
    @CRGRP VARCHAR(50) = NULL,        
    @CREDID VARCHAR(50) = NULL,        
    @CRDTSET SMALLDATETIME = NULL,        
    @PROPAMT MONEY = NULL,        
    @CRNOTES VARCHAR(5000) = NULL,        
    @CRADDR NVARCHAR(100) = NULL,        
    @CRCY NVARCHAR(100) = NULL,        
    @CRLASTPAY SMALLDATETIME = NULL,        
    @CLGCRID NVARCHAR(300) = NULL,        
    @ACCOUNTHOLDER NVARCHAR(100) = NULL,        
    @ACCOUNTTYPE NVARCHAR(100) = NULL,        
    @BALANCEDATE SMALLDATETIME  = NULL       
AS        
BEGIN        
    SET NOCOUNT ON;        
        
    INSERT INTO SETUPCR (        
        CRCID, CRNM, CRACCT, CRBAL, CRGRP, CREDID, CRDTSET, PROPAMT, CRNOTES, CRADDR, CRCY, CRLASTPAY, CLGCRID, ACCOUNTHOLDER,        
        ACCOUNTTYPE, BALANCEDATE        
    )        
    VALUES (        
        @CRCID, @CRNM, @CRACCT, @CRBAL, @CRGRP, @CREDID, @CRDTSET, @PROPAMT, @CRNOTES, @CRADDR,        
        @CRCY, @CRLASTPAY, @CLGCRID, @ACCOUNTHOLDER, @ACCOUNTTYPE, @BALANCEDATE        
    );        
END;