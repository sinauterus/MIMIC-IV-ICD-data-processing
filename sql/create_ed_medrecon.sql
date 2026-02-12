-- Create the ed schema if it does not already exist
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'ed')
BEGIN
    EXEC('CREATE SCHEMA ed');
END
GO

-- Create the Medrecon table in the ed schema
CREATE TABLE ed.Medrecon (
    subject_id      INTEGER       NOT NULL,
    stay_id         INTEGER       NOT NULL,
    charttime       DATETIME2(0)  NULL,
    name            VARCHAR(255)  NULL,
    gsn             VARCHAR(10)   NULL,
    ndc             VARCHAR(12)   NULL,
    etc_rn          SMALLINT      NOT NULL,
    etccode         VARCHAR(8)    NULL,
    etcdescription  VARCHAR(255)  NULL
);
GO
