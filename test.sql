\c cholitochill;

-- select all products from a recipe
-- SELECT ri.*
-- FROM manufacturing.recipes_ingredients ri
-- JOIN manufacturing.recipes r ON ri.recipe_id = r.id
-- JOIN storage.supplies s ON r.result_supply_id = s.id
-- WHERE s.name = 'Jarabe de azúcar';

\c cholitochill;

-- select all products from a recipe
SELECT * FROM manufacturing.calculate_ingredients_quantity_for_recipe(
	(SELECT recipe_id FROM storage.supplies WHERE name = 'Jarabe de azúcar'),
	1000
);
