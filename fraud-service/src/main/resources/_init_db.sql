-- Complete schema bootstrap for a fresh fraud database (Oracle).
-- Keep this aligned with the latest Flyway migrations in db/migration.
CREATE TABLE fraud_checks (
    fraud_check_id VARCHAR2(36) NOT NULL PRIMARY KEY,
    customer_id VARCHAR2(36) NOT NULL,
    payment_id VARCHAR2(36) NOT NULL,
    risk_score NUMBER(5, 4) NOT NULL CHECK (risk_score >= 0 AND risk_score <= 1),
    decision VARCHAR2(16) NOT NULL
        CHECK (decision IN ('ALLOW', 'REVIEW', 'DENY')),
    reason VARCHAR2(500),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL
);

CREATE INDEX idx_fraud_checks_payment_id
    ON fraud_checks (payment_id);

CREATE INDEX idx_fraud_checks_customer_created_at
    ON fraud_checks (customer_id, created_at DESC);

CREATE INDEX idx_fraud_checks_decision_created_at
    ON fraud_checks (decision, created_at DESC);
