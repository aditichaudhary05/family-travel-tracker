DROP TABLE IF EXISTS visited_countries, users;

CREATE TABLE users(
id SERIAL PRIMARY KEY,
name VARCHAR(15) UNIQUE NOT NULL,
color VARCHAR(15)
);

CREATE TABLE visited_countries(
id SERIAL PRIMARY KEY,
country_code CHAR(2) NOT NULL,
user_id INTEGER REFERENCES users(id)
);

CREATE TABLE countries(
id SERIAL PRIMARY KEY,
country_code VARCHAR(2) UNIQUE NOT NULL,
country_name VARCHAR(100)
);


INSERT INTO users (name, color)
VALUES ('User', 'teal');

INSERT INTO visited_countries (country_code, user_id)
VALUES ('FR', 1), ('GB', 1);

SELECT *
FROM visited_countries
JOIN users
ON users.id = user_id;