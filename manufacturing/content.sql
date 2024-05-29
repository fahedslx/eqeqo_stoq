-- create recipes
CALL manufacturing.create_supply_and_link_recipe('Jarabe de azúcar', 'abarrotes', 150, 'g');
CALL manufacturing.add_supply_to_recipe('Jarabe de azúcar', 'azúcar', 150, 'g');
CALL manufacturing.add_supply_to_recipe('Jarabe de azúcar', 'agua', 500, 'ml');
