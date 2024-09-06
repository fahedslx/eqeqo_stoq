CREATE SCHEMA IF NOT EXISTS people;


CREATE TYPE people.document_type AS ENUM ('DNI', 'CE', 'RUC');

CREATE TYPE people.person_type AS ENUM ('N', 'J');


CREATE TABLE people.role (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  UNIQUE (name)
);


CREATE TABLE people.permission (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL DEFAULT ''::TEXT,
  UNIQUE (name)
);


CREATE TABLE people.role_permission (
  id SERIAL PRIMARY KEY,
  role_id INTEGER REFERENCES people.role(id) NOT NULL,
  permission TEXT NOT NULL,
  UNIQUE (role_id, permission)
);


CREATE TABLE IF NOT EXISTS people.person (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  person_type people.person_type NOT NULL DEFAULT 'N',
  document_type people.document_type NOT NULL DEFAULT 'DNI',
  document_number TEXT NOT NULL,
  created_at NUMERIC NOT NULL,
  removed_at NUMERIC DEFAULT NULL,
  UNIQUE (document_type, document_number)
);
ALTER TABLE people.person
ALTER COLUMN created_at SET DEFAULT EXTRACT(EPOCH FROM NOW());


CREATE TABLE people.person_role (
  id SERIAL PRIMARY KEY,
  person_id INTEGER REFERENCES people.person(id) NOT NULL,
  role_id INTEGER REFERENCES people.role(id) NOT NULL,
  UNIQUE (person_id, role_id)
);
