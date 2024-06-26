\c devdb;

-- -- select all products for hamburguesa
-- SELECT * FROM manufacturing.calculate_ingredients_quantity_for_recipe(
-- 	'hamburguesa', 1, 'u'
-- );

-- -- increment supply quantity
-- CALL storage.increment_supply('azucar blanco', 'almacen1', 10.0, 'kg');

-- SELECT s.name, w.name, ws.quantity FROM storage.supplies s JOIN storage.warehouse_x_supply ws ON s.id = ws.supply_id JOIN storage.warehouses w ON ws.warehouse_id = w.id WHERE s.name = 'azucar blanco';
-- SELECT * from storage.transactions;


-- -- Insert money purchase
-- SELECT * FROM money.purchases;

-- -- use money.register_purchase
-- CALL money.register_purchase('PEN'::TEXT, 1, 1);
-- CALL money.register_purchase_detail(1, 1, 250, 'g'::TEXT, 1000);
-- CALL money.register_purchase_detail(1, 2, 1, 'u'::TEXT, 1000);
-- SELECT * FROM money.view_purchase(1);
-- SELECT * FROM money.view_purchase_details(1);

-- -- test measure units conversion
-- SELECT * FROM general.convert_measure_units('g'::TEXT, 'kg'::TEXT, 250.0);

-- test ingredients cost
SELECT * FROM manufacturing.calculate_ingredients_cost_for_recipe('hamburguesa', 1, 'u');
SELECT * FROM manufacturing.calculate_total_cost_for_recipe('hamburguesa', 1, 'u') AS cost;
