-- warehouses
INSERT INTO storage.warehouses (id, "name", description)
VALUES
	(0,'out','externo al negocio'),
	(1,'almacen','almacen unico');

-- measure units
INSERT INTO storage.measure_units (name, symbol)
VALUES
	-- counting units
	('unidad', 'unid'),
	('decena', 'dec'),
	('docena', 'doc'),
	('ciento', 'cien'),
	('millar', 'mil'),
	-- weight units
	('gramo', 'g'),
	('kilogramo', 'kg'),
	('miligramo', 'mg'),
	-- length units
	('metro', 'm'),
	('centímetro', 'cm'),
	('milímetro', 'mm'),
	-- volume units
	('litro', 'l'),
	('mililitro', 'ml'),
	('onza', 'oz'),
	-- volume units
	('sol', 'pen'),
	('dólar', 'usd');

-- measure equivalences
INSERT INTO storage.measure_equivalences (unit_i, unit_o, quantity, moment_start)
VALUES
	((SELECT id FROM storage.measure_units WHERE symbol = 'cien'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 100, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'dec'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 10, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'doc'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 12, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'mil'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'cien'), 0.01, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'dec'), 0.1, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'doc'), 1/12, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'mil'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'g'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'g'), (SELECT id FROM storage.measure_units WHERE symbol = 'mg'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'kg'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'mg'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'cm'), (SELECT id FROM storage.measure_units WHERE symbol = 'm'), 0.01, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'cm'), (SELECT id FROM storage.measure_units WHERE symbol = 'mm'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'm'), (SELECT id FROM storage.measure_units WHERE symbol = 'cm'), 100, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'mm'), (SELECT id FROM storage.measure_units WHERE symbol = 'cm'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'l'), (SELECT id FROM storage.measure_units WHERE symbol = 'ml'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'l'), (SELECT id FROM storage.measure_units WHERE symbol = 'oz'), 33.814, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'ml'), (SELECT id FROM storage.measure_units WHERE symbol = 'l'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'oz'), (SELECT id FROM storage.measure_units WHERE symbol = 'l'), 0.0295735, 0);

-- supply categories
INSERT INTO storage.supply_categories (name) 
VALUES 
	('abarrotes'),
	('básicos'),
	('cárnicos'),
	('especería'),
	('frutas'),
	('lácteos'),
	('bebidas'),
	('limpieza'),
	('panaderia'),
	('paqueteria'),
	('regional'),
	('vegetales'),
	('preparaciones');

-- supplies
-- Llamadas al procedimiento para insertar suministros
CALL storage.create_supply('aceite vegetal', 'abarrotes', 'l', 0.01);
CALL storage.create_supply('aceite de ajonjolí', 'abarrotes', 'l', 0.01);
CALL storage.create_supply('agua', 'básicos', 'oz', 0.50);
CALL storage.create_supply('aji seco molido', 'especería', 'g', 40.00);
CALL storage.create_supply('aji', 'vegetales', 'g', 15.00);
CALL storage.create_supply('ajinomoto', 'abarrotes', 'g', 1.00);
CALL storage.create_supply('ajo', 'vegetales', 'g', 3.00);
CALL storage.create_supply('anisado', 'bebidas', 'unid', 40.00);
CALL storage.create_supply('arroz', 'abarrotes', 'g', 22.00);
CALL storage.create_supply('azúcar blanco', 'abarrotes', 'kg', 22.00);
CALL storage.create_supply('azúcar rubio', 'abarrotes', 'kg', 22.00);
CALL storage.create_supply('bolsa', 'paqueteria', 'unid', 5.00);
CALL storage.create_supply('cafe', 'abarrotes', 'kg', 38.00);
CALL storage.create_supply('canela china', 'especería', 'g', 1.00);
CALL storage.create_supply('carne molida', 'cárnicos', 'g', 26.00);
CALL storage.create_supply('cebolla china', 'vegetales', 'pen', 1.00);
CALL storage.create_supply('cebolla blanca', 'vegetales', 'kg', 5.00);
CALL storage.create_supply('cebolla morada', 'vegetales', 'kg', 5.00);
CALL storage.create_supply('cecina', 'cárnicos', 'kg', 40.00);
CALL storage.create_supply('cerveza', 'bebidas', 'unid', 30.00);
CALL storage.create_supply('chorizo', 'cárnicos', 'unid', 12.00);
CALL storage.create_supply('cocona', 'regional', 'unid', 1.00);
CALL storage.create_supply('culantro', 'vegetales', 'g', 0.02);
CALL storage.create_supply('huevo', 'cárnicos', 'kg', 9.50);
CALL storage.create_supply('ketchup', 'abarrotes', 'kg', 8.50);
CALL storage.create_supply('kion', 'vegetales', 'g', 0.02);
CALL storage.create_supply('leche sin lactosa', 'abarrotes', 'g', 24.00);
CALL storage.create_supply('lechuga orgánica', 'vegetales', 'unid', 4.00);
CALL storage.create_supply('mantequilla', 'abarrotes', 'kg', 20.00);
CALL storage.create_supply('maracuya', 'vegetales', 'g', 4.00);
CALL storage.create_supply('mayonesa', 'abarrotes', 'kg', 8.50);
CALL storage.create_supply('mostaza', 'abarrotes', 'kg', 8.50);
CALL storage.create_supply('nuez moscada', 'especería', 'unid', 1.00);
CALL storage.create_supply('oregano', 'especería', 'g', 1.00);
CALL storage.create_supply('pan ciabatta', 'panaderia', 'unid', 0.40);
CALL storage.create_supply('pan yema', 'panaderia', 'unid', 0.60);
CALL storage.create_supply('papa amarilla', 'vegetales', 'kg', 6.00);
CALL storage.create_supply('papel', 'paqueteria', 'unid', 5.00);
CALL storage.create_supply('papitas al HILO', 'abarrotes', 'g', 9.00);
CALL storage.create_supply('perejil', 'vegetales', 'g', 1.00);
CALL storage.create_supply('pimienta negra', 'especería', 'kg', 50.00);
CALL storage.create_supply('platano amarillo', 'regional', 'unid', 1.20);
CALL storage.create_supply('platano verde', 'regional', 'unid', 1.20);
CALL storage.create_supply('pollo', 'cárnicos', 'kg', 27.00);
CALL storage.create_supply('queso dambo', 'cárnicos', 'kg', 27.00);
CALL storage.create_supply('repollo', 'vegetales', 'unid', 4.00);
CALL storage.create_supply('ron', 'bebidas', 'unid', 28.00);
CALL storage.create_supply('sal', 'abarrotes', 'g', 3.00);
CALL storage.create_supply('sillao', 'abarrotes', 'g', 3.00);
CALL storage.create_supply('servilleta', 'paqueteria', 'unid', 15.00);
CALL storage.create_supply('vaso 12oz', 'paqueteria', 'unid', 14.00);
CALL storage.create_supply('vaso 8oz', 'paqueteria', 'unid', 13.00);
CALL storage.create_supply('vinagre blanco', 'abarrotes', 'ml', 4.00);
CALL storage.create_supply('wiski', 'bebidas', 'unid', 38.00);

-- inventory
INSERT INTO storage.warehouse_x_supply (id, warehouse_id, supply_id, quantity)
VALUES
	(1, 1, 1, 10);
