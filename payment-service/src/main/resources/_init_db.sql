-- Complete schema bootstrap for a fresh payment database (Oracle).
-- Keep this aligned with the latest Flyway migrations in db/migration.
CREATE TABLE payments (
    payment_id VARCHAR2(36) NOT NULL PRIMARY KEY,
    customer_id VARCHAR2(36) NOT NULL,
    transaction_id VARCHAR2(36) NOT NULL,
    amount NUMBER(19, 4) NOT NULL CHECK (amount > 0),
    currency CHAR(3) NOT NULL CHECK (REGEXP_LIKE(currency, '^[A-Z]{3}$')),
    payment_method VARCHAR2(32) NOT NULL,
    status VARCHAR2(16) DEFAULT 'PENDING' NOT NULL
        CHECK (status IN ('PENDING', 'PROCESSING', 'SUCCEEDED', 'FAILED', 'CANCELLED', 'REFUNDED')),
    provider_reference VARCHAR2(128),
    failure_reason VARCHAR2(500),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL
);

CREATE INDEX idx_payments_transaction_id
    ON payments (transaction_id);

CREATE INDEX idx_payments_customer_created_at
    ON payments (customer_id, created_at DESC);

CREATE INDEX idx_payments_status_created_at
    ON payments (status, created_at DESC);
