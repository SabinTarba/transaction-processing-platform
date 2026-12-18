-- Complete schema bootstrap for a fresh transaction database (Oracle).
-- Keep this aligned with the latest Flyway migrations in db/migration.
CREATE TABLE transactions (
    transaction_id VARCHAR2(36) NOT NULL PRIMARY KEY,
    customer_id VARCHAR2(36) NOT NULL,
    account_id VARCHAR2(36) NOT NULL,
    external_reference VARCHAR2(128) NOT NULL UNIQUE,
    amount NUMBER(19, 4) NOT NULL CHECK (amount > 0),
    currency CHAR(3) NOT NULL CHECK (REGEXP_LIKE(currency, '^[A-Z]{3}$')),
    status VARCHAR2(16) DEFAULT 'PENDING' NOT NULL
        CHECK (status IN ('PENDING', 'PROCESSING', 'COMPLETED', 'FAILED', 'CANCELLED')),
    failure_reason VARCHAR2(500),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL
);

CREATE INDEX idx_transactions_status_created_at
    ON transactions (status, created_at DESC);

CREATE INDEX idx_transactions_customer_created_at
    ON transactions (customer_id, created_at DESC);

CREATE INDEX idx_transactions_account_created_at
    ON transactions (account_id, created_at DESC);
