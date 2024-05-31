-- Contenido de ./storage/structure.sql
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
-- Contenido de ./storage/procedures.sql
CREATE OR REPLACE PROCEDURE storage.create_supply(
	p_name TEXT,
	p_category TEXT,
	p_basic_unit TEXT,
	p_latest_cost NUMERIC(10, 2) DEFAULT NULL
) AS
$$
DECLARE
	v_category_id INT;
	v_basic_unit_id INT;
	v_supply_id INT;
BEGIN
	-- Step 1: Validate category
	SELECT id INTO v_category_id FROM storage.supply_categories WHERE name = p_category;
	IF v_category_id IS NULL THEN
			RAISE EXCEPTION 'Category % not found', p_category;
	END IF;

	-- Step 2: Validate basic unit
	SELECT id INTO v_basic_unit_id FROM storage.measure_units WHERE symbol = p_basic_unit;
	IF v_basic_unit_id IS NULL THEN
			RAISE EXCEPTION 'Basic unit % not found', p_basic_unit;
	END IF;

	-- Step 3: Insert supply
	INSERT INTO storage.supplies (name, category_id, basic_unit_id, latest_cost)
	VALUES (p_name, v_category_id, v_basic_unit_id, p_latest_cost)
	RETURNING id INTO v_supply_id;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE PROCEDURE storage.update_supply(
	p_name TEXT,
	p_category TEXT,
	p_basic_unit TEXT,
	p_latest_cost NUMERIC(10, 2) DEFAULT NULL
) AS
$$
DECLARE
	v_category_id INT;
	v_basic_unit_id INT;
	v_supply_id INT;
BEGIN
	SELECT id INTO v_category_id FROM storage.supply_categories WHERE name = p_category;
	IF v_category_id IS NULL THEN
		RAISE EXCEPTION 'Category % not found', p_category;
	END IF;

	SELECT id INTO v_basic_unit_id FROM storage.measure_units WHERE symbol = p_basic_unit;
	IF v_basic_unit_id IS NULL THEN
		RAISE EXCEPTION 'Basic unit % not found', p_basic_unit;
	END IF;

	-- Step 3: Update supply
	UPDATE storage.supplies
	SET
		name = p_name,
		category_id = v_category_id,
		basic_unit_id = v_basic_unit_id,
		latest_cost = p_latest_cost
	WHERE
		name = p_name;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE PROCEDURE storage.delete_supply(p_name TEXT) AS
$$
BEGIN
	UPDATE storage.supplies SET status = FALSE WHERE name = p_name;
END;
$$ LANGUAGE plpgsql;
-- Contenido de ./storage/content.sql
-- warehouses
INSERT INTO storage.warehouses (id, "name", description)
VALUES
	(0,'out','externo al negocio'),
	(1,'almacen','almacen unico');

-- measure units
INSERT INTO storage.measure_units (name, symbol)
VALUES
	-- counting units
	('unidad', 'unid'),
	('decena', 'dec'),
	('docena', 'doc'),
	('ciento', 'cien'),
	('millar', 'mil'),
	-- weight units
	('gramo', 'g'),
	('kilogramo', 'kg'),
	('miligramo', 'mg'),
	-- length units
	('metro', 'm'),
	('centímetro', 'cm'),
	('milímetro', 'mm'),
	-- volume units
	('litro', 'l'),
	('mililitro', 'ml'),
	('onza', 'oz'),
	-- volume units
	('sol', 'pen'),
	('dólar', 'usd');

-- measure equivalences
INSERT INTO storage.measure_equivalences (unit_i, unit_o, quantity, moment_start)
VALUES
	((SELECT id FROM storage.measure_units WHERE symbol = 'cien'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 100, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'dec'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 10, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'doc'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 12, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'mil'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'cien'), 0.01, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'dec'), 0.1, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'doc'), 1/12, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'mil'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'g'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'g'), (SELECT id FROM storage.measure_units WHERE symbol = 'mg'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'kg'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'mg'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'cm'), (SELECT id FROM storage.measure_units WHERE symbol = 'm'), 0.01, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'cm'), (SELECT id FROM storage.measure_units WHERE symbol = 'mm'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'm'), (SELECT id FROM storage.measure_units WHERE symbol = 'cm'), 100, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'mm'), (SELECT id FROM storage.measure_units WHERE symbol = 'cm'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'l'), (SELECT id FROM storage.measure_units WHERE symbol = 'ml'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'l'), (SELECT id FROM storage.measure_units WHERE symbol = 'oz'), 33.814, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'ml'), (SELECT id FROM storage.measure_units WHERE symbol = 'l'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'oz'), (SELECT id FROM storage.measure_units WHERE symbol = 'l'), 0.0295735, 0);

-- supply categories
INSERT INTO storage.supply_categories (name) 
VALUES 
	('abarrotes'),
	('básicos'),
	('carnes'),
	('especería'),
	('frutas'),
	('lácteos'),
	('bebidas'),
	('limpieza'),
	('panaderia'),
	('paqueteria'),
	('regional'),
	('vegetales');

-- supplies
-- Llamadas al procedimiento para insertar suministros
CALL storage.create_supply('aceite vegetal', 'abarrotes', 'l', 0.01);
CALL storage.create_supply('agua', 'básicos', 'oz', 0.50);
CALL storage.create_supply('aji seco molido', 'especería', 'g', 40.00);
CALL storage.create_supply('aji', 'vegetales', 'g', 15.00);
CALL storage.create_supply('ajinomoto', 'abarrotes', 'g', 1.00);
CALL storage.create_supply('ajo', 'vegetales', 'g', 3.00);
CALL storage.create_supply('anisado', 'bebidas', 'unid', 40.00);
CALL storage.create_supply('arroz', 'abarrotes', 'g', 22.00);
CALL storage.create_supply('azúcar', 'abarrotes', 'kg', 22.00);
CALL storage.create_supply('bolsa', 'paqueteria', 'unid', 5.00);
CALL storage.create_supply('cafe', 'abarrotes', 'kg', 38.00);
CALL storage.create_supply('canela china', 'especería', 'g', 1.00);
CALL storage.create_supply('carne molida', 'carnes', 'g', 26.00);
CALL storage.create_supply('cebolla china', 'vegetales', 'pen', 1.00);
CALL storage.create_supply('cebolla', 'vegetales', 'kg', 5.00);
CALL storage.create_supply('cecina', 'carnes', 'kg', 40.00);
CALL storage.create_supply('cerveza', 'bebidas', 'unid', 30.00);
CALL storage.create_supply('chorizo', 'carnes', 'unid', 12.00);
CALL storage.create_supply('cocona', 'regional', 'unid', 1.00);
CALL storage.create_supply('culantro', 'vegetales', 'g', 0.02);
CALL storage.create_supply('huevo', 'carnes', 'kg', 9.50);
CALL storage.create_supply('ketchup', 'abarrotes', 'kg', 8.50);
CALL storage.create_supply('kion', 'vegetales', 'g', 0.02);
CALL storage.create_supply('leche sin lactosa', 'abarrotes', 'g', 24.00);
CALL storage.create_supply('lechuga', 'vegetales', 'unid', 4.00);
CALL storage.create_supply('mantequilla', 'abarrotes', 'kg', 20.00);
CALL storage.create_supply('maracuya', 'vegetales', 'g', 4.00);
CALL storage.create_supply('mayonesa', 'abarrotes', 'kg', 8.50);
CALL storage.create_supply('mostaza', 'abarrotes', 'kg', 8.50);
CALL storage.create_supply('nuez moscada', 'especería', 'unid', 1.00);
CALL storage.create_supply('oregano', 'especería', 'g', 1.00);
CALL storage.create_supply('pan ciabatta', 'panaderia', 'unid', 0.40);
CALL storage.create_supply('pan yema', 'panaderia', 'unid', 0.60);
CALL storage.create_supply('papa amarilla', 'vegetales', 'kg', 6.00);
CALL storage.create_supply('papel', 'paqueteria', 'unid', 5.00);
CALL storage.create_supply('papitas al HILO', 'abarrotes', 'g', 9.00);
CALL storage.create_supply('perejil', 'vegetales', 'g', 1.00);
CALL storage.create_supply('pimienta', 'especería', 'kg', 50.00);
CALL storage.create_supply('platano amarillo', 'regional', 'unid', 1.20);
CALL storage.create_supply('platano verde', 'regional', 'unid', 1.20);
CALL storage.create_supply('pollo', 'carnes', 'kg', 27.00);
CALL storage.create_supply('repollo', 'vegetales', 'unid', 4.00);
CALL storage.create_supply('ron', 'bebidas', 'unid', 28.00);
CALL storage.create_supply('sal', 'abarrotes', 'g', 3.00);
CALL storage.create_supply('servilleta', 'paqueteria', 'unid', 15.00);
CALL storage.create_supply('vaso 12oz', 'paqueteria', 'unid', 14.00);
CALL storage.create_supply('vaso 8oz', 'paqueteria', 'unid', 13.00);
CALL storage.create_supply('vinagre', 'abarrotes', 'ml', 4.00);
CALL storage.create_supply('wiski', 'bebidas', 'unid', 38.00);

-- inventory
INSERT INTO storage.warehouse_x_supply (id, warehouse_id, supply_id, quantity)
VALUES
	(1, 1, 1, 10);
-- Contenido de ./manufacturing/structure.sql
CREATE SCHEMA IF NOT EXISTS manufacturing;

CREATE TABLE manufacturing.recipes (
	id SERIAL PRIMARY KEY,
	result_supply_id INTEGER REFERENCES storage.supplies(id) NOT NULL,
	result_amount NUMERIC(10, 2) NOT NULL,
	result_unit_id INTEGER REFERENCES storage.measure_units(id) NOT NULL
);
ALTER TABLE storage.supplies
ADD CONSTRAINT recipe_id_fkey FOREIGN KEY (recipe_id) REFERENCES manufacturing.recipes(id);

CREATE TABLE manufacturing.recipes_ingredients (
	id SERIAL PRIMARY KEY,
	recipe_id INTEGER REFERENCES manufacturing.recipes(id) NOT NULL,
	supply_id INTEGER REFERENCES storage.supplies(id) NOT NULL,
	quantity NUMERIC(10, 2) NOT NULL,
	unit_id INTEGER REFERENCES storage.measure_units(id) NOT NULL,
	constraint recipe_name_unique UNIQUE (recipe_id, supply_id)
);
-- Contenido de ./manufacturing/procedures.sql
CREATE OR REPLACE PROCEDURE manufacturing.add_recipe_to_supply(
	p_supply_name TEXT,
	p_result_amount NUMERIC,
	p_result_unit TEXT
) AS
$$
DECLARE
	v_supply_id INT;
	v_recipe_id INT;
	v_unit_id INT;
BEGIN
	-- Check if the supply exists
	SELECT id INTO v_supply_id FROM storage.supplies WHERE name = p_supply_name;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Supply % not found.', p_supply_name;
	END IF;

	-- Check if the unit exists
	SELECT id INTO v_unit_id FROM storage.measure_units WHERE symbol = p_result_unit;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Unit % not found.', p_result_unit;
	END IF;

	-- Insert the recipe and link it to the supply
	INSERT INTO manufacturing.recipes (result_supply_id, result_amount, result_unit_id)
	VALUES (v_supply_id, p_result_amount, v_unit_id)
	RETURNING id INTO v_recipe_id;

	-- Log the created recipe ID
	RAISE NOTICE 'Created recipe ID: %', v_recipe_id;

	-- Update the supply with the new recipe ID
	UPDATE storage.supplies SET recipe_id = v_recipe_id WHERE id = v_supply_id;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE PROCEDURE manufacturing.create_supply_and_link_recipe(
	p_supply_name TEXT,
	p_category TEXT,
	p_result_amount NUMERIC,
	p_result_unit TEXT,
	p_latest_cost NUMERIC DEFAULT NULL
) AS
$$
DECLARE
	v_supply_id INT;
	v_recipe_id INT;
	v_unit_id INT;
BEGIN
	-- Attempt to create the supply
	BEGIN
		CALL storage.create_supply(p_supply_name, p_category, p_result_unit, p_latest_cost);
	EXCEPTION WHEN OTHERS THEN
		RAISE NOTICE 'Failed to create supply: %', SQLERRM;
		RETURN;
	END;

	-- Attempt to link the recipe to the supply
	BEGIN
		CALL manufacturing.add_recipe_to_supply(p_supply_name, p_result_amount, p_result_unit);
	EXCEPTION WHEN OTHERS THEN
		RAISE NOTICE 'Failed to link recipe to supply: %', SQLERRM;
		RETURN;
	END;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE PROCEDURE manufacturing.add_supply_to_recipe(
	p_recipe_name TEXT,
	p_supply_name TEXT,
	p_quantity NUMERIC,
	p_unit TEXT
) AS
$$
DECLARE
	v_recipe_id INT;
	v_supply_id INT;
	v_unit_id INT;
BEGIN
	-- Check if the recipe exists
	SELECT recipe_id INTO v_recipe_id FROM storage.supplies WHERE name = p_recipe_name;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Recipe % not found.', p_recipe_name;
	END IF;

	-- Check if the supply exists
	SELECT id INTO v_supply_id FROM storage.supplies WHERE name = p_supply_name;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Supply % not found.', p_supply_name;
	END IF;

	-- Check if the unit exists
	SELECT id INTO v_unit_id FROM storage.measure_units WHERE symbol = p_unit;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Unit % not found.', p_unit;
	END IF;

	-- Insert the supply and link it to the recipe
	INSERT INTO manufacturing.recipes_ingredients (recipe_id, supply_id, quantity, unit_id)
	VALUES (v_recipe_id, v_supply_id, p_quantity, v_unit_id);
END;
$$ LANGUAGE plpgsql;
-- Contenido de ./manufacturing/content.sql
-- create recipes
CALL manufacturing.create_supply_and_link_recipe('Jarabe de azúcar', 'abarrotes', 500, 'g');
CALL manufacturing.add_supply_to_recipe('Jarabe de azúcar', 'azúcar', 150, 'g');
CALL manufacturing.add_supply_to_recipe('Jarabe de azúcar', 'agua', 500, 'ml');-- Contenido de ./transactions/structure.sql
CREATE SCHEMA IF NOT EXISTS transactions;-- Contenido de ./transactions/procedures.sql
-- Contenido de ./transactions/content.sql
-- Contenido de ./test.sql (opcional)
\c cholitochill;

-- select all products from a recipe
SELECT ri.*
FROM manufacturing.recipes_ingredients ri
JOIN manufacturing.recipes r ON ri.recipe_id = r.id
JOIN storage.supplies s ON r.result_supply_id = s.id
WHERE s.name = 'Jarabe de azúcar';
