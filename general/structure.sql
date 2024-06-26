CREATE SCHEMA general;


CREATE TABLE general.measure_units (
	symbol TEXT NOT NULL,
	name TEXT NOT NULL,
	is_base_unit BOOLEAN NOT NULL DEFAULT FALSE,
	constraint symbol_unique UNIQUE (symbol)
);


CREATE TABLE general.exchange_rates (
	id SERIAL PRIMARY KEY,
	from_unit TEXT REFERENCES general.measure_units(symbol) NOT NULL,
	to_unit TEXT REFERENCES general.measure_units(symbol) NOT NULL,
	exchange_rate NUMERIC NOT NULL,
	moment_start NUMERIC NOT NULL,
	moment_end NUMERIC NOT NULL DEFAULT 0,
	constraint from_unit_to_unit_unique UNIQUE (from_unit, to_unit)
);
ALTER TABLE general.exchange_rates
ALTER COLUMN moment_start SET DEFAULT EXTRACT(EPOCH FROM NOW());
