-- warehouses

INSERT INTO storage.warehouses (id,"name",description) VALUES (1,'almacen','almacen unico');
INSERT INTO storage.warehouses (id,"name",description) VALUES (2,'out','externo al negocio');

-- ware categories
INSERT INTO storage.ware_categories (name) VALUES ('abarrotes');
INSERT INTO storage.ware_categories (name) VALUES ('cafeteria');
INSERT INTO storage.ware_categories (name) VALUES ('carnes');
INSERT INTO storage.ware_categories (name) VALUES ('especeria');
INSERT INTO storage.ware_categories (name) VALUES ('licores');
INSERT INTO storage.ware_categories (name) VALUES ('panaderia');
INSERT INTO storage.ware_categories (name) VALUES ('paqueteria');
INSERT INTO storage.ware_categories (name) VALUES ('regional');
INSERT INTO storage.ware_categories (name) VALUES ('vegetales');

-- units
INSERT INTO storage.measurement_units (id, name, symbol) VALUES (1, 'unidades', 'unid.');
INSERT INTO storage.measurement_units (id, name, symbol) VALUES (2, 'docena', 'doc.');

-- equivalences
INSERT INTO storage.measurement_equivalences (unit_i,unit_o,quantity) VALUES (1, 2, 12);
INSERT INTO storage.measurement_equivalences (unit_i,unit_o,quantity) VALUES (2, 1, 1.0/12);

-- wares
INSERT INTO storage.wares (id, name, category_id, unit_id, latest_price) VALUES (1, 'pan yema', 7, 1, 12.0/10);
INSERT INTO storage.wares (id, name, category_id, unit_id, latest_price) VALUES (2, 'pan ciabatta', 7, 1, 0.4);

-- inventory
INSERT INTO storage.inventories (id, warehouse_id, ware_id, quantity) VALUES (1, 1, 1, 10);
