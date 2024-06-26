CREATE SCHEMA IF NOT EXISTS storage;


CREATE TABLE storage.supply_categories (
	id SERIAL PRIMARY KEY,
	name TEXT NOT NULL,
	created_at NUMERIC NOT NULL,
	status BOOLEAN NOT NULL DEFAULT TRUE,
	constraint supply_categories_name_unique UNIQUE (name)
);
ALTER TABLE storage.supply_categories
ALTER COLUMN created_at SET DEFAULT EXTRACT(EPOCH FROM NOW());


CREATE TABLE storage.supplies (
	id SERIAL PRIMARY KEY,
	name TEXT NOT NULL,
	category_id INTEGER REFERENCES storage.supply_categories(id) NOT NULL,
	unit_symbol TEXT REFERENCES general.measure_units(symbol) NOT NULL,
	unit_cost NUMERIC DEFAULT NULL,
	recipe_id INTEGER DEFAULT NULL,
	created_at NUMERIC NOT NULL,
	status BOOLEAN NOT NULL DEFAULT TRUE,
	constraint supply_name_unique UNIQUE (name)
);
ALTER TABLE storage.supplies
ALTER COLUMN created_at SET DEFAULT EXTRACT(EPOCH FROM NOW());
-- Added constraint for recipe_id on manufacturing structure.sql


CREATE TABLE storage.warehouses (
	id SERIAL PRIMARY KEY,
	name TEXT NOT NULL,
	description TEXT NOT NULL DEFAULT '',
	created_at NUMERIC NOT NULL,
	status BOOLEAN NOT NULL DEFAULT TRUE,
	constraint warehouses_name_unique UNIQUE (name)
);
ALTER TABLE storage.warehouses
ALTER COLUMN created_at SET DEFAULT EXTRACT(EPOCH FROM NOW());


CREATE TABLE storage.transactions (
	id SERIAL PRIMARY KEY,
	warehouse_id INTEGER REFERENCES storage.warehouses(id) NOT NULL,
	supply_id INTEGER REFERENCES storage.supplies(id) NOT NULL,
	quantity INTEGER NOT NULL,
	unit_symbol  TEXT REFERENCES general.measure_units(symbol) NOT NULL
);


CREATE TABLE storage.warehouse_x_supply (
	id SERIAL PRIMARY KEY,
	warehouse_id INTEGER REFERENCES storage.warehouses(id) NOT NULL,
	supply_id INTEGER REFERENCES storage.supplies(id) NOT NULL,
	quantity INTEGER NOT NULL DEFAULT 0,
	unit_symbol  TEXT REFERENCES general.measure_units(symbol) NOT NULL,
	status BOOLEAN NOT NULL DEFAULT TRUE,
	constraint warehouse_id_supply_id_unique UNIQUE (warehouse_id, supply_id)
);
