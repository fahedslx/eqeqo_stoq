SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'cholitochill';
SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'cholitochill';
DROP DATABASE IF EXISTS cholitochill;

CREATE DATABASE cholitochill;

\c cholitochill;

DROP SCHEMA public CASCADE;

CREATE SCHEMA storage;

CREATE TABLE storage.measurement_units (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT
);

CREATE TABLE storage.measurement_equivalences (
	id SERIAL PRIMARY KEY,
	unit_id_1 INTEGER REFERENCES storage.measurement_units(id),
	unit_id_2 INTEGER REFERENCES storage.measurement_units(id),
	quantity NUMERIC(10, 2)
);

CREATE TABLE storage.categories (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT
);

CREATE TABLE storage.products (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT,
	category_id INTEGER REFERENCES storage.categories(id),
	measurement_unit_id INTEGER REFERENCES storage.measurement_units(id),
	latest_price NUMERIC(10, 2)
);


CREATE TABLE storage.warehouses (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description VARCHAR(100)
);

CREATE TABLE storage.inventory (
	id SERIAL PRIMARY KEY,
	warehouse_id INTEGER REFERENCES storage.warehouses(id),
	product_id INTEGER REFERENCES storage.products(id),
	quantity INTEGER
);
