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
