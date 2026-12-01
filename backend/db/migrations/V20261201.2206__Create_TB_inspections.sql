CREATE TABLE inspections (
    id SERIAL PRIMARY KEY,
    template_id INTEGER NOT NULL REFERENCES templates (id),
    schedule_id INTEGER REFERENCES schedules (id),
    site_id INTEGER REFERENCES sites (id),
    assigned_user_id INTEGER REFERENCES users (id),
    title VARCHAR NOT NULL,
    status VARCHAR DEFAULT 'pending',
    created_at TIMESTAMPTZ DEFAULT now(),
    completed_at TIMESTAMPTZ
);
