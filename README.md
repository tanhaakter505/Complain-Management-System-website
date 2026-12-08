# ResolveDesk — Complaint Management System

A PHP + MySQL complaint management system with four roles: Admin, Department Manager, Support Staff, and User.

## Important: GitHub Pages limitation

This project is a **PHP + MySQL application**. GitHub can store and version-control the source code, but **GitHub Pages cannot execute PHP or connect to a MySQL database**.

- Use this GitHub repository to store and share the source code.
- Use a PHP-capable web host (or XAMPP locally) to run the application.
- Do not enable GitHub Pages expecting `index.php` to run. GitHub Pages will ignore PHP; it may show the repository README instead.

## Project files

- `index.php` — application pages and workflows
- `config.php` — PHP session, database connection, and helper functions
- `assets/style.css` — styling
- `assets/app.js` — client-side JavaScript
- `assets/cms-logo.png`, `assets/cms-logo.webp` — project logo assets
- `database/cms.sql` — database schema and demo data
- `database/upgrade_existing.sql` — compatibility SQL for an existing database

## Run locally with XAMPP

1. Install and open XAMPP.
2. Copy this project folder into `C:\xampp\htdocs\ResolveDesk`.
3. Start **Apache** and **MySQL**.
4. Open `http://localhost/phpmyadmin`.
5. Import `database/cms.sql`.
6. Check the database settings in `config.php` (default local settings: host `127.0.0.1`, database `cms_db`, user `root`, blank password).
7. Open `http://localhost/ResolveDesk/`.

## Publish the source code to GitHub

1. Create a new GitHub repository.
2. Upload the contents of this ZIP to the repository root (so `index.php`, `config.php`, `assets/`, and `database/` appear at the top level).
3. Commit the files.
4. Share the repository URL to let others view/download the source.

**This publishes the code, not a running PHP website.** To make the complete application publicly usable, deploy the same files to a PHP + MySQL hosting provider and configure its database credentials there.

## Demo account

The supplied SQL/application may include a demo administrator account. For a public deployment, change demo credentials and use unique, strong passwords. Do not publish real user records or production database credentials.

## Security note

This is a student project and has not been security-audited for production use. Before public deployment, configure HTTPS, secure database credentials, backups, and review authentication, authorization, and input handling.
