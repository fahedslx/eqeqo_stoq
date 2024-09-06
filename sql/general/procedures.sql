CREATE OR  REPLACE PROCEDURE general.create_measure_unit(
	p_symbol TEXT
) AS
$$
BEGIN
	INSERT INTO general.measure_units (symbol) VALUES (p_symbol);
END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION general.convert_measure_units(
	p_from_symbol TEXT,
	p_to_symbol TEXT,
	p_quantity NUMERIC
) RETURNS NUMERIC AS
$$
DECLARE
	v_exchange_rate NUMERIC;
BEGIN
	SELECT exchange_rate INTO v_exchange_rate
	FROM general.exchange_rates
	JOIN general.measure_units mu ON mu.symbol = from_unit
	JOIN general.measure_units mu2 ON mu2.symbol = to_unit
	WHERE from_unit = p_from_symbol
	AND to_unit = p_to_symbol;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Cannot convert from % to %', p_from_symbol, p_to_symbol;
	END IF;
	RETURN p_quantity * v_exchange_rate;
END;
$$ LANGUAGE plpgsql;
