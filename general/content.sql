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
