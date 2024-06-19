CREATE SCHEMA IF NOT EXISTS money;



CREATE TABLE IF NOT EXISTS money.currencies (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  symbol TEXT NOT NULL,
  constraint currencies_name_unique UNIQUE (name),
  constraint currencies_symbol_unique UNIQUE (symbol)
);



CREATE TABLE IF NOT EXISTS money.exchange_rates (
  id SERIAL PRIMARY KEY,
  from_currency_id INTEGER REFERENCES money.currencies(id) NOT NULL,
  to_currency_id INTEGER REFERENCES money.currencies(id) NOT NULL,
  rate NUMERIC(10, 2) NOT NULL,
  constraint exchange_rates_unique UNIQUE (from_currency_id, to_currency_id)
);



CREATE TABLE money.purchases (
  id SERIAL PRIMARY KEY,
  seller_id INTEGER REFERENCES people.people(id) NOT NULL,
  currency_id INTEGER REFERENCES money.currencies(id) NOT NULL,
  purchase_time NUMERIC(10, 2) NOT NULL
);
ALTER TABLE money.purchases
ALTER COLUMN purchase_time SET DEFAULT EXTRACT(EPOCH FROM NOW());



CREATE TABLE money.purchase_details (
  id SERIAL PRIMARY KEY,
  purchase_id INTEGER REFERENCES money.purchases(id) NOT NULL,
  supply_id INTEGER REFERENCES storage.supplies(id) NOT NULL,
  unit_price NUMERIC(10, 2) NOT NULL
);



CREATE TABLE money.sales (
  id SERIAL PRIMARY KEY,
  buyer_id INTEGER REFERENCES people.people(id) NOT NULL,
  currency_id INTEGER REFERENCES money.currencies(id) NOT NULL,
  sale_time NUMERIC(10, 2) NOT NULL
);
ALTER TABLE money.sales
ALTER COLUMN sale_time SET DEFAULT EXTRACT(EPOCH FROM NOW());



CREATE TABLE money.sales_details (
  id SERIAL PRIMARY KEY,
  sale_id INTEGER REFERENCES money.sales(id) NOT NULL,
  supply_id INTEGER REFERENCES storage.supplies(id) NOT NULL,
  unit_price NUMERIC(10, 2) NOT NULL
);
