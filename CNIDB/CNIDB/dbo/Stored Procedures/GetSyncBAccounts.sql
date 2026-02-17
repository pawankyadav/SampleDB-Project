

CREATE PROCEDURE [dbo].[GetSyncBAccounts] 
@percent decimal,
@numDays int


AS

SET NOCOUNT ON;


SELECT
CLIENTS.CLTID, CLIENTS.fname, CLIENTS.lname, CLIENTS.setupfee, CREDITORS.crbal, CREDITORS.cractno, CREDITORS.crespdte, 
CLIENTS.dteldrec, CREDITORS.crname, CLIENTS.cancel, CREDITORS.status, cast(100.0*CLIENTS.setupfee/CREDITORS.crbal as decimal(6,2)) AS ReservePercent, 
IsNull(CREDITORS.crespdte,CLIENTS.dteldrec) as LastPaidDate, DateDiff(d,IsNull(CREDITORS.crespdte,CLIENTS.dteldrec),getDate()) AS DaysSinceLastPaid, 
Max(SFEE.sfdte) AS MaxOfsfdte, max(CK.ckreqdte) as MaxCkdte

FROM 
CLIENTS
INNER JOIN CREDITORS ON CLIENTS.CLTID = CREDITORS.CLTID 
LEFT JOIN SFEE ON CLIENTS.CLTID = SFEE.sfclid
left join ck on CLIENTS.CLTID = ck.CKACTID

where 
CLIENTS.cancel is null
AND CREDITORS.status = 'Active'
AND 100.0*CLIENTS.setupfee/CREDITORS.crbal >= @percent
AND DateDiff(d,IsNull(CREDITORS.crespdte,CLIENTS.dteldrec),getDate()) >= @numDays
and (CREDITORS.crname like '%sync%' or CREDITORS.crname like '%gemb%')

GROUP BY
CLIENTS.CLTID, CLIENTS.fname, CLIENTS.lname, CLIENTS.setupfee, CREDITORS.crbal, CREDITORS.cractno, CREDITORS.crespdte, 
CLIENTS.dteldrec, CREDITORS.crname, CLIENTS.cancel, CREDITORS.status

having
isnull(Max(SFEE.sfdte),getdate()) <= getdate()
and isnull(max(CK.ckreqdte),getdate()) <= getdate()
 

