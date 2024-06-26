CREATE SCHEMA IF NOT EXISTS manufacturing;


CREATE TABLE manufacturing.recipes (
	id SERIAL PRIMARY KEY,
	result_supply_id INTEGER REFERENCES storage.supplies(id) NOT NULL,
	result_amount NUMERIC(10, 2) NOT NULL,
	result_unit_symbol TEXT REFERENCES general.measure_units(symbol) NOT NULL
);
ALTER TABLE storage.supplies
ADD CONSTRAINT recipe_id_fkey FOREIGN KEY (recipe_id) REFERENCES manufacturing.recipes(id);


CREATE TABLE manufacturing.recipes_ingredients (
	id SERIAL PRIMARY KEY,
	recipe_id INTEGER REFERENCES manufacturing.recipes(id) NOT NULL,
	supply_id INTEGER REFERENCES storage.supplies(id) NOT NULL,
	quantity NUMERIC(10, 2) NOT NULL,
	unit_symbol TEXT REFERENCES general.measure_units(symbol) NOT NULL,
	constraint recipe_name_unique UNIQUE (recipe_id, supply_id)
);
