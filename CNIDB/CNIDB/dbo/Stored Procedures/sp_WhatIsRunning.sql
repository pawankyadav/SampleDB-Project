
create procedure [dbo].[sp_WhatIsRunning]
as

select @@spid as SPID
,session_id
,command
,start_time
,status
,wait_time
,percent_complete
,Time2Complete = (estimated_completion_time / 60000)
,Elapsed = (total_elapsed_time / 60000)
,wait_type
,last_wait_type
,reads
,writes
,logical_reads
from sys.dm_exec_requests
where session_id > 50

