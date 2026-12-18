-- Complete schema bootstrap for a fresh ledger database (Oracle).
-- Keep this aligned with the latest Flyway migrations in db/migration.
CREATE TABLE ledger_entries (
    entry_id VARCHAR2(36) NOT NULL PRIMARY KEY,
    transaction_id VARCHAR2(36) NOT NULL,
    account_id VARCHAR2(128) NOT NULL,
    entry_type VARCHAR2(8) NOT NULL CHECK (entry_type IN ('DEBIT', 'CREDIT')),
    amount NUMBER(19, 4) NOT NULL CHECK (amount > 0),
    currency CHAR(3) NOT NULL CHECK (REGEXP_LIKE(currency, '^[A-Z]{3}$')),
    description VARCHAR2(500),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL
);

CREATE INDEX idx_ledger_entries_transaction_id
    ON ledger_entries (transaction_id);

CREATE INDEX idx_ledger_entries_account_created_at
    ON ledger_entries (account_id, created_at DESC);
