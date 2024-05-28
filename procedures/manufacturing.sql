CREATE OR REPLACE FUNCTION manufacturing.get_required_ingredients(recipe_name VARCHAR)
RETURNS TABLE (ingredient_name VARCHAR, required_quantity NUMBER)
AS $$
BEGIN
	RETURN QUERY
	SELECT
		w.name AS ingredient_name,
		COALESCE(SUM(ri.quantity), 0) AS required_quantity
	FROM
		storage.wares w
	LEFT JOIN
		manufacturing.recipes_ingredients ri ON w.id = ri.ingredient_id
	WHERE
		w.id IN (
			SELECT
				ingredient_id
			FROM
				manufacturing.recipes_ingredients
			WHERE
				recipe_id IN (
					SELECT
						id
					FROM
						manufacturing.recipes
					WHERE
						result_ware_id = (
							SELECT
								id
							FROM
								storage.wares
							WHERE
								name = recipe_name
						)
				)
		)
	GROUP BY
		w.id;

	RETURN;
END;
$$ LANGUAGE plpgsql;
