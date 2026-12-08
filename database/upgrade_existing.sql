-- ResolveDesk compatibility fallback for an existing cms_db.
-- Back up cms_db in phpMyAdmin first.
-- The PHP application now adds this column automatically on first page load.
-- Run this statement manually ONLY if the application cannot ALTER the table.
USE cms_db;
ALTER TABLE complaints ADD COLUMN manager_id INT NULL AFTER user_id;
