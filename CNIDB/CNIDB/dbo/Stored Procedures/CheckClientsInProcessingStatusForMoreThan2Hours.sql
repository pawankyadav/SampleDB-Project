
-- ====================================================================================
-- Project       : ATLS-2402 
-- Description   : SP to Check for Clients whose status is stuck in 'Processing' status
--                 for more than 2 hours
-- Developer     : Ravi Yaragal
-- Created Date  : 01/16/2025
-- ====================================================================================
-- Change History
-- ====================================================================================
-- Date          Author             Description
-- ------------  ------------------ ---------------------------------------------------
-- 01/16/2025    Ravi Yaragal       Initial creation.
-- ====================================================================================

CREATE   PROCEDURE [dbo].[CheckClientsInProcessingStatusForMoreThan2Hours]
AS
BEGIN
    SET NOCOUNT ON;

    -- CTE to find the latest status for each client
    WITH LatestStatus AS (
        SELECT 
            sst.SetupCltId,
            MAX(sst.StatusDate) AS LatestStatusDate
        FROM setupstatustracking sst
        GROUP BY sst.SetupCltId
    )
    SELECT 
        sc.supid AS Supid,
        sc.LDIMP AS LDIMP,
        sc.SubmittedBy AS SubmittedBy,  
        ISNULL(sst.StatusId, -1) AS StatusId, -- Use -1 for clients without a matching record
        ISNULL(sst.StatusDate, '1900-01-01') AS StatusDate -- Default to a placeholder date for no records
    FROM setupclt sc
    LEFT JOIN LatestStatus ls 
        ON sc.supid = ls.SetupCltId
    LEFT JOIN setupstatustracking sst 
        ON sst.SetupCltId = ls.SetupCltId 
        AND sst.StatusDate = ls.LatestStatusDate
    WHERE sc.LDIMP = 8
      AND (
          sst.StatusId = 8 
          AND sst.StatusDate <= DATEADD(HOUR, -2, GETDATE()) -- Clients in "Processing" for > 2 hours
          OR sst.StatusId IS NULL -- Include clients with no tracking records
      );
END;