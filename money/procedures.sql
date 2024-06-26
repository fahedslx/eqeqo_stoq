CREATE OR REPLACE PROCEDURE money.register_purchase(
	p_currency_symbol TEXT,
	p_warehouse_id INTEGER,
	p_seller_id INTEGER
) AS
$$
DECLARE
	v_purchase_id INTEGER;
	v_transaction_id INTEGER;
	pd RECORD;
BEGIN
	-- Verify that the currency exists
	PERFORM symbol FROM money.currencies WHERE symbol = p_currency_symbol;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Currency with id % not found', p_currency_symbol;
	END IF;

	-- Verify that the seller exists
	PERFORM id FROM people.person WHERE id = p_seller_id;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Seller with id % not found', p_seller_id;
	END IF;
	
	-- Verify that the warehouse exists
	PERFORM id FROM storage.warehouses WHERE id = p_warehouse_id;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Warehouse with id % not found', p_warehouse_id;
	END IF;

	-- Insert the purchase
	INSERT INTO money.purchases (currency_symbol, warehouse_id, seller_id)
	VALUES (p_currency_symbol, p_warehouse_id, p_seller_id)
	RETURNING id INTO v_purchase_id;
END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE PROCEDURE money.register_purchase_detail(
	p_purchase_id INTEGER,
	p_supply_id INTEGER,
	p_quantity NUMERIC,
	p_unit_symbol TEXT,
	p_unit_price NUMERIC
) AS
$$
DECLARE
	v_warehouse_id INTEGER;
BEGIN
	-- Verify that the purchase exists
	SELECT warehouse_id INTO v_warehouse_id FROM money.purchases WHERE id = p_purchase_id;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Purchase with id % not found', p_purchase_id;
	END IF;

	-- Verify that the supply exists
	PERFORM id FROM storage.supplies WHERE id = p_supply_id;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Supply with id % not found', p_supply_id;
	END IF;

	-- Verify that the unit exists
	PERFORM symbol FROM general.measure_units WHERE symbol = p_unit_symbol;
	IF NOT FOUND THEN
		RAISE EXCEPTION 'Unit with id % not found', p_unit_symbol;
	END IF;

	-- Insert the purchase details
	INSERT INTO money.purchase_details (purchase_id, supply_id, quantity, unit_symbol, unit_price)
	VALUES (p_purchase_id, p_supply_id, 1, p_unit_symbol, p_unit_price);

	-- Update transaction
	INSERT INTO storage.transactions (warehouse_id, supply_id, quantity, unit_symbol)
	VALUES (v_warehouse_id, p_supply_id, p_quantity, p_unit_symbol);

	-- Update/insert the warehouse supply
	UPDATE storage.supplies
	SET unit_cost = p_unit_price
	WHERE id = p_supply_id;
	
	IF EXISTS (
		SELECT 1 FROM storage.warehouse_x_supply
		WHERE warehouse_id = v_warehouse_id
		AND supply_id = p_supply_id
	)
	THEN
		UPDATE storage.warehouse_x_supply
		SET quantity = quantity + p_quantity
		WHERE warehouse_id = v_warehouse_id
		AND supply_id = p_supply_id;
	ELSE
		INSERT INTO storage.warehouse_x_supply (warehouse_id, supply_id, quantity, unit_symbol)
		VALUES (v_warehouse_id, p_supply_id, p_quantity, p_unit_symbol);
	END IF;
END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION money.view_purchase(
	p_purchase_id INTEGER
) RETURNS TABLE (
	id INTEGER,
	currency_symbol TEXT,
	warehouse_id INTEGER,
	warehouse_name TEXT,
	seller_id INTEGER,
	seller_name TEXT
) AS
$$
BEGIN
	RETURN QUERY
	SELECT
		p.id,
		p.currency_symbol,
		p.warehouse_id,
		w.name AS warehouse_name,
		p.seller_id,
		s.name AS seller_name
	FROM money.purchases p
	JOIN people.person s ON p.seller_id = s.id
	JOIN storage.warehouses w ON p.warehouse_id = w.id
	WHERE p.id = p_purchase_id;
END;
$$ LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION money.view_purchase_details(
	p_purchase_id INTEGER
) RETURNS TABLE (
	purchase_id INTEGER,
	supply_id INTEGER,
	supply_name TEXT,
	quantity INTEGER,
	unit_symbol TEXT,
	unit_price NUMERIC
) AS
$$
BEGIN
	RETURN QUERY
	SELECT
		pd.purchase_id,
		pd.supply_id,
		s.name AS supply_name,
		pd.quantity,
		pd.unit_symbol,
		pd.unit_price
	FROM money.purchases p
	JOIN money.purchase_details pd ON p.id = pd.purchase_id
	JOIN storage.supplies s ON pd.supply_id = s.id
	WHERE pd.purchase_id = p_purchase_id;
END;
$$ LANGUAGE plpgsql;
