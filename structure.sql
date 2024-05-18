SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'cholitochill';
SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'cholitochill';
DROP DATABASE IF EXISTS cholitochill;

CREATE DATABASE cholitochill;

\c cholitochill;

DROP SCHEMA public CASCADE;

CREATE SCHEMA storage;

CREATE TABLE storage.measure_units (
	id SERIAL PRIMARY KEY,
	symbol VARCHAR(10) NOT NULL,
	name VARCHAR(100) NOT NULL,
	description TEXT,
	constraint symbol_unique UNIQUE (symbol)
);

CREATE TABLE storage.measure_equivalences (
	id SERIAL PRIMARY KEY,
	unit_i INTEGER REFERENCES storage.measure_units(id) NOT NULL,
	unit_o INTEGER REFERENCES storage.measure_units(id) NOT NULL,
	quantity NUMERIC(10, 2) NOT NULL,
	constraint unit_i_unit_o_unique UNIQUE (unit_i, unit_o)
);

CREATE TABLE storage.ware_categories (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT,
	constraint ware_categories_name_unique UNIQUE (name)
);

CREATE TABLE storage.wares (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT,
	category_id INTEGER REFERENCES storage.ware_categories(id) NOT NULL,
	basic_unit_id INTEGER REFERENCES storage.measure_units(id) NOT NULL,
	latest_price NUMERIC(10, 2),
	constraint ware_name_unique UNIQUE (name)
);

CREATE TABLE storage.warehouses (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description VARCHAR(100),
	constraint warehouses_name_unique UNIQUE (name)
);

CREATE TABLE storage.warehouse_x_ware (
	id SERIAL PRIMARY KEY,
	warehouse_id INTEGER REFERENCES storage.warehouses(id),
	ware_id INTEGER REFERENCES storage.wares(id),
	quantity INTEGER,
	constraint warehouse_id_ware_id_unique UNIQUE (warehouse_id, ware_id)
);
