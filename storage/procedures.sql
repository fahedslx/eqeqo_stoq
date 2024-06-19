CREATE OR REPLACE PROCEDURE storage.create_supply(
	p_name TEXT,
	p_category TEXT,
	p_basic_unit TEXT
) AS
$$
DECLARE
	v_category_id INT;
	v_basic_unit_id INT;
	v_supply_id INT;
BEGIN
	-- Validate category
	SELECT id INTO v_category_id FROM storage.supply_categories WHERE name = p_category;
	IF v_category_id IS NULL THEN
			RAISE EXCEPTION 'Category % not found', p_category;
	END IF;

	-- Validate basic unit
	SELECT id INTO v_basic_unit_id FROM general.measure_units WHERE symbol = p_basic_unit;
	IF v_basic_unit_id IS NULL THEN
			RAISE EXCEPTION 'Basic unit % not found', p_basic_unit;
	END IF;

	-- Insert supply
	INSERT INTO storage.supplies (name, category_id, basic_unit_id)
	VALUES (p_name, v_category_id, v_basic_unit_id)
	RETURNING id INTO v_supply_id;
END;
$$ LANGUAGE plpgsql;



CREATE OR REPLACE PROCEDURE storage.update_supply(
	p_name TEXT,
	p_category TEXT,
	p_basic_unit TEXT
) AS
$$
DECLARE
	v_category_id INT;
	v_basic_unit_id INT;
	v_supply_id INT;
BEGIN
	-- Validate category
	SELECT id INTO v_category_id FROM storage.supply_categories WHERE name = p_category;
	IF v_category_id IS NULL THEN
		RAISE EXCEPTION 'Category % not found', p_category;
	END IF;

	-- Validate basic unit
	SELECT id INTO v_basic_unit_id FROM general.measure_units WHERE symbol = p_basic_unit;
	IF v_basic_unit_id IS NULL THEN
		RAISE EXCEPTION 'Basic unit % not found', p_basic_unit;
	END IF;

	-- Update supply
	UPDATE storage.supplies
	SET
		name = p_name,
		category_id = v_category_id,
		basic_unit_id = v_basic_unit_id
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



CREATE OR REPLACE PROCEDURE storage.increment_supply (
	p_name TEXT,
	p_warehouse TEXT,
	p_quantity NUMERIC,
	p_unit TEXT
) AS
$$
DECLARE
	v_warehouse_id INT;
	v_supply_id INT;
	v_warehouse_supply_id INT;
	v_unit_id INT;
BEGIN
	-- Validate unit
	SELECT id INTO v_unit_id FROM general.measure_units WHERE symbol = p_unit;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Unit % not found', p_unit;
	END IF;

	-- Validate warehouse
	SELECT id INTO v_warehouse_id FROM storage.warehouses WHERE name = p_warehouse;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Warehouse % not found', p_warehouse;
	END IF;

	-- Validate supply
	SELECT id INTO v_supply_id FROM storage.supplies WHERE name = p_name;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Supply % not found', p_name;
	END IF;

	-- Validate warehouse supply
	SELECT id INTO v_warehouse_supply_id FROM storage.warehouse_x_supply
	WHERE warehouse_id = v_warehouse_id AND supply_id = v_supply_id;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Supply % not found in warehouse %', p_name, p_warehouse;
	END IF;

	-- Update warehouse supply
	RAISE NOTICE 'Incrementing supply % in warehouse % by %', p_name, p_warehouse, p_quantity;
	UPDATE storage.warehouse_x_supply
	SET quantity = quantity + p_quantity
	WHERE warehouse_id = v_warehouse_id AND supply_id = v_supply_id;

	-- Update transaction
	INSERT INTO storage.transactions (warehouse_id, supply_id, quantity, unit_id)
	VALUES (v_warehouse_id, v_supply_id, p_quantity, v_unit_id);
END;
$$ LANGUAGE plpgsql;
