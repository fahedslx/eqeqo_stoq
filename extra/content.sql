-- Content of ./general/content.sql

-- measure units
INSERT INTO general.measure_units (name, symbol, is_base_unit)
VALUES
	-- counting units
	('unidad', 'u', true),
	('decena', 'dec', false),
	('docena', 'doc', false),
	('ciento', 'cien', false),
	('millar', 'mil', false),
	-- weight units
	('gramo', 'g', true),
	('kilogramo', 'kg', false),
	('miligramo', 'mg', false),
	-- length units
	('metro', 'm', true),
	('centimetro', 'cm', false),
	('milimetro', 'mm', false),
	-- volume units
	('litro', 'l', true),
	('mililitro', 'ml', false),
	('onza', 'oz', false),
	-- money units
	('sol', 'pen', true),
	('dolar', 'usd', false);

-- measure equivalences
INSERT INTO general.exchange_rates (from_unit, to_unit, exchange_rate, moment_start)
VALUES
	('cien', 'u', 100, 0),
	('dec', 'u', 10, 0),
	('doc', 'u', 12, 0),
	('mil', 'u', 1000, 0),
	('u', 'cien', 0.01, 0),
	('u', 'dec', 0.1, 0),
	('u', 'doc', 1/12, 0),
	('u', 'mil', 0.001, 0),
	('g', 'kg', 0.001, 0),
	('g', 'mg', 1000, 0),
	('kg', 'g', 1000, 0),
	('mg', 'g', 0.001, 0),
	('cm', 'm', 0.01, 0),
	('cm', 'mm', 1000, 0),
	('m', 'cm', 100, 0),
	('mm', 'cm', 0.001, 0),
	('l', 'ml', 1000, 0),
	('l', 'oz', 33.814, 0),
	('ml', 'l', 0.001, 0),
	('oz', 'l', 0.0295735, 0);


-- Content of ./storage/content.sql

-- warehouses
INSERT INTO storage.warehouses (id, "name", description)
VALUES
	(0,'out','externo al negocio'),
	(1,'almacen1','almacen unico');

-- supply categories
INSERT INTO storage.supply_categories (name) 
VALUES 
	('abarrotes'),
	('basicos'),
	('carnicos'),
	('especeria'),
	('frutas'),
	('lacteos'),
	('bebidas'),
	('limpieza'),
	('panaderia'),
	('paqueteria'),
	('regional'),
	('vegetales'),
	('preparaciones');

-- supplies
-- Llamadas al procedimiento para insertar suministros
CALL storage.create_supply('aceite vegetal', 'abarrotes', 'l', 2.5);
CALL storage.create_supply('aceite de ajonjoli', 'abarrotes', 'l', 5);
CALL storage.create_supply('agua', 'basicos', 'oz', 0.33);
CALL storage.create_supply('aji seco molido', 'especeria', 'g', 0.5);
CALL storage.create_supply('aji', 'vegetales', 'g');
CALL storage.create_supply('ajinomoto', 'abarrotes', 'g');
CALL storage.create_supply('ajo', 'vegetales', 'g');
CALL storage.create_supply('anisado', 'bebidas', 'u');
CALL storage.create_supply('arroz', 'abarrotes', 'g');
CALL storage.create_supply('azucar blanco', 'abarrotes', 'kg');
CALL storage.create_supply('azucar rubio', 'abarrotes', 'kg', 4.5);
CALL storage.create_supply('bolsa', 'paqueteria', 'u');
CALL storage.create_supply('cafe', 'abarrotes', 'kg');
CALL storage.create_supply('canela china', 'especeria', 'g');
CALL storage.create_supply('carne molida', 'carnicos', 'g', 0.014);
CALL storage.create_supply('cebolla china', 'vegetales', 'pen');
CALL storage.create_supply('cebolla blanca', 'vegetales', 'kg');
CALL storage.create_supply('cebolla morada', 'vegetales', 'kg', 4);
CALL storage.create_supply('cecina', 'carnicos', 'kg');
CALL storage.create_supply('cerveza', 'bebidas', 'u');
CALL storage.create_supply('chorizo', 'carnicos', 'u');
CALL storage.create_supply('cocona', 'regional', 'u');
CALL storage.create_supply('culantro', 'vegetales', 'g');
CALL storage.create_supply('huevo', 'carnicos', 'kg');
CALL storage.create_supply('ketchup', 'abarrotes', 'kg');
CALL storage.create_supply('kion', 'vegetales', 'g');
CALL storage.create_supply('leche sin lactosa', 'abarrotes', 'g');
CALL storage.create_supply('lechuga organica', 'vegetales', 'u', 2);
CALL storage.create_supply('mantequilla', 'abarrotes', 'kg');
CALL storage.create_supply('maracuya', 'vegetales', 'g');
CALL storage.create_supply('mayonesa', 'abarrotes', 'kg');
CALL storage.create_supply('mostaza', 'abarrotes', 'kg');
CALL storage.create_supply('nuez moscada', 'especeria', 'u');
CALL storage.create_supply('oregano', 'especeria', 'g');
CALL storage.create_supply('pan ciabatta', 'panaderia', 'u');
CALL storage.create_supply('pan yema', 'panaderia', 'u', 1.2);
CALL storage.create_supply('papa amarilla', 'vegetales', 'kg');
CALL storage.create_supply('papel', 'paqueteria', 'u');
CALL storage.create_supply('papitas al HILO', 'abarrotes', 'g');
CALL storage.create_supply('perejil', 'vegetales', 'g');
CALL storage.create_supply('pimienta negra', 'especeria', 'g', 0.002);
CALL storage.create_supply('platano amarillo', 'regional', 'u');
CALL storage.create_supply('platano verde', 'regional', 'u');
CALL storage.create_supply('pollo', 'carnicos', 'kg');
CALL storage.create_supply('queso dambo', 'carnicos', 'kg', 26);
CALL storage.create_supply('repollo', 'vegetales', 'u');
CALL storage.create_supply('ron', 'bebidas', 'u');
CALL storage.create_supply('sal', 'abarrotes', 'g');
CALL storage.create_supply('sillao', 'abarrotes', 'g', 0.2);
CALL storage.create_supply('servilleta', 'paqueteria', 'u');
CALL storage.create_supply('vaso 12oz', 'paqueteria', 'u');
CALL storage.create_supply('vaso 8oz', 'paqueteria', 'u');
CALL storage.create_supply('vinagre blanco', 'abarrotes', 'l', 0.2);
CALL storage.create_supply('wiski', 'bebidas', 'u');

-- inventory
INSERT INTO storage.warehouse_x_supply (warehouse_id, supply_id, quantity, unit_symbol)
VALUES
	(1, 10, 100, 'l');


-- Content of ./manufacturing/content.sql

-- create recipes
CALL manufacturing.create_supply_and_link_recipe('jarabe de azucar', 'abarrotes', 500, 'g');
CALL manufacturing.add_supply_to_recipe('jarabe de azucar', 'azucar rubio', 150, 'g');
CALL manufacturing.add_supply_to_recipe('jarabe de azucar', 'agua', 500, 'ml');

CALL manufacturing.create_supply_and_link_recipe('cebolla caramelizada', 'preparaciones', 450, 'g');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'cebolla morada', 400, 'g');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'aceite vegetal', 5, 'ml');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'pimienta negra', 2, 'g');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'vinagre blanco', 5, 'ml');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'sillao', 12, 'ml');
CALL manufacturing.add_supply_to_recipe('cebolla caramelizada', 'azucar rubio', 17, 'g');

CALL manufacturing.create_supply_and_link_recipe('hamburguesa', 'preparaciones', 1, 'u');
CALL manufacturing.add_supply_to_recipe('hamburguesa', 'pan yema', 1, 'u');
CALL manufacturing.add_supply_to_recipe('hamburguesa', 'lechuga organica', 10, 'g');
CALL manufacturing.add_supply_to_recipe('hamburguesa', 'queso dambo', 25, 'g');
CALL manufacturing.add_supply_to_recipe('hamburguesa', 'carne molida', 150, 'g');
CALL manufacturing.add_supply_to_recipe('hamburguesa', 'cebolla caramelizada', 10, 'g');



-- Content of ./people/content.sql

INSERT INTO people.person (name, person_type, document_type, document_number)
VALUES
  ('admin', 'N', 'DNI', '00000001'),
  ('user', 'N', 'DNI', '00000002'),
  ('cliente', 'N', 'DNI', '00000003'),
  ('proveedor', 'N', 'DNI', '00000004');
	
	
	
-- Content of ./money/content.sql

INSERT INTO money.currencies (symbol, name)
VALUES
  ('USD', 'dolar estadounidense'),
  ('PEN', 'sol peruano');
