

create procedure [dbo].[sp_DumpSQL]
as
-- last revised 2009-01-22

DECLARE @res1 varchar(8000)
DECLARE @res2 varchar(8000)
DECLARE @res3 varchar(8000)
DECLARE @res4 varchar(8000)
DECLARE @res5 varchar(8000)
DECLARE @res6 varchar(8000)
DECLARE @res7 varchar(8000)
DECLARE @res8 varchar(8000)
DECLARE @res9 varchar(8000)
DECLARE @res10 varchar(8000)
DECLARE @res11 varchar(8000)
DECLARE @res12 varchar(8000)
DECLARE @res13 varchar(8000)
DECLARE @res14 varchar(8000)
DECLARE @res15 varchar(8000)
DECLARE @res16 varchar(8000)
DECLARE @res17 varchar(8000)
DECLARE @res18 varchar(8000)
DECLARE @res19 varchar(8000)
DECLARE @res20 varchar(8000)

-- variable definitions
DECLARE @strXML varchar(8000)
DECLARE @intReturn int

-- temp variables to store quick queries
DECLARE @strInfo1 varchar(8000)
DECLARE @strInfo2 varchar(8000)
DECLARE @strInfo3 varchar(8000)
DECLARE @strInfo4 varchar(8000)
DECLARE @strInfo5 varchar(8000)
DECLARE @strInfo6 varchar(8000)
DECLARE @strInfo7 varchar(8000)
DECLARE @location varchar(8000)
DECLARE @intValue int
DECLARE @intSum int
DECLARE @intsys int
DECLARE @RegistryPath varchar(200)
DECLARE @strInfoSQL2K varchar(8000)
DECLARE @SQL2K5 BIT

DECLARE @verNum INT
DECLARE @edNum INT
DECLARE @strRecTtl VARCHAR(8000)
DECLARE @strFinding VARCHAR(8000)
DECLARE @strRecomendations VARCHAR(8000)
DECLARE @strRecTtlEnd VARCHAR(8000)

-- used to differentiate between SQL2K5 and older
SET @SQL2K5 = 0

-- initialize XML string
SET @strXML = '<?xml version="1.0" encoding="ISO-8859-1"?>
<?xml-stylesheet type="text/xsl" href="complex.xsl"?>

<Methods>
'

-- (info) get info about the system
SELECT @strInfo1 = (SELECT GETDATE())
SELECT @strInfo2 = CAST(SERVERPROPERTY('machinename') AS VARCHAR)
SELECT @strXML = @strXML + '  <Method type="Info" name="System Information">
    <!-- Procedure and description of the item -->
    <Procedure>Retrieve system information for documentation purposes</Procedure>
    <!-- Any findings -->
    <Results>
      <Result hidden="true">Date: ' + @strInfo1 + '</Result>
      <Result hidden="false">Server Name: ' + @strInfo2 + '</Result>
      <Result hidden="false">Path Information: 
'
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Setup',N'SQLPath', @strInfo3 output, 'no_output'
SELECT @strXML = @strXML + '  Install Path - ' + @strInfo3 + '
'
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\MSSQLServer',N'DefaultData', @strInfo3 output, 'no_output'
if (@strInfo3 is null)
BEGIN
  exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Setup',N'SQLDataRoot', @strInfo3 output, 'no_output'
  select @strInfo3 = @strInfo3 + N'\Data'
END
SELECT @strXML = @strXML + '  Default Data Path - ' + @strInfo3 + '
'

exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\MSSQLServer',N'DefaultLog', @strInfo3 output, 'no_output'
if (@strInfo3 is null)
BEGIN
  exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Setup',N'SQLDataRoot', @strInfo3 output, 'no_output'
  select @strInfo3 = @strInfo3 + N'\Data'
END
SELECT @strXML = @strXML + '  Log Path - ' + @strInfo3 + '
'

exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\MSSQLServer',N'BackupDirectory', @strInfo3 output, 'no_output'
SELECT @strXML = @strXML + '  Backup Path - ' + @strInfo3 + '
'

SELECT @strXML = @strXML + '      </Result>
    </Results>
  </Method>'
select @res1 = @strXML

----------------------------------------------------------------------
-- (info) get the sql version
-- (ref) http://www.aspfaq.com/show.asp?id=2160
-- SQL Server 7/2000/2005
----------------------------------------------------------------------
SELECT @strInfo1 = (SELECT @@version)
-- determine which server version
SELECT @strInfoSQL2K = (SELECT CAST(SERVERPROPERTY('productversion') AS VARCHAR))
SET @verNum = LEFT(@strInfoSQL2K, CHARINDEX('.', @strInfoSQL2K, 0) -1 ) 
IF @verNum > 8
BEGIN
	SET @SQL2K5 = 1
	--determine edition (the last for digits)
	SET @strInfoSQL2K = RIGHT(@strInfoSQL2K, LEN(@strInfoSQL2K) - CHARINDEX('.', @strInfoSQL2K, CHARINDEX('.', @strInfoSQL2K, 0) + 1) )
	SET @edNum = LEFT(@strInfoSQL2K, CHARINDEX('.', @strInfoSQL2K, 0) -1 )
END

-- SQL Server 2000-specific
SELECT @strInfo2 = (SELECT 'SQL Server ' 
  + CAST(SERVERPROPERTY('productversion') AS VARCHAR) + ' - ' 
  + CAST(SERVERPROPERTY('productlevel') AS VARCHAR) + ' (' 
  + CAST(SERVERPROPERTY('edition') AS VARCHAR) + ')')
SELECT @strInfo3 = (SELECT CAST(SERVERPROPERTY('productlevel') AS VARCHAR))

-- ===== BEGIN XML OUTPUT ===== --
SELECT @strXML = '  <Method type="Security" name="SQL Server Version Information">
    <!-- Procedure and description of the item -->
    <Procedure>Determine if the latest hotfixes are installed on the SQL Server</Procedure>
    <!-- Any findings -->
    <Results>
      <Result hidden="false">' + @strInfo2 + '</Result>
      <Result hidden="false">' + @strInfo1 + '</Result>
'

SET @strRecTtl = '    </Results>
    <!-- Recommendations to correct the problem -->
    <Recommendations>
'
SET @strRecTtlEnd = '    </Recommendations>
  </Method>'

SET @strFinding = ''
SET @strRecomendations = '      <Recommendation>None</Recommendation>
'
IF @SQL2K5 = 1 
BEGIN
	SELECT @strFinding =
		CASE
			WHEN @edNum < 2047 THEN '      <Result hidden="false">The SQL Server does not have the first service pack (SP1) installed.</Result>
'
			WHEN @edNum >= 2047 AND @edNum < 2153 THEN '      <Result hidden="false">The SQL Server does not have a Hotfix (KB918222) installed.</Result>
'
			ELSE ''
		END
	SELECT @strRecomendations =
		CASE
			WHEN @edNum < 2047 THEN '      <Recommendation>Client should install the latest service pack.</Recommendation>
'
			WHEN @edNum >= 2047 AND @edNum < 2153 THEN '      <Recommendation>Client should install Hotfix (KB918222 http://support.microsoft.com/kb/918222).</Recommendation>
'
			ELSE '      <Recommendation>None</Recommendation>
'
		END
END	
ELSE
BEGIN
	IF @strInfo3 <> 'SP4'
	BEGIN
		SELECT @strFinding = '      <Result hidden="false">The SQL Server does not have the latest service pack (SP4) installed.</Result>
'
		SELECT @strRecomendations = '      <Recommendation>Client should install the latest service pack which is SP4.</Recommendation>
'
	END	
	
END

SET @strXML = @strXML + @strFinding
SET @strXML = @strXML + @strRecTtl
SET @strXML = @strXML + @strRecomendations
SELECT @strXML = @strXML + @strRecTtlEnd
select @res2 = @strXML
-- ===== END XML OUTPUT ===== --

----------------------------------------------------------------------
-- (security) get the account that sql server is running as
----------------------------------------------------------------------
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'SYSTEM\CurrentControlSet\Services\MSSQLSERVER',N'Objectname', @strInfo1 output, 'no_output'

-- ===== BEGIN XML OUTPUT ===== --
SELECT @strXML = '  <Method type="Security" name="SQL Server Service Account">
    <!-- Procedure and description of the item -->
    <Procedure>Verify that SQL Server is not running as the local System account.</Procedure>
    <!-- Any findings -->
    <Results>
      <Result hidden="true">Objectname=' + @strInfo1 + '</Result>
'
IF @strInfo1 = 'LocalSystem'
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">The SQL Server is configured to use the local System account.</Result>
'
END
ELSE
  SELECT @strXML = @strXML + '      <Result hidden="false">The SQL Server is configured to login as the ' + @strInfo1 + ' user. Confirm that the rights of this user are appropriate.  For example, they are not Domain Administrators.</Result>
'
SELECT @strXML = @strXML + '    </Results>
  </Method>'
select @res3 = @strXML
-- ===== END XML OUTPUT ===== --


----------------------------------------------------------------------
-- (security) check for blank or joe passwords
----------------------------------------------------------------------
-- clear variables
SELECT @strInfo1 = '' -- Blank pwd accounts
SELECT @strInfo2 = '' -- Joe pwd accounts

IF @SQL2K5 = 1
BEGIN
	SELECT @strInfo1 = @strInfo1 + name  + '
'
	FROM master.sys.sql_logins
	WHERE PWDCOMPARE ('',password_hash) = 1  

	SELECT @strInfo2 = @strInfo2 + s.name + '
'
	FROM master.sys.sql_logins s
	WHERE pwdcompare(rtrim(s.name), s.password_hash) = 1
END
ELSE
BEGIN
	SELECT @strInfo1 = @strInfo1 + name  + '
'
	FROM master..sysxlogins 
	WHERE password is null
	 AND name NOT LIKE '%\%'
	 
	SELECT @strInfo2 = @strInfo2 + s.name + '
'
	FROM sysxlogins s
	WHERE pwdcompare(rtrim(s.name), s.password) = 1
END
---- ===== BEGIN XML OUTPUT (nullpass) ===== --
SELECT @strXML = '  <Method type="Security" name="Blank Passwords">
    <!-- Procedure and description of the item -->
    <Procedure>Determine if any SQL Server accounts are using blank or Joe passwords.</Procedure>
    <!-- Any findings -->
    <Results>
'
IF @SQL2K5 = 1
BEGIN
	SET @strXML = @strXML + '
      <Result hidden="false">Inquire with DB Administrator if SA password was reset to a known password for emergency use?</Result>
'
END 

IF @strInfo1 > ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">The following accounts were found to be using blank passwords:
' + @strInfo1 + '</Result>
'
END

IF @strInfo2 > ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">The following accounts were found to be using their username as the password:
' + @strInfo2 + '</Result>
'
END

IF @strInfo1 = '' and @strInfo2 = ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">All SQL Server accounts are using passwords.</Result>
'
END

SELECT @strXML = @strXML + '    </Results>
  </Method>'
select @res4 = @strXML
---- ===== END XML OUTPUT (nullpass) ===== --

----------------------------------------------------------------------
-- (security) check for password policy being applied to users
-- This section only applies to SQL Server 2005
----------------------------------------------------------------------
-- clear variables
SELECT @strInfo1 = '' -- Password Policy applies = off

IF @SQL2K5 = 1
BEGIN
	SELECT @strInfo1 = @strInfo1 + name  + '
'
	FROM sys.sql_logins
	WHERE is_policy_checked = 0 -- means policy does not apply

---- ===== BEGIN XML OUTPUT (nullpass) ===== --
SELECT @strXML = '  <Method type="Security" name="SQL Accounts Password Policy">
    <!-- Procedure and description of the item -->
    <Procedure>Determine if any SQL Server accounts do not use Windows password policy.</Procedure>
    <!-- Any findings -->
    <Results>
'

IF @strInfo1 <> ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">The following accounts were found to not use password policy:
' + @strInfo1 + '</Result>
'
END
ELSE
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">Client is currently applying Windows password policy to all accounts.</Result>
'
END

SELECT @strXML = @strXML + '    </Results>
  </Method>'
select @res5 = @strXML
END
---- ===== END XML OUTPUT (nullpass) ===== --


----------------------------------------------------------------------
-- (info) get databases on the server
----------------------------------------------------------------------
-- clear variables
SELECT @strInfo1 = ''
SELECT @strInfo2 = ''
SELECT @strInfo3 = ''

SELECT @strInfo1 = @strInfo1 + name + ' - ' + filename + '
'
  FROM master.dbo.sysdatabases
  WHERE name NOT LIKE 'tempdb'
  ORDER BY name
SELECT @strInfo2 = @strInfo2 + name + ', '
  FROM master.dbo.sysdatabases
  WHERE name NOT LIKE 'tempdb' and filename like('C:\%')
  ORDER BY name
  
SELECT @strInfo3 = @strInfo3 + name + '
'
  FROM master.dbo.sysdatabases
  WHERE name IN ('pubs', 'Northwind')

-- ===== BEGIN XML OUTPUT (databases and path) ===== --
SELECT @strXML = '  <Method type="Info" name="Server Databases">
    <!-- Procedure and description of the item -->
    <Procedure>List the databases available on the server and verify that all default databases have been removed.</Procedure>
    <!-- Any findings -->
    <Results>
      <Result hidden="false">' + @strInfo1 + '</Result>
'
IF @strInfo2 > ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">The following databases are located on the C:\ drive:
' + @strInfo2 + '</Result>
'
END
IF @strInfo3 > ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">The following default databases still exist on the server:
' + @strInfo3 + '</Result>
'
END

SELECT @strXML = @strXML + '    </Results>
  </Method>'
select @res6 = @strXML
-- ===== END XML OUTPUT (databases and path) ===== --

----------------------------------------------------------------------
-- Authentication mode
-- xp_loginconfig will work too...
----------------------------------------------------------------------
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\MSSQLServer',N'LoginMode', @intValue output, 'no_output'

-- ===== BEGIN XML OUTPUT (Authentication) ===== --
SELECT @strXML = '  <Method type="Security" name="Authentication Mode">
    <!-- Procedure and description of the item -->
    <Procedure>Determine the authentication mode used for connecting to SQL Server</Procedure>
    <!-- Any findings -->
    <Results>
      <Result hidden="true">LoginMode=' + CAST(@intValue AS VARCHAR) + '</Result>
'

IF @intValue = 1
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">Windows only authentication mode is selected</Result>
    </Results>
    <!-- Recommendations to correct the problem -->
    <Recommendations>
      <Recommendation>None</Recommendation>
'
END
ELSE
  IF @intValue = 2
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">Mixed mode authentication (SQL Server and Windows) is selected</Result>
    </Results>
'
END
ELSE
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false" type="error">Failed to retrieve SQL Server Authentication Settings!  Verify manually.</Result>
    </Results>
'
END
SELECT @strXML = @strXML + '  </Method>'
select @res7 = @strXML
-- ===== END XML OUTPUT (Authentication) ===== --

----------------------------------------------------------------------
-- Auditing
-- NONE == 0
-- SUCCESS == 1
-- FAILURE == 2
-- ALL == 3
----------------------------------------------------------------------
IF (charindex('\',@@SERVERNAME)=0)
  SET @RegistryPath = 'Software\Microsoft\MSSQLServer\MSSQLServer'
ELSE
  SET @RegistryPath = 'Software\Microsoft\Microsoft SQL Server\' + 
    RIGHT(@@SERVERNAME,LEN(@@SERVERNAME)-CHARINDEX('\',@@SERVERNAME)) +
    '\MSSQLServer'

exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',@RegistryPath,N'AuditLevel', @intValue output, 'no_output'

-- ===== BEGIN XML OUTPUT (Auditing) ===== --
SELECT @strXML = '  <Method type="Security" name="Audit Level">
    <!-- Procedure and description of the item -->
    <Procedure>Determine what level of auditing is enabled on the SQL Server.</Procedure>
    <!-- Any findings -->
    <Results>
      <Result hidden="true">AuditLevel=' + CAST(@intValue AS VARCHAR) + '</Result>
      <Result hidden="false">Client is currently logging ' +
CASE @intValue
	 WHEN 0 THEN 'no'
	 WHEN 1 THEN 'success'
	 WHEN 2 THEN 'failure'
	 WHEN 3 THEN 'all'
END
+ ' audit events.</Result>
'

IF (@intValue < 2)
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">Logging of failed user access requests is not enabled</Result>
    </Results>
'
END
ELSE
  SELECT @strXML = @strXML + '      <Result hidden="false">Client is logging failed user access requests.</Result>
    </Results>
'

SELECT @strXML = @strXML + '</Method>'
select @res8 = @strXML
-- ===== END XML OUTPUT (Auditing) ===== --

----------------------------------------------------------------------
-- database object permissions
-- code based on http://www.planet-source-code.com/vb/scripts/ShowCode.asp?txtCodeId=277&lngWId=5
----------------------------------------------------------------------
-- clear variables
SELECT @strInfo1 = ''

--use msdb;
--SELECT @strInfo1 = @strInfo1 + sysusers.name + ', ' +
--CASE protecttype 
--	 WHEN 204 THEN 'GRANT_W_GRANT'
--	 WHEN 205 THEN 'GRANT'
--	 WHEN 206 THEN 'REVOKE'
-- ELSE 'Unknown'
--END
--+ ', ' +

SELECT @strInfo1 = @strInfo1 + sysobjects.name + ' with protect type ' + 
CASE protecttype 
         WHEN 204 THEN 'GRANT_W_GRANT' 
         WHEN 205 THEN 'GRANT' 
         WHEN 206 THEN 'REVOKE' 
 ELSE 'Unknown' 
END 
+ ' 
' +
CASE action
	 WHEN 193 THEN 'SELECT'
	 WHEN 195 THEN 'INSERT'
	 WHEN 196 THEN 'DELETE'
	 WHEN 197 THEN 'UPDATE'
	 WHEN 26 THEN 'REFERENCE'
	 WHEN 224 THEN 'EXECUTE'
 ELSE 'Unknown'
END 
+ ', ' + sysobjects.name + '
'
FROM master.dbo.sysprotects, master.dbo.sysobjects, master.dbo.sysusers
WHERE sysobjects.id = sysprotects.id 
AND sysprotects.action IN (193, 195, 196, 197, 224, 26) 
AND sysprotects.uid = sysusers.uid
AND sysusers.name = 'public'
AND sysobjects.name IN ('sp_add_job','sp_add_jobstep','sp_add_jobserver','sp_start_job',
	'mswebtasks','RTblDBMProps')
ORDER BY sysusers.name, sysobjects.xtype, sysobjects.name


-- ===== BEGIN XML OUTPUT (Permissions) ===== --
SELECT @strXML = '  <Method type="Info" name="Object Permissions">
    <!-- Procedure and description of the item -->
    <Procedure>Determine if access has been restricted to potentially dangerous system objects and stored procedures.</Procedure>
    <!-- Any findings -->
    <Results>
'
IF @strInfo1 > ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">The public role has unnecessary access to system objects and/or procedures:
' + @strInfo1 + '</Result>
    </Results>
'
END
ELSE
    SELECT @strXML = @strXML + '      <Result hidden="false">Public access to system objects and/or procedures has been restricted .</Result>
    </Results>
'

SELECT @strXML = @strXML + '</Method>'
select @res9 = @strXML
-- ===== END XML OUTPUT (Permissions) ===== --

----------------------------------------------------------------------
-- Public access to extended procedures
----------------------------------------------------------------------
-- clear variables
SELECT @strInfo1 = ''


SELECT @strInfo1 = @strInfo1 + sysobjects.name + '
'
FROM master.dbo.sysobjects, master.dbo.sysprotects
WHERE sysprotects.uid = 0
  AND xtype IN ('X','P')
  AND name like 'xp_%'
  AND sysobjects.id = sysprotects.id
ORDER BY name

-- ===== BEGIN XML OUTPUT (ExtProc) ===== --
SELECT @strXML = '  <Method type="Info" name="Public Access to Extended Procedures">
    <!-- Procedure and description of the item -->
    <Procedure>Determine public access to extended procedures.</Procedure>
    <!-- Any findings -->
    <Results>
'
IF @strInfo1 > ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">The public role has unnecessary access to extended procedures:
' + @strInfo1 + '</Result>
    </Results>
'
END
ELSE
    SELECT @strXML = @strXML + '      <Result hidden="false">Public access to all extended procedures has been restricted .</Result>
    </Results>
'

SELECT @strXML = @strXML + '</Method>'
select @res10 = @strXML
-- ===== END XML OUTPUT (ExtProc) ===== --

----------------------------------------------------------------------
-- (info) Various SQL Server settings
----------------------------------------------------------------------
-- (performance) determine affinity mask - 0 makes use of all processors and is best performance
SELECT @strInfo1 = (SELECT value as 'affinity mask' FROM master.dbo.sysconfigures WHERE config = 1535)

-- (config) allow updates to system tables
-- (ref) http://msdn.microsoft.com/library/en-us/adminsql/ad_config_3kxa.asp
SELECT @strInfo2 = (SELECT value as 'allow updates' FROM master.dbo.sysconfigures WHERE config = 102)

-- (security) allow remote sql servers to connect
-- (ref) http://msdn.microsoft.com/library/en-us/adminsql/ad_config_7t4e.asp?frame=true
SELECT @strInfo3 = (SELECT value as 'remote sql' FROM master.dbo.sysconfigures WHERE config = 117)


-- ===== BEGIN XML OUTPUT (settings) ===== --
SELECT @strXML = '  <Method type="Info" name="SQL Server Settings">
    <!-- Procedure and description of the item -->
    <Procedure>Verify that various SQL Server settings are configured for additional security.</Procedure>
    <!-- Any findings -->
    <Results>
      <Result hidden="true">affinity mask=' + @strInfo1 + '</Result>
      <Result hidden="true">allow updates=' + @strInfo2 + '</Result>
      <Result hidden="true">remote access=' + @strInfo3 + '</Result>
'
IF @strInfo2 = 1
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">Direct updates can be made to system tables.</Result>
'
END
IF @strInfo3 = 1
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">Remote SQL Servers are allowed to execute stored procedures.</Result>
'
END


SELECT @strXML = @strXML + '    </Results>
  </Method>'
select @res11 = @strXML
-- ===== END XML OUTPUT (settings) ===== --

----------------------------------------------------------------------
-- AdHoc Queries
----------------------------------------------------------------------
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\MSSQLServer',N'LoginMode', @intValue output, 'no_output'

-- ===== BEGIN XML OUTPUT (AdHoc) ===== --
SELECT @strXML = '  <Method type="Security" name="Ad Hoc Queries">
    <!-- Procedure and description of the item -->
    <Procedure>Determine if Ad hoc queries are enabled on the SQL Server.  Ad hoc queries (using the OPENROWSET keyword) can be used by attackers to target other data sources.</Procedure>
    <!-- Any findings -->
    <Results>
'
-- Get data from reg
-- MRA: changed to show these in a column
SELECT @strInfo1 = ''
SELECT @intSum = 0
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Providers\SQLOLEDB',N'DisallowAdhocAccess', @intSum output, 'no_output'
IF @intSum = 0
  SELECT @strInfo1 = @strInfo1 + 'SQLOLEDB 
'
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Providers\Microsoft.Jet.Oledb.4.0',N'DisallowAdhocAccess', @intSum output, 'no_output'
IF @intSum = 0
  SELECT @strInfo1 = @strInfo1 + 'Microsoft.Jet.Oledb.4.0 
'
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Providers\MSDAORA',N'DisallowAdhocAccess', @intSum output, 'no_output'
IF @intSum = 0
  SELECT @strInfo1 = @strInfo1 + 'MSDAORA 
'
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Providers\ADSDSObject',N'DisallowAdhocAccess', @intSum output, 'no_output'
IF @intSum = 0
  SELECT @strInfo1 = @strInfo1 + 'ADSDSObject 
'
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Providers\DB2OLEDB',N'DisallowAdhocAccess', @intSum output, 'no_output'
IF @intSum = 0
  SELECT @strInfo1 = @strInfo1 + 'DB2OLEDB 
'
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Providers\MSIDXS',N'DisallowAdhocAccess', @intSum output, 'no_output'
IF @intSum = 0
  SELECT @strInfo1 = @strInfo1 + 'MSIDXS 
'
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Providers\MSQLImpProv',N'DisallowAdhocAccess', @intSum output, 'no_output'
IF @intSum = 0
  SELECT @strInfo1 = @strInfo1 + 'MSQLImpProv 
'
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Providers\MSSEARCHSQL',N'DisallowAdhocAccess', @intSum output, 'no_output'
IF @intSum = 0
  SELECT @strInfo1 = @strInfo1 + 'MSSEARCHSQL 
'
exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\Providers\MSDASQL',N'DisallowAdhocAccess', @intSum output, 'no_output'
IF @intSum = 0
  SELECT @strInfo1 = @strInfo1 + 'MSDASQL 
'

IF @strInfo1 > ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">Ad hoc queries are allowed on some data providers.  These data providers are listed below:
' + @strInfo1 + '</Result>
    </Results>
'
END
ELSE
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">Ad hoc queries are disabled on all providers.</Result>
    </Results>
'
END
SELECT @strXML = @strXML + '</Method>'
select @res12 = @strXML
-- ===== END XML OUTPUT (Adhoc) ===== --

----------------------------------------------------------------------
-- (info) Additional Server Configuration 
-- SQL2K5 ONLY
----------------------------------------------------------------------
-- Clear variables
IF @SQL2K5 = 1 
BEGIN
SELECT @strInfo1 = ''
SET @strInfo2 = 'None'

-- Check CLR Integration enabled setting
SELECT @strInfo1 = @strInfo1 + '	CLR Integration = ON
' from sys.configurations where name ='clr enabled' AND value = 1

-- Check DAC
SELECT @strInfo1 = @strInfo1 + '	DAC (Remote Admin Conn.) = ON
' from sys.configurations where name ='remote admin connections' AND value = 1

-- Check Database Mail
SELECT @strInfo1 = @strInfo1 + '	Databse Mail = ON
' from sys.configurations where name ='Database Mail XP''s' AND value = 1

-- Check SQL Mail
SELECT @strInfo1 = @strInfo1 + '	SQL Mail = ON
' from sys.configurations where name ='SQL Mail XP''s' AND value = 1

-- Check OLE Automation
SELECT @strInfo1 = @strInfo1 + '	OLE Automation = ON
' from sys.configurations where name ='Ole Automation Procedures' AND value = 1

-- Check Web Assitant
SELECT @strInfo1 = @strInfo1 + '	Web Assistant = ON
' from sys.configurations where name ='Web Assistant Procedures' AND value = 1

-- Check xp_cmdshell, this might be covered under extended procedures 
SELECT @strInfo1 = @strInfo1 + '	xp_cmdshell = ON
' from sys.configurations where name ='xp_cmdshell' AND value = 1

-- Check Ad Hoc Queries 
SELECT @strInfo1 = @strInfo1 + '	Ad Hoc Distributed Queries = ON
' from sys.configurations where name ='Ad Hoc Distributed Queries' AND value = 1

-- ===== BEGIN XML OUTPUT (settings) ===== --
SELECT @strXML = '  <Method type="Info" name="SQL Server Additional Settings">
    <!-- Procedure and description of the item -->
    <Procedure>Determine if the following additional features have been enabled; these are disabled by default: Ad Hoc Distributed Queries, CLR Integration, DAC (Remote Admin Conn.), Database Mail, SQL Mail, OLE Automation, Web Assistant, and xp_cmdshell</Procedure>
    <!-- Any findings -->
    <Results>
'
IF @strInfo1 <> ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">Listed below are the additional enabled settings:
' + @strInfo1 + '</Result>
    </Results>
'
END
ELSE
    SELECT @strXML = @strXML + '      <Result hidden="false">None of the critical settings have been enabled!</Result>
    </Results>
'

SELECT @strXML = @strXML + '</Method>'
select @res13 = @strXML
END
-- ===== END XML OUTPUT (Additional Server Configuration) ===== --


----------------------------------------------------------------------
-- (info) C2 Audit Mode
-- SQL2K5 ONLY
-- This audit mode creates numerous audit log files to both failed and 
-- successful attempts to access statements and objects.  The SQL server 
-- continuosly  creates files until directory is full and then 
-- the SQL server shuts down.
----------------------------------------------------------------------
-- Clear variables
IF @SQL2K5 = 1 
BEGIN
SELECT @strInfo1 = ''
SET @strInfo2 = 'None'

-- Check CLR Integration enabled setting
SELECT @strInfo1 = @strInfo1 + '	C2 Audit Mode has been enabled.
' from sys.configurations where name ='c2 audit mode' AND value = 1

-- ===== BEGIN XML OUTPUT (settings) ===== --
SELECT @strXML = '  <Method type="Info" name="SQL Server C2 Audit Log">
    <!-- Procedure and description of the item -->
    <Procedure>Determine if C2 Audit Mode has been enabled.</Procedure>
    <!-- Any findings -->
    <Results>
'
IF @strInfo1 <> ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">' + @strInfo1 + '</Result>
    </Results>
'
END
ELSE
    SELECT @strXML = @strXML + '      <Result hidden="false">C2 Audit Mode logging has been disabled!</Result>
    </Results>
'

SELECT @strXML = @strXML + '</Method>'
select @res14 = @strXML
END
-- ===== END XML OUTPUT (C2 Audit Mode) ===== --


----------------------------------------------------------------------
-- (info) Recent backups
----------------------------------------------------------------------
-- Clear variables
SELECT @strInfo1 = ''

SELECT @strInfo1 = @strInfo1 + database_name + ' - ' + 
        convert(varchar(50),backup_finish_date,120) + '
'
  FROM msdb.dbo.backupset
WHERE backup_set_uuid IN
  (SELECT TOP 20 backup_set_uuid
    FROM msdb.dbo.backupset
    ORDER BY backup_finish_date DESC)

-- ===== BEGIN XML OUTPUT (settings) ===== --
SELECT @strXML = '  <Method type="Info" name="SQL Server Backups">
    <!-- Procedure and description of the item -->
    <Procedure>Determine if recent backups have been performed on the database.</Procedure>
    <!-- Any findings -->
    <Results>
'
IF @strInfo1 > ''
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">Listed below are the last 20 database backups:
' + @strInfo1 + '</Result>
    </Results>
'
END
ELSE
    SELECT @strXML = @strXML + '      <Result hidden="false">No database backups have been performed!</Result>
    </Results>
'

SELECT @strXML = @strXML + '</Method>'
select @res15 = @strXML
-- ===== END XML OUTPUT (Backup) ===== --

----------------------------------------------------------------------
-- get the membership of each role on the server
----------------------------------------------------------------------
DECLARE @databaseItr int
DECLARE @databaseName varchar(50)
DECLARE @tempSQL nvarchar(4000)

CREATE TABLE #RoleUserTemp
(
databaseName varchar(50),
roleName sysname,
username sysname,
userSID varbinary(85)
)
CREATE TABLE #DatabaseTemp
(
databaseIndex int IDENTITY(1,1),
databaseName varchar(50)
)

INSERT INTO #RoleUserTemp (roleName, username, userSID)
EXEC dbo.sp_helpsrvrolemember

UPDATE #RoleUserTemp
SET databaseName = '&lt;system&gt;'
WHERE databaseName IS NULL

INSERT INTO #DatabaseTemp (databaseName)
SELECT name FROM master.dbo.sysdatabases
SET @databaseItr = @@ROWCOUNT
--Iterate through databases
WHILE @databaseItr > 0
BEGIN
	--Get database name from temp table
	SET @databaseName = (SELECT databaseName FROM #DatabaseTemp WHERE databaseIndex = @databaseItr)
	--Get role membership for each role in this database
	SET @tempSQL = 'INSERT INTO #RoleUserTemp (roleName, username, userSID)
	EXEC [' + @databaseName + '].dbo.sp_helprolemember'
	EXEC sp_executesql @tempSQL
	--Set database name
	UPDATE #RoleUserTemp
	SET databaseName = @databaseName
	WHERE databaseName IS NULL
	SET @databaseItr = @databaseItr - 1
END

SELECT @strInfo1 = ''

SELECT @strInfo1 = @strInfo1 + (roleName + ' (' + databaseName + ') - ' + username) + '
'
	FROM #RoleUserTemp
	ORDER BY roleName

-- ===== BEGIN XML OUTPUT ===== --
SELECT @strXML = '  <Method type="Security" name="Role Membership">
    <!-- Procedure and description of the item -->
    <Procedure>Verify that user membership in roles is appropriate.</Procedure>
    <!-- Any findings -->
    <Results>
'
SELECT @strXML = @strXML + '      <Result hidden="false">Role membership [role (database) - username]:
' + @strInfo1 + '</Result>
    </Results>
'

SELECT @strXML = @strXML + '</Method>'
select @res16 = @strXML

DROP TABLE #DatabaseTemp
DROP TABLE #RoleUserTemp
-- ===== END XML OUTPUT ===== --

----------------------------------------------------------------------
-- (security) System Objects and Procedures
----------------------------------------------------------------------
-- Clear variables
SELECT @strInfo1 = ''
SELECT @strInfo2 = ''

SELECT @strInfo1 = @strInfo1 + value FROM master.dbo.sysconfigures WHERE config = 102


SELECT @strInfo2 = @strInfo2 + value FROM master.dbo.sysconfigures WHERE config = 1547

-- ===== BEGIN XML OUTPUT (settings) ===== --
SELECT @strXML = '  <Method type="Info" name="System Objects and Procedures">
    <!-- Procedure and description of the item -->
    <Procedure>Determine if the server has been configured to allow direct modifications to the system catalog or does not scan for startup procedures.</Procedure>
    <!-- Any findings -->
    <Results>
'

IF @strInfo1 = 0
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">Direct modifications to the system catalog are not allowed.</Result>
'
END

ELSE
    SELECT @strXML = @strXML + '      <Result hidden="false">Direct modifications to the system catalog are allowed.</Result>
'

IF @strInfo2 = 0
BEGIN
  SELECT @strXML = @strXML + '      <Result hidden="false">The server is configured not to scan for startup procedures.</Result>
    </Results>
'
END

ELSE
    SELECT @strXML = @strXML + '      <Result hidden="false">The server is configured to scan for startup procedures.</Result>
      </Results>
'

SELECT @strXML = @strXML + '</Method>'
select @res17 = @strXML
-- ===== END XML OUTPUT (System Objects) ===== --

----------------------------------------------------------------------
-- Connections to Remote Servers
----------------------------------------------------------------------
-- clear variables
SELECT @strInfo1 = ''
SELECT @location = ''

-- Determine if the location of the server is set to NULL i.e the server is local.
-- Must do this first, if the location is pulled with the rest of the server information and it is null, this portion of the script will not display properly
SELECT @location = @location + location FROM master.dbo.sysservers

-- Obtain server information: Name, product used, and data source
SELECT @strInfo1 = @strInfo1 + 'Server Name: "' + srvname + '"      Server Product: "' + srvproduct + '"      Data Source: "' + datasource + '"' FROM master.dbo.sysservers

-- ===== BEGIN XML OUTPUT (Remote Servers) ===== --
SELECT @strXML = '  <Method type="Info" name="Connections to Remote Servers">
    <!-- Procedure and description of the item -->
    <Procedure>Display local and linked servers.</Procedure>
    <!-- Any findings -->
    <Results>
'

-- If the location is not NULL, linked servers are present
IF @location > ''
BEGIN
    SELECT @strXML = @strXML + '      <Result hidden="false">Local and linked server(s) are present:
' + @strInfo1 + @location + '</Result>
    </Results>
'
END

-- If the location of the server is NULL, only local servers are present
ELSE
  SELECT @strXML = @strXML + '      <Result hidden="false">Only local server(s) are present:
' + @strInfo1 + '</Result>
    </Results>
'
SELECT @intValue = 0
SELECT @strXML = @strXML + '</Method>'
select @res18 = @strXML
-- ===== END XML OUTPUT (Remote Servers) ===== --


-- (security) SQL Server Agent Info
-- Applies to SQL 2000 only "http://technet.microsoft.com/de-de/library/microsoft.sqlserver.management.smo.agent.jobserver.sysadminonly(sql.90).aspx"
SELECT @strXML = @strXML + '  <Method type="Security" name="SQL Server Agent Info">
    <!-- Procedure and description of the item -->
    <Procedure>Determine whether CmdExec and ActiveX command rights have been restricted to "sysadmin" only (SQL 2000 only)</Procedure>
    <!-- Any findings -->
    <Results>'

IF @SQL2K5 = 1
BEGIN
   SELECT @strXML = @strXML + 'N/A'

   SELECT @strXML = @strXML + '      <Result hidden="false">N/A- Applies to SQL 2000 only.</Result>'

END

IF @SQL2K5 = 0 
BEGIN
   exec @intReturn = master.dbo.xp_instance_regread N'HKEY_LOCAL_MACHINE',N'Software\Microsoft\MSSQLServer\SQLServerAgent',N'SysAdminOnly', @intValue output, 'no_output'
   SELECT @strXML = @strXML + '  SysAdminOnly property - ' + CAST(@intValue AS VARCHAR) + ''

   IF @intValue = 0
   BEGIN
     SELECT @strXML = @strXML + '      <Result hidden="false">CmdExec and ActiveX command rights have not been restricted to SysAdmin only.</Result>
       '
   END

   ELSE
   BEGIN
     SELECT @strXML = @strXML + '      <Result hidden="false">CmdExec and ActiveX command rights have been restricted to SysAdmin only.</Result>
       '
   END
END

SELECT @strXML = @strXML + '      
    </Results>
  </Method>'
select @res19 = @strXML

-- Finish up the sql server xml output
select @res20 = '
</Methods>'

select @res1 + @res2 + @res3 + @res4 + @res5 + @res6 + @res7 + @res8 + @res9 + @res10
 + @res11 + @res12 + @res13 + @res14 + @res15 + @res16 + @res17 + @res18 + @res19 + @res20

