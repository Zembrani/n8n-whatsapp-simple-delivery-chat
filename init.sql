-- Users table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name TEXT NOT NULL,
    phone TEXT UNIQUE NOT NULL
);

-- Orders table
CREATE TABLE IF NOT EXISTS orders (
    id BIGINT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    address TEXT NOT NULL,
    package TEXT NOT NULL,
    delivery_date DATE   NOT NULL,
    delivery_hour INTEGER NOT NULL CHECK (delivery_hour BETWEEN 0 AND 23),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_orders_user_id ON orders(user_id);
-- Seed data (idempotent)

CREATE OR REPLACE VIEW public.user_orders AS
SELECT
  u.phone,
  o.address,
  o.package,
  o.delivery_date,
  o.delivery_hour
FROM public.users u
LEFT JOIN public.orders o ON u.id = o.user_id;

BEGIN;

-- Insert users;
INSERT INTO users (name, phone)
VALUES
  ('Renato', '554798765432'),
  ('Alice',  '554798765433')
ON CONFLICT (phone) DO UPDATE SET name = EXCLUDED.name;

-- Insert orders referencing users by phone
INSERT INTO orders (user_id, address, package, delivery_date, delivery_hour)
VALUES
  ((SELECT id FROM users WHERE phone = '554798765432'), '123 Maple Street, Brooklyn, NY 11201', 'Box A', '2025-11-11','10'),
  ((SELECT id FROM users WHERE phone = '554798765432'), '123 Main St, Cityville', 'Box B', '2025-11-12','10'),
  ((SELECT id FROM users WHERE phone = '554798765432'), '456 Oak Avenue, Apt 7C, New York, NY 10001', 'Box C', '2025-11-12','14'),
  ((SELECT id FROM users WHERE phone = '554798765432'), 'The Empire State Building, 350 5th Ave, New York, NY 10118', 'Box D', '2025-11-13', '17')
ON CONFLICT DO NOTHING;

-- ROLLBACK;
COMMIT;