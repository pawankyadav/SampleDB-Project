
create procedure [dbo].[sp_DumpRoleMembership]
as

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
SET databaseName = '<system>'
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

SELECT databaseName, roleName, username FROM #RoleUserTemp

DROP TABLE #DatabaseTemp
DROP TABLE #RoleUserTemp
