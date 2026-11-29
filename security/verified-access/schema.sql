-- VO-SEC-002 development schema; not applied.
PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS access_requests (
 id TEXT PRIMARY KEY,
 declared_name TEXT NOT NULL CHECK(length(declared_name) BETWEEN 1 AND 120),
 organisation TEXT NOT NULL CHECK(length(organisation) BETWEEN 1 AND 160),
 email TEXT NOT NULL CHECK(length(email) <= 254),
 vacancy_reference TEXT CHECK(length(vacancy_reference) <= 160),
 status TEXT NOT NULL DEFAULT 'unverified' CHECK(status IN ('unverified','pending_review','approved','rejected','revoked')),
 created_at INTEGER NOT NULL,
 verified_at INTEGER,
 expires_at INTEGER NOT NULL,
 CHECK(expires_at > created_at),
 CHECK(status NOT IN ('approved','pending_review') OR verified_at IS NOT NULL)
);
CREATE INDEX IF NOT EXISTS requests_expiry ON access_requests(expires_at);
CREATE TABLE IF NOT EXISTS email_challenges (
 request_id TEXT PRIMARY KEY REFERENCES access_requests(id) ON DELETE CASCADE,
 token_hash TEXT NOT NULL UNIQUE,
 expires_at INTEGER NOT NULL,
 attempts INTEGER NOT NULL DEFAULT 0 CHECK(attempts BETWEEN 0 AND 5),
 consumed_at INTEGER
);
CREATE TABLE IF NOT EXISTS access_sessions (
 token_hash TEXT PRIMARY KEY,
 request_id TEXT NOT NULL REFERENCES access_requests(id) ON DELETE CASCADE,
 expires_at INTEGER NOT NULL
);
CREATE TABLE IF NOT EXISTS document_events (
 id TEXT PRIMARY KEY,
 request_id TEXT NOT NULL REFERENCES access_requests(id) ON DELETE CASCADE,
 document TEXT NOT NULL CHECK(document IN ('cv','portfolio')),
 response_category TEXT NOT NULL CHECK(response_category IN ('full_response','partial_response','not_modified','other_response')),
 created_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS events_created ON document_events(created_at);
-- Domain eligibility is explicitly maintained by the owner; empty by default.
CREATE TABLE IF NOT EXISTS business_domains (
 domain TEXT PRIMARY KEY,
 enabled INTEGER NOT NULL DEFAULT 0 CHECK(enabled IN (0,1))
);
