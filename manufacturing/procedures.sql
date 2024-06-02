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

CREATE OR REPLACE FUNCTION manufacturing.calculate_ingredients_quantity_for_recipe(
  p_recipe_name TEXT,
  p_quantity NUMERIC,
  p_unit TEXT DEFAULT NULL
)
RETURNS TABLE (
  supply_name TEXT,
  total_quantity NUMERIC,
  unit TEXT
) AS $$
DECLARE
  v_recipe_id INTEGER;
  v_default_unit TEXT;
  v_quantity_converted NUMERIC;
BEGIN
  -- Buscar el ID del supply basado en el nombre de la receta
  SELECT id INTO v_recipe_id FROM manufacturing.recipes WHERE result_supply_id = (
    SELECT id FROM storage.supplies WHERE name = p_recipe_name
  );
  
  IF v_recipe_id IS NULL THEN
    RAISE EXCEPTION 'Recipe with name % does not exist', p_recipe_name;
  END IF;

  -- Determinar la unidad predeterminada si no se proporciona
  IF p_unit IS NULL THEN
    SELECT mu.symbol INTO v_default_unit
    FROM manufacturing.recipes r
    JOIN storage.measure_units mu ON r.unit_id = mu.id
    WHERE r.id = v_recipe_id;
    v_quantity_converted := p_quantity;
  ELSE
    v_default_unit := p_unit;
    -- Aquí debería ir la lógica de conversión de unidades, si es necesaria
    v_quantity_converted := p_quantity;
  END IF;

  RETURN QUERY
  WITH RECURSIVE ingredient_tree AS (
    SELECT
      ri.supply_id,
      s.name AS ingredient_supply_name,
      ROUND(ri.quantity * v_quantity_converted / r.result_amount, 2) AS ingredient_total_quantity,
      mu.symbol AS ingredient_unit,
      s.recipe_id
    FROM
      manufacturing.recipes r
      JOIN manufacturing.recipes_ingredients ri ON r.id = ri.recipe_id
      JOIN storage.supplies s ON ri.supply_id = s.id
      JOIN storage.measure_units mu ON ri.unit_id = mu.id
    WHERE r.id = v_recipe_id
    UNION ALL
    SELECT
      ri.supply_id,
      s.name AS ingredient_supply_name,
      ROUND(ri.quantity * it.ingredient_total_quantity / r.result_amount, 2) AS ingredient_total_quantity,
      mu.symbol AS ingredient_unit,
      s.recipe_id
    FROM
      ingredient_tree it
      JOIN manufacturing.recipes r ON it.recipe_id = r.id
      JOIN manufacturing.recipes_ingredients ri ON r.id = ri.recipe_id
      JOIN storage.supplies s ON ri.supply_id = s.id
      JOIN storage.measure_units mu ON ri.unit_id = mu.id
    WHERE it.recipe_id IS NOT NULL
  )
  SELECT
    ingredient_supply_name AS supply_name,
    SUM(ingredient_total_quantity) AS total_quantity,
    ingredient_unit AS unit
  FROM
    ingredient_tree
  WHERE
    recipe_id IS NULL
  GROUP BY
    ingredient_supply_name, ingredient_unit;
END;
$$ LANGUAGE plpgsql;
