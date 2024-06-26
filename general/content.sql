-- measure units
INSERT INTO general.measure_units (name, symbol)
VALUES
	-- counting units
	('unidad', 'u'),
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
