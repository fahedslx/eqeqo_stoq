-- warehouses
INSERT INTO storage.warehouses (id, "name", description)
VALUES
	(0,'out','externo al negocio'),
	(1,'almacen1','almacen unico');

-- measure units
INSERT INTO general.measure_units (name, symbol)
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
	('centimetro', 'cm'),
	('milimetro', 'mm'),
	-- volume units
	('litro', 'l'),
	('mililitro', 'ml'),
	('onza', 'oz'),
	-- volume units
	('sol', 'pen'),
	('dolar', 'usd');

-- measure equivalences
INSERT INTO general.measure_equivalences (unit_i, unit_o, quantity, moment_start)
VALUES
	('cien', 'unid', 100, 0),
	('dec', 'unid', 10, 0),
	('doc', 'unid', 12, 0),
	('mil', 'unid', 1000, 0),
	('unid', 'cien', 0.01, 0),
	('unid', 'dec', 0.1, 0),
	('unid', 'doc', 1/12, 0),
	('unid', 'mil', 0.001, 0),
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
CALL storage.create_supply('aceite vegetal', 'abarrotes', 'l');
CALL storage.create_supply('aceite de ajonjoli', 'abarrotes', 'l');
CALL storage.create_supply('agua', 'basicos', 'oz');
CALL storage.create_supply('aji seco molido', 'especeria', 'g');
CALL storage.create_supply('aji', 'vegetales', 'g');
CALL storage.create_supply('ajinomoto', 'abarrotes', 'g');
CALL storage.create_supply('ajo', 'vegetales', 'g');
CALL storage.create_supply('anisado', 'bebidas', 'unid');
CALL storage.create_supply('arroz', 'abarrotes', 'g');
CALL storage.create_supply('azucar blanco', 'abarrotes', 'kg');
CALL storage.create_supply('azucar rubio', 'abarrotes', 'kg');
CALL storage.create_supply('bolsa', 'paqueteria', 'unid');
CALL storage.create_supply('cafe', 'abarrotes', 'kg');
CALL storage.create_supply('canela china', 'especeria', 'g');
CALL storage.create_supply('carne molida', 'carnicos', 'g');
CALL storage.create_supply('cebolla china', 'vegetales', 'pen');
CALL storage.create_supply('cebolla blanca', 'vegetales', 'kg');
CALL storage.create_supply('cebolla morada', 'vegetales', 'kg');
CALL storage.create_supply('cecina', 'carnicos', 'kg');
CALL storage.create_supply('cerveza', 'bebidas', 'unid');
CALL storage.create_supply('chorizo', 'carnicos', 'unid');
CALL storage.create_supply('cocona', 'regional', 'unid');
CALL storage.create_supply('culantro', 'vegetales', 'g');
CALL storage.create_supply('huevo', 'carnicos', 'kg');
CALL storage.create_supply('ketchup', 'abarrotes', 'kg');
CALL storage.create_supply('kion', 'vegetales', 'g');
CALL storage.create_supply('leche sin lactosa', 'abarrotes', 'g');
CALL storage.create_supply('lechuga organica', 'vegetales', 'unid');
CALL storage.create_supply('mantequilla', 'abarrotes', 'kg');
CALL storage.create_supply('maracuya', 'vegetales', 'g');
CALL storage.create_supply('mayonesa', 'abarrotes', 'kg');
CALL storage.create_supply('mostaza', 'abarrotes', 'kg');
CALL storage.create_supply('nuez moscada', 'especeria', 'unid');
CALL storage.create_supply('oregano', 'especeria', 'g');
CALL storage.create_supply('pan ciabatta', 'panaderia', 'unid');
CALL storage.create_supply('pan yema', 'panaderia', 'unid');
CALL storage.create_supply('papa amarilla', 'vegetales', 'kg');
CALL storage.create_supply('papel', 'paqueteria', 'unid');
CALL storage.create_supply('papitas al HILO', 'abarrotes', 'g');
CALL storage.create_supply('perejil', 'vegetales', 'g');
CALL storage.create_supply('pimienta negra', 'especeria', 'kg');
CALL storage.create_supply('platano amarillo', 'regional', 'unid');
CALL storage.create_supply('platano verde', 'regional', 'unid');
CALL storage.create_supply('pollo', 'carnicos', 'kg');
CALL storage.create_supply('queso dambo', 'carnicos', 'kg');
CALL storage.create_supply('repollo', 'vegetales', 'unid');
CALL storage.create_supply('ron', 'bebidas', 'unid');
CALL storage.create_supply('sal', 'abarrotes', 'g');
CALL storage.create_supply('sillao', 'abarrotes', 'g');
CALL storage.create_supply('servilleta', 'paqueteria', 'unid');
CALL storage.create_supply('vaso 12oz', 'paqueteria', 'unid');
CALL storage.create_supply('vaso 8oz', 'paqueteria', 'unid');
CALL storage.create_supply('vinagre blanco', 'abarrotes', 'ml');
CALL storage.create_supply('wiski', 'bebidas', 'unid');

-- inventory
INSERT INTO storage.warehouse_x_supply (warehouse_id, supply_id, quantity, unit_symbol)
VALUES
	(1, 10, 100, 'l');
