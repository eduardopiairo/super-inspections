-- Seed the initial admin user. The users table has no role or password column yet,
-- so "admin" is identified by name and email only.
INSERT INTO users (name, email)
VALUES ('Admin', 'admin@example.com')
ON CONFLICT (email) DO NOTHING;
