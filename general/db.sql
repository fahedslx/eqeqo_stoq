-- SEARCH AND REPLACE THIS DB NAME: 'cc';

SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'cc';
SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'cc';
DROP DATABASE IF EXISTS cc;

CREATE DATABASE cc;

\c cc;

DROP SCHEMA public CASCADE;
