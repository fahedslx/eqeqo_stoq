-- Insertar recetas
INSERT INTO manufacturing.recipes (result_ware_id, expected_amount)
VALUES 
	(2, 0.5, 1), -- Tomate: 0.5 kg
	(4, 300), -- Pizza: 300 g de queso
	(5, 5);   -- Pizza: 5 g de orégano

-- Insertar ingredientes de las recetas
INSERT INTO manufacturing.recipes_ingredients (recipe_id, ingredient_id, quantity, unit_id)
VALUES 
	(1, 1, 1000, 1), -- Salsa de tomate: 1000 g (1 kg) de tomates
	(3, 2, 200, 3),  -- Pizza: 200 ml de salsa de tomate
	(3, 3, 500, 1);  -- Pizza: 500 g de masa de pizza
