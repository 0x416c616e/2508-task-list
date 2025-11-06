-- add -U postgres to db:schema in package.json
-- remove -d tasklist to db:schema in package.json
-- rename example.env to .env
-- put in postgres username nad password in DATABASE_URL environment variable
-- create new environment variable, JWT_SECRET, with a secret value
-- npm run db:schema
-- npm run db:seed

DROP DATABASE IF EXISTS tasklist;
CREATE DATABASE tasklist;
\c tasklist;

DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id serial PRIMARY KEY,
  username text UNIQUE NOT NULL,
  password text NOT NULL
);

CREATE TABLE tasks (
  id serial PRIMARY KEY,
  title text NOT NULL,
  done boolean DEFAULT false NOT NULL,
  user_id integer NOT NULL REFERENCES users(id) ON DELETE CASCADE
);

