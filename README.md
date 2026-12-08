# ResolveDesk — Complaint Management System (PHP + MySQL)

A role-based complaint workflow for XAMPP with four roles: Admin, Department Manager, Support Staff and User.

## Main workflow

1. **User** registers (pending approval), signs in after approval, submits and tracks complaints, edits/cancels a complaint while it is pending, and rates a resolved complaint.
2. **Admin** approves/rejects/blocks accounts, manages user roles/statuses, assigns an approved Department Manager to each complaint, monitors all complaints, and broadcasts notices.
3. **Department Manager** sees complaints assigned to that manager, assigns each complaint to an approved Support Staff member, can auto-assign unassigned staff work by current workload, updates priority, and closes/rejects complaints where appropriate.
4. **Support Staff** sees only assigned complaints, starts work, posts updates/replies, resolves complaints, and escalates issues to the assigned manager.

Notifications are generated for key workflow changes. Login supports password reset using the security answer and blocks sign-in after five failed attempts until an Admin changes the account status (which clears the counter).

## XAMPP setup (fresh install)

1. Extract the `CMS_Web` folder into `C:\xampp\htdocs\CMS_Web`.
2. Start Apache and MySQL from XAMPP Control Panel.
3. Open `http://localhost/phpmyadmin`.
4. Import `database/cms.sql` (it creates `cms_db` and the demo Admin account).
5. Open `http://localhost/CMS_Web/`.

Default local DB config is in `config.php`: host `127.0.0.1`, database `cms_db`, user `root`, blank password. Change it if your MySQL setup differs.

### Demo Admin login

- Email: `admin@gmail.com`
- Password: `ChangeMe123!`
- Security answer: `purple`

The application also creates this demo Admin account automatically if it is missing. Change the password and security answer before real use. Never publish demo credentials or real user records.

## Existing database upgrade

This package includes an automatic, data-preserving compatibility migration. On the first page load it checks the existing `cms_db` structure and adds missing workflow columns, including the missing `complaints.manager_id` column that caused the dashboard error, plus the notification tables. It does not drop tables or delete existing complaint/user records.

Before replacing the project, export a backup of `cms_db` from phpMyAdmin. Then replace the old `CMS_Web` folder with this package and open `http://localhost/CMS_Web/`. The migration runs automatically. You do **not** need to import `cms.sql` over an existing database. If the migration reports a permissions error, the MySQL account needs `ALTER` and `CREATE` privileges; you can also run the compatibility SQL in `database/upgrade_existing.sql` for the specific manager column, then reload.

## Important notes

- PHP 8.1+ with PDO MySQL is recommended.
- This is a student project implementation, not a security-audited production service. Before public hosting, use HTTPS, unique strong credentials, production DB credentials, backups, and a security review.
- The included manager assignment is per complaint (Admin → Department Manager → Support Staff). It does not model separate organizational departments; add a department table if your project rubric requires department-level ownership.
- `original_c_source/` retains the C project source for reference.

## Validation note

The PHP source is checked for syntax errors before packaging. A live database workflow test requires your local XAMPP MySQL service and your actual `cms_db`; this build cannot verify that service from the packaging environment.
