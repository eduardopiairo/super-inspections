CREATE TABLE templates (
    id SERIAL PRIMARY KEY,
    title VARCHAR NOT NULL,
    description VARCHAR DEFAULT ''
);
