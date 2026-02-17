CREATE TYPE [dbo].[AffCreditorMappingTVP] AS TABLE (
    [MappingId]         INT            NULL,
    [AffSourceName]     NVARCHAR (MAX) NULL,
    [AffCreditorId]     NVARCHAR (MAX) NULL,
    [AffCreditorName]   NVARCHAR (MAX) NULL,
    [AtlasCreditorId]   INT            NULL,
    [AtlasCreditorName] NVARCHAR (MAX) NULL);

