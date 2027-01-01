-- 1. Check PostgreSQL version
SELECT version();

-- 2. Insert valid data
INSERT INTO users (full_name, email)
VALUES ('Alice Brown', 'alice@example.com');

INSERT INTO workspaces (code, capacity, hourly_rate)
VALUES
    ('A-101', 4, 500),
    ('A-102', 6, 750);

-- 3. Create a booking
INSERT INTO
    bookings (
        user_id,
        workspace_id,
        starts_at,
        ends_at,
        total_price
    )
VALUES (
    (
        SELECT id FROM users
        WHERE email = 'alice@example.com'
    ),
    (
        SELECT id FROM workspaces
        WHERE code = 'A-101'
    ),
    '2027-01-10 12:00:00+03',
    '2027-01-10 14:00:00+03',
    1000
);

-- 4. Read data
SELECT * FROM users;
SELECT * FROM workspaces;
SELECT * FROM bookings;

-- 5. Negative foreign key test (expected error)
-- Uncomment and execute separately.

INSERT INTO bookings (
    user_id,
    workspace_id,
    starts_at,
    ends_at,
    total_price
)
VALUES (
    999999,
    999999,
    '2027-01-10 12:00:00+03',
    '2027-01-10 14:00:00+03',
    1000
);
