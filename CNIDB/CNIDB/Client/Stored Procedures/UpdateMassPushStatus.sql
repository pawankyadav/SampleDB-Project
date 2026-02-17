/************************************************************************************************************************************
CARD :  ATLS-2096 Mass Push
DESC :	Stored Procedure to update the Processing/Failed status and Comment for the List of the Clients
Input:	Requires 3 arguments as input to be passed from the code 
		[@list=>List of SUPID's, @ldimp=>8/2 for Processing/Failed status,@comment=>comment with date time value]
**************************************************************************************************************************************/
---------------------------------------------------------------------------------------------------------------------------------------
-- [sp_UpdateMassPushStatus] Stored Procedure
---------------------------------------------------------------------------------------------------------------------------------------

/*
CREATE TYPE [dbo].[ClientList] AS TABLE(
    [supid] [NVARCHAR](50) not null
);

*/

CREATE PROCEDURE [Client].[UpdateMassPushStatus]
    @list ClientList READONLY,@ldimp nvarchar(30),@comment nvarchar(300)
AS
BEGIN
    update setupclt set LDIMP=@ldimp,comment=@comment where supid in (select SUPID from @list)
END