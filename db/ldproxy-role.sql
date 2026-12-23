-- Creates or updates the role 'ldproxy' that ldproxy uses to access the database cologne_lod2. The
-- role can only read the tables in the schema citydb: it owns nothing, cannot create or change tables
-- and has no access to the file system or programs of the server.
--
-- The database container runs this script after the dump. For another PostgreSQL instance, run it
-- once as a superuser: psql -U postgres -d cologne_lod2 -f ldproxy-role.sql
-- The default password is meant for local use only, another one is set with
-- psql -v ldproxy_password=... and in the environment variable DB_PASSWORD of ldproxy.
\set ON_ERROR_STOP on
\if :{?ldproxy_password}
\else
  \set ldproxy_password ldproxy
\endif

BEGIN;

SELECT NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'ldproxy') AS create_role \gset
\if :create_role
  CREATE ROLE ldproxy;
\endif
ALTER ROLE ldproxy LOGIN PASSWORD :'ldproxy_password'
  NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS CONNECTION LIMIT 200;
-- the role cannot raise this limit itself
ALTER ROLE ldproxy SET temp_file_limit = '10GB';

-- no temporary tables and no connections for other roles
REVOKE ALL ON DATABASE :"DBNAME" FROM PUBLIC;
GRANT CONNECT ON DATABASE :"DBNAME" TO ldproxy;

GRANT USAGE ON SCHEMA citydb TO ldproxy;
GRANT SELECT ON ALL TABLES IN SCHEMA citydb TO ldproxy;

-- by default every role can store large objects in the database
REVOKE EXECUTE ON FUNCTION lo_creat(integer), lo_create(oid), lo_from_bytea(oid, bytea) FROM PUBLIC;

COMMIT;
