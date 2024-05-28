-- create recipes
CALL manufacturing.create_supply_and_link_recipe('salsa de tomate', 'abarrotes', 150, 'g');

-- insert ingredients
-- INSERT INTO manufacturing.recipes_ingredients (recipe_id, ingredient_id, quantity, unit_id)
-- VALUES
-- 	((SELECT id FROM manufacturing.recipes WHERE result_supply_id = (SELECT id FROM storage.supplies WHERE name = 'salsa de tomate')), (SELECT id FROM storage.supplies WHERE name = 'tomate'), 1200, (SELECT id FROM storage.measure_units WHERE symbol = 'g')),
-- 	((SELECT id FROM manufacturing.recipes WHERE result_supply_id = (SELECT id FROM storage.supplies WHERE name = 'pizza')), (SELECT id FROM storage.supplies WHERE name = 'salsa de tomate'), 150, (SELECT id FROM storage.measure_units WHERE symbol = 'g')),
-- 	((SELECT id FROM manufacturing.recipes WHERE result_supply_id = (SELECT id FROM storage.supplies WHERE name = 'pizza')), (SELECT id FROM storage.supplies WHERE name = 'harina'), 200, (SELECT id FROM storage.measure_units WHERE symbol = 'g'));
