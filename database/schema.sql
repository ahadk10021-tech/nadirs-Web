-- =====================================================================
-- Nadir Ali Career Academy (NCA) — Enrollment Database Schema
-- Address: Nawa Killi Abdul Khaliq Road
-- Contact: na03158386@gmail.com
--
-- Compatible with MySQL 8+, MariaDB, SQLite, and PostgreSQL (minor syntax
-- adjustments noted inline). This mirrors the exact object store used by
-- the built-in zero-setup IndexedDB database inside Nadir'sWeb.html
-- (Database: "NCA_Academy_DB", Store: "enrollments").
-- =====================================================================

CREATE TABLE IF NOT EXISTS enrollments (
    id                INTEGER PRIMARY KEY AUTOINCREMENT, -- MySQL: INT AUTO_INCREMENT PRIMARY KEY
    enrollment_code   VARCHAR(24) NOT NULL UNIQUE,       -- e.g. NCA-2026-0001
    full_name         VARCHAR(120) NOT NULL,
    father_name       VARCHAR(120) NOT NULL,
    phone             VARCHAR(30) NOT NULL,
    email             VARCHAR(160) DEFAULT '',
    course            VARCHAR(60) NOT NULL,              -- 'English Language Course' | 'Office Automation Course'
    level_or_track    VARCHAR(80) NOT NULL,              -- e.g. 'Level 1: Basic English (2 Months)' or 'Full Track (3 Months)'
    preferred_shift   VARCHAR(40) NOT NULL,              -- 'Morning' | 'Afternoon' | 'Evening'
    education         VARCHAR(80) DEFAULT '',
    address           VARCHAR(240) DEFAULT '',
    message           TEXT,
    status            VARCHAR(24) NOT NULL DEFAULT 'Pending', -- 'Pending' | 'Contacted' | 'Confirmed'
    created_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_enrollments_course ON enrollments(course);
CREATE INDEX IF NOT EXISTS idx_enrollments_status ON enrollments(status);
CREATE INDEX IF NOT EXISTS idx_enrollments_created ON enrollments(created_at);

-- Sample query: counts by course & status
-- SELECT course, status, COUNT(*) AS total
-- FROM enrollments
-- GROUP BY course, status
-- ORDER BY course, status;
