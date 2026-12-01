CREATE TABLE sections (
    id SERIAL PRIMARY KEY,
    template_id INTEGER NOT NULL REFERENCES templates (id),
    title VARCHAR NOT NULL,
    "order" INTEGER DEFAULT 0
);
