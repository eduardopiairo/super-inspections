CREATE TABLE schedules (
    id SERIAL PRIMARY KEY,
    template_id INTEGER NOT NULL REFERENCES templates (id),
    frequency VARCHAR NOT NULL DEFAULT 'once',
    start_date DATE NOT NULL,
    site_id INTEGER REFERENCES sites (id),
    assigned_user_id INTEGER REFERENCES users (id),
    active BOOLEAN DEFAULT TRUE
);
