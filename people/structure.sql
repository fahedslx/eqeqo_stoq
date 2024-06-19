CREATE SCHEMA IF NOT EXISTS people;


CREATE TYPE people.document_type AS ENUM ('DNI', 'CE', 'RUC');

CREATE TYPE people.person_type AS ENUM ('N', 'J');

CREATE TYPE people.role AS ENUM ('admin', 'user');



CREATE TABLE IF NOT EXISTS people.people (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  role people.role NOT NULL DEFAULT 'user',
  person_type people.person_type NOT NULL DEFAULT 'N',
  document_type people.document_type NOT NULL DEFAULT 'DNI',
  document_number TEXT NOT NULL,
  created_at NUMERIC NOT NULL,
  removed_at NUMERIC DEFAULT NULL,
  UNIQUE (document_type, document_number)
);
ALTER TABLE people.people
ALTER COLUMN created_at SET DEFAULT EXTRACT(EPOCH FROM NOW());
