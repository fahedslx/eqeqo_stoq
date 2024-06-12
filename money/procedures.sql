/*
* Inserts a new purchase in the money schema, inserts purchase details, and updates inventory.
* @param {INTEGER} p_currency_id - The ID of the currency to use for the purchase.
* @param {NUMERIC} p_total_amount - The total amount of the purchase.
* @param {RECORD[]} p_purchase_details - An array of purchase details, including supply_id, quantity, and unit_price.
*/
CREATE OR REPLACE PROCEDURE money.register_purchase(
	p_currency_id INTEGER,
	p_total_amount NUMERIC(10, 2),
	p_purchase_details money.purchase_details[]
) AS
$$
DECLARE
	v_purchase_id INTEGER;
	pd RECORD;
BEGIN
	-- 1. Insert the purchase
	INSERT INTO money.purchases (currency_id, total_amount)
	VALUES (p_currency_id, p_total_amount)
	RETURNING id INTO v_purchase_id;

	-- 2. Insert the purchase details
	FOREACH pd IN ARRAY p_purchase_details LOOP
		INSERT INTO money.purchase_details (purchase_id, supply_id, quantity, unit_price)
		VALUES (v_purchase_id, pd.supply_id, pd.quantity, pd.unit_price);
	END LOOP;

	-- 3. Update inventory and register money
	FOR pd IN SELECT * FROM unnest(p_purchase_details) AS x(supply_id INTEGER, quantity NUMERIC, unit_price NUMERIC) LOOP
		INSERT INTO storage.money (warehouse_id, supply_id, transaction_type, quantity, purchase_id)
		VALUES (1, pd.supply_id, 'entrada', pd.quantity, v_purchase_id);

		UPDATE storage.warehouse_x_supply
		SET quantity = quantity + pd.quantity,
			last_transaction_id = currval('storage.money_id_seq')
		WHERE supply_id = pd.supply_id AND warehouse_id = 1;
	END LOOP;
END;
$$ LANGUAGE plpgsql;

/*
* Registers a new purchase in the money schema, inserts purchase details, updates inventory.
* @param {INTEGER} p_currency_id - The ID of the currency used for the purchase.
* @param {NUMERIC} p_total_amount - The total amount of the purchase.
* @param {RECORD[]} p_purchase_details - An array of purchase details, including supply_id, quantity, and unit_price.
*/
CREATE OR REPLACE PROCEDURE money.register_purchase(
	p_currency_id INTEGER,
	p_total_amount NUMERIC(10, 2),
	p_purchase_details money.purchase_details[]
) AS
$$
DECLARE
	v_purchase_id INTEGER;
	pd RECORD;
BEGIN
	-- 1. Insert the purchase
	INSERT INTO money.purchases (currency_id, total_amount)
	VALUES (p_currency_id, p_total_amount)
	RETURNING id INTO v_purchase_id;

	-- 2. Insert the purchase details
	FOREACH pd IN ARRAY p_purchase_details LOOP
		INSERT INTO money.purchase_details (purchase_id, supply_id, quantity, unit_price)
		VALUES (v_purchase_id, pd.supply_id, pd.quantity, pd.unit_price);
	END LOOP;

	-- 3. Update inventory and register money
	FOR pd IN SELECT * FROM unnest(p_purchase_details) AS x(supply_id INTEGER, quantity NUMERIC, unit_price NUMERIC) LOOP
		INSERT INTO storage.money (warehouse_id, supply_id, transaction_type, quantity, purchase_id)
		VALUES (1, pd.supply_id, 'entrada', pd.quantity, v_purchase_id);

		UPDATE storage.warehouse_x_supply
		SET quantity = quantity + pd.quantity,
			last_transaction_id = currval('storage.money_id_seq')
		WHERE supply_id = pd.supply_id AND warehouse_id = 1;
	END LOOP;
END;
$$ LANGUAGE plpgsql;
