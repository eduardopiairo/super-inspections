CREATE TABLE actions (
    id SERIAL PRIMARY KEY,
    inspection_id INTEGER REFERENCES inspections (id),
    question_id INTEGER REFERENCES questions (id),
    site_id INTEGER REFERENCES sites (id),
    description VARCHAR NOT NULL,
    status VARCHAR DEFAULT 'open',
    assigned_user_id INTEGER REFERENCES users (id),
    due_date DATE,
    frequency VARCHAR NOT NULL DEFAULT 'once'
);
