CREATE TABLE answers (
    id SERIAL PRIMARY KEY,
    inspection_id INTEGER NOT NULL REFERENCES inspections (id),
    question_id INTEGER NOT NULL REFERENCES questions (id),
    value JSON
);
