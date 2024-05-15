SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'cholitochill';
SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'cholitochill';
DROP DATABASE IF EXISTS cholitochill;

CREATE DATABASE cholitochill;

\c cholitochill;

DROP SCHEMA public CASCADE;

CREATE SCHEMA storage;

CREATE TABLE storage.warehouses (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description VARCHAR(100)
);

CREATE TABLE storage.products (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT,
	price NUMERIC(10, 2),
	stock_quantity INTEGER
);

CREATE TABLE storage.inventory (
	id SERIAL PRIMARY KEY,
	warehouse_id INTEGER REFERENCES storage.warehouses(id),
	product_id INTEGER REFERENCES storage.products(id),
	quantity INTEGER
);
