CREATE TABLE users (
    -- instead of BIGSERIAL to prevent manual specifiying
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE CHECK (position('@' IN email) > 1),
    phone TEXT,
    user_role TEXT NOT NULL DEFAULT 'customer'
    CHECK (user_role IN ('customer', 'receptionist', 'admin')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE workspaces (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    code TEXT NOT NULL UNIQUE,
    capacity INT NOT NULL CHECK (capacity > 0),
    hourly_rate NUMERIC(10, 2) NOT NULL CHECK (hourly_rate > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE bookings (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    user_id BIGINT NOT NULL
    REFERENCES users (id) ON DELETE RESTRICT,

    workspace_id BIGINT NOT NULL
    REFERENCES workspaces (id) ON DELETE RESTRICT,

    starts_at TIMESTAMPTZ NOT NULL,
    ends_at TIMESTAMPTZ NOT NULL,

    total_price NUMERIC(10, 2) NOT NULL CHECK (total_price > 0),

    status TEXT NOT NULL DEFAULT 'pending'
    CHECK (status IN (
        'pending',
        'confirmed',
        'cancelled',
        'expired',
        'checked_in',
        'completed',
        'no_show'
    )),

    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    checked_in_at TIMESTAMPTZ,

    CONSTRAINT valid_booking_interval CHECK (ends_at > starts_at)
);
