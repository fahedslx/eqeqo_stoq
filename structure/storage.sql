CREATE SCHEMA IF NOT EXISTS storage;

CREATE TABLE storage.measure_units (
	id SERIAL PRIMARY KEY,
	symbol VARCHAR(10) NOT NULL,
	name VARCHAR(100) NOT NULL,
	description TEXT NOT NULL DEFAULT '',
	constraint symbol_unique UNIQUE (symbol)
);

CREATE TABLE storage.measure_equivalences (
	id SERIAL PRIMARY KEY,
	unit_i INTEGER REFERENCES storage.measure_units(id) NOT NULL,
	unit_o INTEGER REFERENCES storage.measure_units(id) NOT NULL,
	quantity NUMBER(10, 2) NOT NULL,
	moment_start NUMBER NOT NULL,
	moment_end NUMBER NOT NULL DEFAULT 0,
	constraint unit_i_unit_o_unique UNIQUE (unit_i, unit_o)
);
ALTER TABLE storage.measure_equivalences
ALTER COLUMN moment_start SET DEFAULT EXTRACT(EPOCH FROM NOW());

CREATE TABLE storage.ware_categories (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT NOT NULL DEFAULT '',
	constraint ware_categories_name_unique UNIQUE (name)
);

CREATE TABLE storage.wares (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT NOT NULL DEFAULT '',
	category_id INTEGER REFERENCES storage.ware_categories(id) NOT NULL,
	basic_unit_id INTEGER REFERENCES storage.measure_units(id) NOT NULL,
	latest_price NUMBER(10, 2) NOT NULL,
	constraint ware_name_unique UNIQUE (name)
);

CREATE TABLE storage.warehouses (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT NOT NULL DEFAULT '',
	constraint warehouses_name_unique UNIQUE (name)
);

CREATE TABLE storage.warehouse_x_ware (
	id SERIAL PRIMARY KEY,
	warehouse_id INTEGER REFERENCES storage.warehouses(id) NOT NULL,
	ware_id INTEGER REFERENCES storage.wares(id) NOT NULL,
	quantity INTEGER NOT NULL DEFAULT 0,
	constraint warehouse_id_ware_id_unique UNIQUE (warehouse_id, ware_id)
);
