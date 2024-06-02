\c cholitochill;

-- select all products from a recipe
-- SELECT ri.*
-- FROM manufacturing.recipes_ingredients ri
-- JOIN manufacturing.recipes r ON ri.recipe_id = r.id
-- JOIN storage.supplies s ON r.result_supply_id = s.id
-- WHERE s.name = 'jarabe de azúcar';

\c cholitochill;

-- select all products for cebolla caramelizada
SELECT * FROM manufacturing.calculate_ingredients_quantity_for_recipe(
	'cebolla caramelizada', 1000, 'g'
);

-- select all products for hamburguesa
-- USING 'cebolla caramelizada', 10, 'g'
SELECT * FROM manufacturing.calculate_ingredients_quantity_for_recipe(
	'hamburguesa', 1, 'unid'
);
