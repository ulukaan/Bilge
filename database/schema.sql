PRAGMA foreign_keys = ON;
PRAGMA journal_mode = WAL;
PRAGMA synchronous = NORMAL;
PRAGMA busy_timeout = 5000;

CREATE TABLE IF NOT EXISTS roles (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    code TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    email TEXT UNIQUE,
    password_hash TEXT NOT NULL,
    display_name TEXT NOT NULL,
    is_active INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0,1)),
    last_login_at TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS user_roles (
    user_id INTEGER NOT NULL,
    role_id INTEGER NOT NULL,
    assigned_by INTEGER,
    assigned_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT,
    FOREIGN KEY (role_id) REFERENCES roles(id) ON DELETE RESTRICT,
    FOREIGN KEY (assigned_by) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS research_cases (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    case_code TEXT NOT NULL UNIQUE,
    title TEXT NOT NULL,
    subject_type TEXT NOT NULL CHECK (subject_type IN ('person','organization','company','topic','mixed')),
    purpose TEXT NOT NULL,
    scope_description TEXT NOT NULL,
    out_of_scope TEXT,
    legal_basis_review TEXT,
    status TEXT NOT NULL DEFAULT 'draft'
      CHECK (status IN ('draft','collecting','verification','analysis','review','completed','update_required','archived')),
    priority TEXT NOT NULL DEFAULT 'normal' CHECK (priority IN ('low','normal','high','critical')),
    owner_user_id INTEGER NOT NULL,
    opened_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    target_review_at TEXT,
    closed_at TEXT,
    retention_review_at TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (owner_user_id) REFERENCES users(id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS entities (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    entity_code TEXT NOT NULL UNIQUE,
    entity_type TEXT NOT NULL CHECK (entity_type IN ('person','organization','company','government_body','media_outlet','other')),
    canonical_name TEXT NOT NULL,
    description TEXT,
    country_code TEXT,
    website_url TEXT,
    identity_status TEXT NOT NULL DEFAULT 'unresolved'
      CHECK (identity_status IN ('unresolved','provisional','confirmed','merged','archived')),
    created_by INTEGER NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    archived_at TEXT,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS entity_aliases (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    entity_id INTEGER NOT NULL,
    alias TEXT NOT NULL,
    alias_type TEXT NOT NULL DEFAULT 'alternative'
      CHECK (alias_type IN ('alternative','former_name','abbreviation','transliteration','title')),
    language_code TEXT,
    source_document_id INTEGER,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (entity_id) REFERENCES entities(id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS case_entities (
    case_id INTEGER NOT NULL,
    entity_id INTEGER NOT NULL,
    relevance_note TEXT,
    added_by INTEGER NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (case_id, entity_id),
    FOREIGN KEY (case_id) REFERENCES research_cases(id) ON DELETE RESTRICT,
    FOREIGN KEY (entity_id) REFERENCES entities(id) ON DELETE RESTRICT,
    FOREIGN KEY (added_by) REFERENCES users(id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS sources (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    source_code TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    publisher TEXT,
    source_type TEXT NOT NULL
      CHECK (source_type IN ('official_register','government','court','company_filing','news','academic','ngo','social_public','open_data','other')),
    base_url TEXT,
    country_code TEXT,
    primary_source INTEGER NOT NULL DEFAULT 0 CHECK (primary_source IN (0,1)),
    reliability_class TEXT CHECK (reliability_class IN ('A','B','C','D','E')),
    access_method TEXT NOT NULL DEFAULT 'manual'
      CHECK (access_method IN ('manual','rss','api','open_dataset')),
    terms_url TEXT,
    robots_checked_at TEXT,
    automation_allowed INTEGER NOT NULL DEFAULT 0 CHECK (automation_allowed IN (0,1)),
    notes TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS source_documents (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    document_code TEXT NOT NULL UNIQUE,
    source_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    canonical_url TEXT NOT NULL,
    publisher TEXT,
    document_type TEXT NOT NULL DEFAULT 'webpage'
      CHECK (document_type IN ('webpage','news','press_release','filing','report','dataset','pdf','other')),
    published_at TEXT,
    accessed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    language_code TEXT DEFAULT 'tr',
    short_description TEXT,
    content_hash_sha256 TEXT,
    mime_type TEXT,
    local_storage_key TEXT,
    copyright_review TEXT NOT NULL DEFAULT 'link_only'
      CHECK (copyright_review IN ('link_only','permitted_copy','restricted','unknown')),
    created_by INTEGER NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (source_id) REFERENCES sources(id) ON DELETE RESTRICT,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE RESTRICT,
    UNIQUE(source_id, canonical_url)
);

CREATE TABLE IF NOT EXISTS claims (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    claim_code TEXT NOT NULL UNIQUE,
    case_id INTEGER NOT NULL,
    subject_entity_id INTEGER,
    claim_text TEXT NOT NULL,
    claim_type TEXT NOT NULL
      CHECK (claim_type IN ('fact_about_document','biographical','role','corporate','financial','event','statement','other')),
    verification_status TEXT NOT NULL DEFAULT 'unverified'
      CHECK (verification_status IN ('unverified','single_source','partially_verified','verified','contradicted','disproved','unclear')),
    valid_from TEXT,
    valid_to TEXT,
    reviewer_user_id INTEGER,
    reviewed_at TEXT,
    reviewer_note TEXT,
    created_by INTEGER NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    archived_at TEXT,
    FOREIGN KEY (case_id) REFERENCES research_cases(id) ON DELETE RESTRICT,
    FOREIGN KEY (subject_entity_id) REFERENCES entities(id) ON DELETE RESTRICT,
    FOREIGN KEY (reviewer_user_id) REFERENCES users(id) ON DELETE SET NULL,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS claim_sources (
    claim_id INTEGER NOT NULL,
    document_id INTEGER NOT NULL,
    evidence_role TEXT NOT NULL CHECK (evidence_role IN ('supports','contradicts','context')),
    passage_note TEXT,
    source_independence_group TEXT,
    assessed_by INTEGER,
    assessed_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (claim_id, document_id, evidence_role),
    FOREIGN KEY (claim_id) REFERENCES claims(id) ON DELETE RESTRICT,
    FOREIGN KEY (document_id) REFERENCES source_documents(id) ON DELETE RESTRICT,
    FOREIGN KEY (assessed_by) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS relationships (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    relationship_code TEXT NOT NULL UNIQUE,
    case_id INTEGER NOT NULL,
    source_entity_id INTEGER NOT NULL,
    target_entity_id INTEGER NOT NULL,
    relationship_type TEXT NOT NULL,
    relationship_description TEXT,
    status TEXT NOT NULL DEFAULT 'alleged'
      CHECK (status IN ('alleged','documented','disputed','ended','unknown')),
    valid_from TEXT,
    valid_to TEXT,
    claim_id INTEGER NOT NULL,
    created_by INTEGER NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (source_entity_id <> target_entity_id),
    FOREIGN KEY (case_id) REFERENCES research_cases(id) ON DELETE RESTRICT,
    FOREIGN KEY (source_entity_id) REFERENCES entities(id) ON DELETE RESTRICT,
    FOREIGN KEY (target_entity_id) REFERENCES entities(id) ON DELETE RESTRICT,
    FOREIGN KEY (claim_id) REFERENCES claims(id) ON DELETE RESTRICT,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS events (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    event_code TEXT NOT NULL UNIQUE,
    case_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    description TEXT,
    event_date TEXT,
    date_precision TEXT NOT NULL DEFAULT 'day'
      CHECK (date_precision IN ('day','month','year','unknown')),
    event_type TEXT,
    claim_id INTEGER,
    created_by INTEGER NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (case_id) REFERENCES research_cases(id) ON DELETE RESTRICT,
    FOREIGN KEY (claim_id) REFERENCES claims(id) ON DELETE SET NULL,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS analyst_notes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    case_id INTEGER NOT NULL,
    related_claim_id INTEGER,
    note_type TEXT NOT NULL CHECK (note_type IN ('analysis','hypothesis','limitation','question','recommendation')),
    note_text TEXT NOT NULL,
    confidence_label TEXT CHECK (confidence_label IN ('low','moderate','high','not_assessed')),
    author_user_id INTEGER NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (case_id) REFERENCES research_cases(id) ON DELETE RESTRICT,
    FOREIGN KEY (related_claim_id) REFERENCES claims(id) ON DELETE SET NULL,
    FOREIGN KEY (author_user_id) REFERENCES users(id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS monitoring_rules (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    case_id INTEGER NOT NULL,
    entity_id INTEGER,
    rule_name TEXT NOT NULL,
    query_expression TEXT NOT NULL,
    source_id INTEGER,
    cadence_minutes INTEGER NOT NULL DEFAULT 1440 CHECK (cadence_minutes >= 30),
    is_active INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0,1)),
    last_checked_at TEXT,
    next_check_at TEXT,
    created_by INTEGER NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (case_id) REFERENCES research_cases(id) ON DELETE RESTRICT,
    FOREIGN KEY (entity_id) REFERENCES entities(id) ON DELETE SET NULL,
    FOREIGN KEY (source_id) REFERENCES sources(id) ON DELETE SET NULL,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS monitoring_items (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    rule_id INTEGER NOT NULL,
    source_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    canonical_url TEXT NOT NULL,
    published_at TEXT,
    discovered_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    summary TEXT,
    content_hash_sha256 TEXT,
    review_status TEXT NOT NULL DEFAULT 'pending'
      CHECK (review_status IN ('pending','accepted','rejected','duplicate')),
    linked_document_id INTEGER,
    FOREIGN KEY (rule_id) REFERENCES monitoring_rules(id) ON DELETE RESTRICT,
    FOREIGN KEY (source_id) REFERENCES sources(id) ON DELETE RESTRICT,
    FOREIGN KEY (linked_document_id) REFERENCES source_documents(id) ON DELETE SET NULL,
    UNIQUE(rule_id, canonical_url)
);

CREATE TABLE IF NOT EXISTS reports (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    report_code TEXT NOT NULL UNIQUE,
    case_id INTEGER NOT NULL,
    report_type TEXT NOT NULL CHECK (report_type IN ('executive_summary','full_report','update_report','source_register')),
    version_number INTEGER NOT NULL DEFAULT 1,
    status TEXT NOT NULL DEFAULT 'draft' CHECK (status IN ('draft','review','approved','published','withdrawn')),
    file_key TEXT,
    generated_at TEXT,
    approved_by INTEGER,
    approved_at TEXT,
    created_by INTEGER NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (case_id) REFERENCES research_cases(id) ON DELETE RESTRICT,
    FOREIGN KEY (approved_by) REFERENCES users(id) ON DELETE SET NULL,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE RESTRICT,
    UNIQUE(case_id, report_type, version_number)
);

CREATE TABLE IF NOT EXISTS audit_logs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    action TEXT NOT NULL,
    table_name TEXT,
    record_id TEXT,
    request_id TEXT,
    ip_pseudonym TEXT,
    details_json TEXT,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_cases_status ON research_cases(status);
CREATE INDEX IF NOT EXISTS idx_entities_name ON entities(canonical_name);
CREATE INDEX IF NOT EXISTS idx_entities_type ON entities(entity_type);
CREATE INDEX IF NOT EXISTS idx_sources_type ON sources(source_type);
CREATE INDEX IF NOT EXISTS idx_docs_published ON source_documents(published_at);
CREATE INDEX IF NOT EXISTS idx_docs_url ON source_documents(canonical_url);
CREATE INDEX IF NOT EXISTS idx_claims_case_status ON claims(case_id, verification_status);
CREATE INDEX IF NOT EXISTS idx_claims_subject ON claims(subject_entity_id);
CREATE INDEX IF NOT EXISTS idx_relationships_nodes ON relationships(source_entity_id, target_entity_id);
CREATE INDEX IF NOT EXISTS idx_events_date ON events(event_date);
CREATE INDEX IF NOT EXISTS idx_monitoring_next ON monitoring_rules(is_active, next_check_at);
CREATE INDEX IF NOT EXISTS idx_monitoring_review ON monitoring_items(review_status);
CREATE INDEX IF NOT EXISTS idx_audit_created ON audit_logs(created_at);

INSERT OR IGNORE INTO roles(code, name) VALUES
('administrator','Sistem yöneticisi'),
('research_director','Araştırma direktörü'),
('researcher','Araştırmacı'),
('analyst','Analist'),
('reviewer','Kontrol uzmanı'),
('viewer','Salt okunur kullanıcı');
