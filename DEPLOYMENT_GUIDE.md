# GitHub and live hosting guide for ResolveDesk

## What GitHub can do
GitHub repositories can store the complete PHP project (`index.php`, `config.php`, SQL files, CSS, and JavaScript). This is the right place for source-code submission and collaboration.

## What GitHub Pages cannot do
GitHub Pages only serves static files. It does not run PHP, process PHP forms, maintain PHP sessions, or provide MySQL. Therefore the existing registration, login, role dashboards, complaint workflows, and database persistence cannot run on GitHub Pages without changing the architecture and moving the backend to another service.

## Recommended setup (preserves the existing PHP + MySQL application)
1. Push this project to a GitHub repository.
2. Create a PHP + MySQL hosting account separately.
3. Upload the project files to that host's web root.
4. Create a MySQL database and import `database/cms.sql`.
5. Update `config.php` on the hosting server with the host's database host/name/user/password.
6. Open the hosting provider's public site URL and test registration, approval, login, complaint submission, and role workflows.

## Important
Do not add a fake `index.html` just to make GitHub Pages show a page. That would only create a static page and would not make the PHP/MySQL application work.
