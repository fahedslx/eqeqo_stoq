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
