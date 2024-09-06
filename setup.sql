DO $$
DECLARE
	database_name TEXT := 'cc';  -- Change this value to use another database name
BEGIN
	EXECUTE format('SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = %L', db_name);
	EXECUTE format('DROP DATABASE IF EXISTS %I', db_name);
	EXECUTE format('CREATE DATABASE %I', db_name);
	EXECUTE format('\c %I', db_name);
	EXECUTE 'DROP SCHEMA public CASCADE';

	EXECUTE 'i ''./general/structure.sql''';
	EXECUTE 'i ''./people/structure.sql''';
	EXECUTE 'i ''./storage/structure.sql''';
	EXECUTE 'i ''./manufacturing/structure.sql''';
	EXECUTE 'i ''./money/structure.sql''';
	EXECUTE 'i ''./general/procedures.sql''';
	EXECUTE 'i ''./people/procedures.sql''';
	EXECUTE 'i ''./storage/procedures.sql''';
	EXECUTE 'i ''./manufacturing/procedures.sql''';
	EXECUTE 'i ''./money/procedures.sql''';
	-- EXECUTE 'i ''./test.sql''';
END $$;
