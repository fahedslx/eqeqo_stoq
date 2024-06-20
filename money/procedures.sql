	CREATE OR REPLACE PROCEDURE money.register_purchase(
		p_currency_symbol TEXT,
		p_warehouse_id INTEGER,
		p_seller_id INTEGER,
		p_purchase_details money.purchase_details[]
	) AS
	$$
	DECLARE
		v_purchase_id INTEGER;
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

		-- Verify purchase details
		IF p_purchase_details IS NULL OR cardinality(p_purchase_details) = 0 THEN
			RAISE EXCEPTION 'Missing purchase details';
		END IF;
		
		-- Insert the purchase
		INSERT INTO money.purchases (currency_symbol, warehouse_id, seller_id)
		VALUES (p_currency_symbol, p_warehouse_id, p_seller_id)
		RETURNING id INTO v_purchase_id;

		-- Insert the purchase details
		FOREACH pd IN ARRAY p_purchase_details LOOP
			INSERT INTO money.purchase_details (purchase_id, supply_id, quantity, unit_price)
			VALUES (v_purchase_id, pd.supply_id, pd.quantity, pd.unit_price);
		END LOOP;

		-- Update inventory and register money
		FOR pd IN SELECT * FROM unnest(p_purchase_details) AS x(supply_id INTEGER, quantity NUMERIC, unit_price NUMERIC) LOOP
			INSERT INTO storage.transactions (warehouse_id, supply_id, quantity, unit_id)
			VALUES (1, pd.supply_id, pd.quantity, 1);

			UPDATE storage.warehouse_x_supply
			SET quantity = quantity + pd.quantity,
				last_transaction_id = currval('storage.money_id_seq')
			WHERE supply_id = pd.supply_id AND warehouse_id = 1;
		END LOOP;
	END;
	$$ LANGUAGE plpgsql;
