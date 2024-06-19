CREATE SCHEMA general;


CREATE TABLE general.measure_units (
	id SERIAL PRIMARY KEY,
	symbol TEXT NOT NULL,
	name TEXT NOT NULL,
	constraint symbol_unique UNIQUE (symbol)
);



CREATE TABLE general.measure_equivalences (
	id SERIAL PRIMARY KEY,
	unit_i INTEGER REFERENCES general.measure_units(id) NOT NULL,
	unit_o INTEGER REFERENCES general.measure_units(id) NOT NULL,
	quantity NUMERIC(10, 2) NOT NULL,
	moment_start NUMERIC NOT NULL,
	moment_end NUMERIC NOT NULL DEFAULT 0,
	constraint unit_i_unit_o_unique UNIQUE (unit_i, unit_o)
);
ALTER TABLE general.measure_equivalences
ALTER COLUMN moment_start SET DEFAULT EXTRACT(EPOCH FROM NOW());
