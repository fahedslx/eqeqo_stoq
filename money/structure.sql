CREATE SCHEMA IF NOT EXISTS money;


CREATE TABLE IF NOT EXISTS money.currencies (
  symbol TEXT NOT NULL,
  name TEXT NOT NULL,
  constraint currencies_symbol_unique UNIQUE (symbol),
  constraint currencies_name_unique UNIQUE (name)
);


CREATE TABLE IF NOT EXISTS money.exchange_rates (
  id SERIAL PRIMARY KEY,
  from_currency_symbol TEXT REFERENCES money.currencies(symbol) NOT NULL,
  to_currency_symbol TEXT REFERENCES money.currencies(symbol) NOT NULL,
  rate NUMERIC(10, 2) NOT NULL,
  constraint exchange_rates_unique UNIQUE (from_currency_symbol, to_currency_symbol)
);


CREATE TABLE money.purchases (
  id SERIAL PRIMARY KEY,
  seller_id INTEGER REFERENCES people.person(id) NOT NULL,
  warehouse_id INTEGER REFERENCES storage.warehouses(id) NOT NULL,  
  currency_symbol TEXT REFERENCES money.currencies(symbol) NOT NULL,
  purchase_time NUMERIC NOT NULL
);
ALTER TABLE money.purchases
ALTER COLUMN purchase_time SET DEFAULT EXTRACT(EPOCH FROM NOW());


CREATE TABLE money.purchase_details (
  purchase_id INTEGER REFERENCES money.purchases(id) NOT NULL,
  supply_id INTEGER REFERENCES storage.supplies(id) NOT NULL,
  quantity INTEGER NOT NULL,
  unit_symbol TEXT REFERENCES general.measure_units(symbol) NOT NULL,
  unit_price NUMERIC(10, 2) NOT NULL,
  PRIMARY KEY (purchase_id, supply_id),
  constraint purchase_id_supply_id_unique UNIQUE (purchase_id, supply_id)
);


CREATE TABLE money.sales (
  id SERIAL PRIMARY KEY,
  buyer_id INTEGER REFERENCES people.person(id) NOT NULL,
  currency_symbol TEXT REFERENCES money.currencies(symbol) NOT NULL,
  sale_time NUMERIC(10, 2) NOT NULL
);
ALTER TABLE money.sales
ALTER COLUMN sale_time SET DEFAULT EXTRACT(EPOCH FROM NOW());


CREATE TABLE money.sale_details (
  id SERIAL PRIMARY KEY,
  sale_id INTEGER REFERENCES money.sales(id) NOT NULL,
  supply_id INTEGER REFERENCES storage.supplies(id) NOT NULL,
  unit_price NUMERIC(10, 2) NOT NULL
);
