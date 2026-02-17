
create procedure [dbo].[sp_DatabaseLogStatus]
as

select name, log_reuse_wait_desc from sys.databases

