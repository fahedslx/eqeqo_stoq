CREATE SCHEMA IF NOT EXISTS storage;

CREATE TABLE storage.measure_units (
	id SERIAL PRIMARY KEY,
	symbol VARCHAR(10) NOT NULL,
	name VARCHAR(100) NOT NULL,
	constraint symbol_unique UNIQUE (symbol)
);

CREATE TABLE storage.measure_equivalences (
	id SERIAL PRIMARY KEY,
	unit_i INTEGER REFERENCES storage.measure_units(id) NOT NULL,
	unit_o INTEGER REFERENCES storage.measure_units(id) NOT NULL,
	quantity NUMERIC(10, 2) NOT NULL,
	moment_start NUMERIC NOT NULL,
	moment_end NUMERIC NOT NULL DEFAULT 0,
	constraint unit_i_unit_o_unique UNIQUE (unit_i, unit_o)
);
ALTER TABLE storage.measure_equivalences
ALTER COLUMN moment_start SET DEFAULT EXTRACT(EPOCH FROM NOW());

CREATE TABLE storage.supply_categories (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	created_at NUMERIC NOT NULL,
	status BOOLEAN NOT NULL DEFAULT TRUE,
	constraint supply_categories_name_unique UNIQUE (name)
);
ALTER TABLE storage.supply_categories
ALTER COLUMN created_at SET DEFAULT EXTRACT(EPOCH FROM NOW());

CREATE TABLE storage.supplies (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	category_id INTEGER REFERENCES storage.supply_categories(id) NOT NULL,
	basic_unit_id INTEGER REFERENCES storage.measure_units(id) NOT NULL,
	latest_cost NUMERIC(10, 2) default NULL,
	recipe_id INTEGER DEFAULT NULL,
	created_at NUMERIC NOT NULL,
	status BOOLEAN NOT NULL DEFAULT TRUE,
	constraint supply_name_unique UNIQUE (name)
);
ALTER TABLE storage.supplies
ALTER COLUMN created_at SET DEFAULT EXTRACT(EPOCH FROM NOW());

CREATE TABLE storage.warehouses (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT NOT NULL DEFAULT '',
	created_at NUMERIC NOT NULL,
	status BOOLEAN NOT NULL DEFAULT TRUE,
	constraint warehouses_name_unique UNIQUE (name)
);
ALTER TABLE storage.warehouses
ALTER COLUMN created_at SET DEFAULT EXTRACT(EPOCH FROM NOW());

CREATE TABLE storage.warehouse_x_supply (
	id SERIAL PRIMARY KEY,
	warehouse_id INTEGER REFERENCES storage.warehouses(id) NOT NULL,
	supply_id INTEGER REFERENCES storage.supplies(id) NOT NULL,
	quantity INTEGER NOT NULL DEFAULT 0,
	created_at NUMERIC NOT NULL,
	status BOOLEAN NOT NULL DEFAULT TRUE,
	constraint warehouse_id_supply_id_unique UNIQUE (warehouse_id, supply_id)
);
ALTER TABLE storage.warehouse_x_supply
ALTER COLUMN created_at SET DEFAULT EXTRACT(EPOCH FROM NOW());
