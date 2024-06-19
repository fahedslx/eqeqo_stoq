-- create recipes
CALL manufacturing.create_supply_and_link_recipe('jarabe de azucar', 'abarrotes', 500, 'g');
CALL manufacturing.add_supply_to_recipe('jarabe de azucar', 'azucar rubio', 150, 'g');
CALL manufacturing.add_supply_to_recipe('jarabe de azucar', 'agua', 500, 'ml');

CALL manufacturing.create_supply_and_link_recipe('cebolla caramelizada', 'preparaciones', 450, 'g');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'cebolla morada', 400, 'g');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'aceite vegetal', 5, 'g');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'pimienta negra', 5, 'g');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'vinagre blanco', 5, 'g');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'sillao', 12, 'g');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'azucar rubio', 17, 'g');

CALL manufacturing.create_supply_and_link_recipe('hamburguesa', 'preparaciones', 1, 'unid');
CALL manufacturing.add_supply_to_recipe('hamburguesa', 'pan yema', 1, 'unid');
CALL manufacturing.add_supply_to_recipe('hamburguesa', 'lechuga organica', 10, 'g');
CALL manufacturing.add_supply_to_recipe('hamburguesa', 'queso dambo', 25, 'g');
CALL manufacturing.add_supply_to_recipe('hamburguesa', 'carne molida', 150, 'g');
CALL manufacturing.add_supply_to_recipe('hamburguesa', 'cebolla caramelizada', 10, 'g');
