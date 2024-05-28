SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'cholitochill';
SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'cholitochill';
DROP DATABASE IF EXISTS cholitochill;

CREATE DATABASE cholitochill;

\c cholitochill;

DROP SCHEMA public CASCADE;
