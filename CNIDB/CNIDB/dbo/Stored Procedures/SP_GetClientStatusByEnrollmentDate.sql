CREATE PROCEDURE [dbo].[SP_GetClientStatusByEnrollmentDate] 
    @enrollmentStartDate DATE,  
    @enrollmentEndDate DATE
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        NCAID,
        CASE 
            WHEN LDIMP = 0 THEN 'Active'
            WHEN LDIMP = 1 THEN 'Hold'
            WHEN LDIMP = 3 THEN 'Done'
            WHEN LDIMP = 4 THEN 'Rejected'
            WHEN LDIMP = 5 THEN 'Complete'
            WHEN LDIMP = 6 THEN 'CLG'
            WHEN LDIMP = 7 THEN 'CA'
            WHEN LDIMP = 8 THEN 'Processing'
            ELSE 'Unknown'
        END AS Status,
        CASE 
            WHEN LDIMP = 1 THEN INOTE
            WHEN LDIMP = 4 THEN INOTE
            ELSE NULL
        END AS INOTE
    FROM 
        SETUPCLT
    WHERE 
        ACQDTE BETWEEN @enrollmentStartDate AND @enrollmentEndDate
        AND COMP IN ('AME-718', 'AME-710');
END;