CREATE SCHEMA IF NOT EXISTS staging;

CREATE SCHEMA IF NOT EXISTS analytics;

-- Verify schemas
SELECT schema_name
FROM information_schema.schemata
WHERE schema_name IN ('staging', 'analytics')
ORDER BY schema_name;