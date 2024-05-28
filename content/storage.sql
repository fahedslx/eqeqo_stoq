-- warehouses
INSERT INTO storage.warehouses (id, "name", description)
VALUES
	(0,'out','externo al negocio'),
	(1,'almacen','almacen unico');

-- product categories
INSERT INTO storage.ware_categories (name) 
VALUES 
	('abarrotes'),
	('básicos'),
	('carnes'),
	('especería'),
	('frutas'),
	('lácteos'),
	('licores'),
	('limpieza');
	('panaderia'),
	('paqueteria'),
	('regional'),
	('vegetales'),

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
	((SELECT id FROM storage.measure_units WHERE symbol = 'dec'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 10, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'dec'), 0.1, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'doc'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 12, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'doc'), 1/12, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'cien'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 100, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'cien'), 0.01, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'mil'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'unid'), (SELECT id FROM storage.measure_units WHERE symbol = 'mil'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'kg'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'g'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'mg'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'g'), (SELECT id FROM storage.measure_units WHERE symbol = 'mg'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'cm'), (SELECT id FROM storage.measure_units WHERE symbol = 'm'), 0.01, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'm'), (SELECT id FROM storage.measure_units WHERE symbol = 'cm'), 100, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'mm'), (SELECT id FROM storage.measure_units WHERE symbol = 'cm'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'cm'), (SELECT id FROM storage.measure_units WHERE symbol = 'mm'), 1000, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'oz'), (SELECT id FROM storage.measure_units WHERE symbol = 'l'), 0.0295735, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'l'), (SELECT id FROM storage.measure_units WHERE symbol = 'oz'), 33.814, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'ml'), (SELECT id FROM storage.measure_units WHERE symbol = 'l'), 0.001, 0),
	((SELECT id FROM storage.measure_units WHERE symbol = 'l'), (SELECT id FROM storage.measure_units WHERE symbol = 'ml'), 1000, 0);

-- wares
INSERT INTO storage.wares (name, category_id, basic_unit_id, latest_price)
VALUES
	('aceite vegetal', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'l'), 0.01),
	('agua hervida', (SELECT id FROM storage.ware_categories WHERE name = 'básicos'), (SELECT id FROM storage.measure_units WHERE symbol = 'oz'), 0.50),
	('aji', (SELECT id FROM storage.ware_categories WHERE name = 'vegetales'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 15.00),
	('aji seco molido	', (SELECT id FROM storage.ware_categories WHERE name = 'especería'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 40.00),
	('ajo', (SELECT id FROM storage.ware_categories WHERE name = 'vegetales'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 3.00),
	('anisado', (SELECT id FROM storage.ware_categories WHERE name = 'licores'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 40.00),
	('arroz', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 22.00),
	('azucar', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 22.00),
	('bolsa', (SELECT id FROM storage.ware_categories WHERE name = 'paqueteria'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 5.00),
	('cafe', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 38.00),
	('carne molida', (SELECT id FROM storage.ware_categories WHERE name = 'carnes'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 26.00),
	('cebolla', (SELECT id FROM storage.ware_categories WHERE name = 'vegetales'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 5.00),
	('cebolla china', (SELECT id FROM storage.ware_categories WHERE name = 'vegetales'), (SELECT id FROM storage.measure_units WHERE symbol = 'pen'), 1.00),
	('cecina', (SELECT id FROM storage.ware_categories WHERE name = 'carnes'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 40.00),
	('cerveza', (SELECT id FROM storage.ware_categories WHERE name = 'licores'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 30.00),
	('chorizo', (SELECT id FROM storage.ware_categories WHERE name = 'carnes'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 12.00),
	('cocona', (SELECT id FROM storage.ware_categories WHERE name = 'regional'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 1.00),
	('culantro', (SELECT id FROM storage.ware_categories WHERE name = 'vegetales'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 0.02),
	('ketchup', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 8.50),
	('huevo', (SELECT id FROM storage.ware_categories WHERE name = 'carnes'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 9.50),
	('ajinomoto', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 1.00),
	('canela china', (SELECT id FROM storage.ware_categories WHERE name = 'especería'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 1.00),
	('nuez moscada', (SELECT id FROM storage.ware_categories WHERE name = 'especería'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 1.00),
	('kion', (SELECT id FROM storage.ware_categories WHERE name = 'vegetales'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 0.02),
	('leche sin lactosa', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 24.00),
	('lechuga', (SELECT id FROM storage.ware_categories WHERE name = 'vegetales'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 4.00),
	('mantequilla', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 20.00),
	('maracuya', (SELECT id FROM storage.ware_categories WHERE name = 'vegetales'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 4.00),
	('mayonesa', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 8.50),
	('mostaza', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 8.50),
	('oregano', (SELECT id FROM storage.ware_categories WHERE name = 'especería'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 1.00),
	('pan ciabatta', (SELECT id FROM storage.ware_categories WHERE name = 'panaderia'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 0.40),
	('pan yema', (SELECT id FROM storage.ware_categories WHERE name = 'panaderia'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 0.60),
	('papa amarilla', (SELECT id FROM storage.ware_categories WHERE name = 'vegetales'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 6.00),
	('papel', (SELECT id FROM storage.ware_categories WHERE name = 'paqueteria'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 5.00),
	('papitas al HILO', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 9.00),
	('perejil', (SELECT id FROM storage.ware_categories WHERE name = 'vegetales'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 1.00),
	('pimienta', (SELECT id FROM storage.ware_categories WHERE name = 'especería'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 50.00),
	('platano amarillo', (SELECT id FROM storage.ware_categories WHERE name = 'regional'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 1.20),
	('platano verde', (SELECT id FROM storage.ware_categories WHERE name = 'regional'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 1.20),
	('pollo', (SELECT id FROM storage.ware_categories WHERE name = 'carnes'), (SELECT id FROM storage.measure_units WHERE symbol = 'kg'), 27.00),
	('repollo', (SELECT id FROM storage.ware_categories WHERE name = 'vegetales'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 4.00),
	('ron', (SELECT id FROM storage.ware_categories WHERE name = 'licores'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 28.00),
	('sal', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'g'), 3.00),
	('servilleta', (SELECT id FROM storage.ware_categories WHERE name = 'paqueteria'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 15.00),
	('vaso 12oz', (SELECT id FROM storage.ware_categories WHERE name = 'paqueteria'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 14.00),
	('vaso 8oz', (SELECT id FROM storage.ware_categories WHERE name = 'paqueteria'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 13.00),
	('vinagre', (SELECT id FROM storage.ware_categories WHERE name = 'abarrotes'), (SELECT id FROM storage.measure_units WHERE symbol = 'ml'), 4.00),
	('wiski', (SELECT id FROM storage.ware_categories WHERE name = 'licores'), (SELECT id FROM storage.measure_units WHERE symbol = 'unid'), 38.00);

-- Insertar ingredientes para las recetas
INSERT INTO storage.wares (name, description, category_id, basic_unit_id, latest_price)
VALUES 
	('tomate', 'tomate fresco', 1, 1, 1.50),
	('salsa de tomate', 'salsa de tomate lista para usar', 2, 3, 2.00),
	('masa de pizza', 'masa de pizza lista para hornear', 3, 1, 3.00),
	('queso mozzarella', 'queso mozzarella rallado', 1, 1, 2.50),
	('orégano', 'orégano seco', 2, 2, 0.75);

-- inventory
INSERT INTO storage.warehouse_x_ware (id, warehouse_id, ware_id, quantity)
VALUES
	(1, 1, 1, 10);
