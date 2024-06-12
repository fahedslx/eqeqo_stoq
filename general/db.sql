SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'devdb';
SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'devdb';
DROP DATABASE IF EXISTS devdb;

CREATE DATABASE devdb;

\c devdb;

DROP SCHEMA public CASCADE;
