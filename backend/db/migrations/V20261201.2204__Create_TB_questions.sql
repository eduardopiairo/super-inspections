CREATE TABLE questions (
    id SERIAL PRIMARY KEY,
    section_id INTEGER NOT NULL REFERENCES sections (id),
    text VARCHAR NOT NULL,
    response_type VARCHAR NOT NULL DEFAULT 'yes_no',
    options JSON,
    required BOOLEAN DEFAULT TRUE,
    "order" INTEGER DEFAULT 0
);
