CREATE SCHEMA IF NOT EXISTS manufacturing;

CREATE TABLE manufacturing.recipes (
	id SERIAL PRIMARY KEY,
	result_ware_id INTEGER REFERENCES storage.wares(id) NOT NULL,
	expected_amount NUMBER(10, 2) NOT NULL,
	expected_unit_id INTEGER REFERENCES storage.measure_units(id) NOT NULL
);

CREATE TABLE manufacturing.recipes_ingredients (
	id SERIAL PRIMARY KEY,
	recipe_id INTEGER REFERENCES manufacturing.recipes(id) NOT NULL,
	ingredient_id INTEGER REFERENCES storage.wares(id) NOT NULL,
	quantity NUMBER(10, 2) NOT NULL,
	unit_id INTEGER REFERENCES storage.measure_units(id) NOT NULL,
	constraint recipe_name_unique UNIQUE (recipe_id, ingredient_id)
);
