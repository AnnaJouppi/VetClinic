# VetClinic — Relational Database Design

**Anna Jouppi | Original course project, July 2023 | Security maintenance, December 2026**

VetClinic is a veterinary clinic intranet prototype that I designed and implemented during my database studies. The project combines a relational database, SQL queries and a browser-based interface for managing fictional veterinary records. It was inspired by my interest in animals and their welfare.

The main purpose was to plan the data model, maintain referential integrity and make information easy for clinic staff to find and use.

## Project highlights

- Ten related tables with primary keys, foreign keys, auto-incrementing IDs and appropriate nullable fields.
- Unique licence numbers within each staff table.
- SQL queries using JOINs, UNION, aggregate functions and filtering.
- Searches and autocomplete for staff, pets, owners, medical history and appointment history.
- Adding a new pet and owner, updating owner details and deleting an owner while retaining the related pet records.
- Requirements specification and a written report documenting my original design decisions and development process.

## Application screenshots

### Application overview

![Application overview](docs/screenshots/vetclinic-overview.png)

### Pet and owner search

![Pet and owner search](docs/screenshots/pet-and-owner.png)

### Medical history search

![Medical history search](docs/screenshots/pet-medical-history.png)

## Database design

![Database relationships, generated from the SQL schema](docs/database-relationships.png)

The diagram is a simplified relationship overview generated from the SQL schema. For the original editable EER model, open [vetclinic.mwb](database/vetclinic.mwb) in MySQL Workbench.

| Table | Purpose |
| --- | --- |
| `owner` | Owner details and contact information |
| `pet` | Pet information and references to its owner, veterinarian and histories |
| `vet` | Veterinarians |
| `vet_tech` | Veterinary technicians |
| `appointment_history` | Appointment details and attending veterinarian |
| `medical_history` | Medical history and allergies |
| `diagnosis` | Diagnoses associated with a medical history |
| `laboratory_tests` | Laboratory tests |
| `surgeries` | Surgical procedures |
| `vaccinations` | Vaccinations |

The original medical_history primary key is manually assigned; the other nine primary keys auto-increment. The schema uses InnoDB, foreign-key constraints, `ON DELETE SET NULL` and `ON UPDATE CASCADE`. The original SQL export is based on MariaDB/MySQL. The public demo keeps the original schema and sample relationships; contact details have been replaced with non-contactable example values.

## Original documentation

- [Project report (2023)](docs/project-report-2023.pdf) — design, development process, challenges and self-assessment. The student identifier has been removed for public sharing.
- [Requirements specification (2023)](docs/requirements-2023.pdf) — system requirements, intended users, functionality and constraints.

These documents describe the original coursework, not a fully implemented production system. Some goals in the requirements (such as staff administration and separate staff roles) remain outside the scope of this prototype.

## Technologies

MySQL / MariaDB · MySQL Workbench · SQL · PHP (mysqli) · HTML · CSS · JavaScript

## Repository structure

```text
application/     Local web application
database/        SQL export and original MySQL Workbench model
docs/            Report, requirements and database overview
tests/           Verification notes and smoke-test checklist
vetclinic-config.example.php
```

## Run locally with XAMPP (Windows)

This is a learning project using fictional records, **not an application for real patient or client data**. Do not expose it to the internet or run it behind a reverse proxy. The PHP application accepts only direct loopback requests and a local login.

1. Install XAMPP with PHP 8.2 or newer and start Apache and MySQL. Keep access local.
2. Open `http://localhost/phpmyadmin/`. Create a **new** database named `vetclinic_demo` (for example with `utf8mb4_general_ci` as its default collation). Select it, import [database/vetclinic.sql](database/vetclinic.sql), and confirm that all ten tables, primary keys, nine auto-incrementing keys and foreign keys were imported. Do not import over an existing clinic database.
3. In phpMyAdmin's SQL tab, while signed in as your local database administrator, create a restricted user. Replace the placeholder password below with a unique, strong value before running the statements. Do not commit the edited SQL or password.

   ```sql
   CREATE USER 'vetclinic_app'@'localhost' IDENTIFIED BY 'REPLACE_WITH_STRONG_PASSWORD';
   GRANT SELECT ON vetclinic_demo.* TO 'vetclinic_app'@'localhost';
   GRANT INSERT, UPDATE, DELETE ON vetclinic_demo.owner TO 'vetclinic_app'@'localhost';
   GRANT INSERT ON vetclinic_demo.pet TO 'vetclinic_app'@'localhost';
   ```

4. Copy the contents of `application/` (including the hidden `.htaccess` file) into a new directory, e.g. `C:\xampp\htdocs\vetclinic-demo\`. The database files and documentation do not belong in the web root.
5. Copy `vetclinic-config.example.php` to **`C:\xampp\vetclinic-config.php`**, outside `htdocs`. Enter the restricted database user's password. For a different installation path, set the environment variable `VETCLINIC_CONFIG` to the absolute path of a configuration file outside the web root.
6. Generate a hash for a separate, strong local demo login password. In PowerShell, run the command below, type your chosen demo password and press Enter. Paste only the resulting hash into the local configuration's `login_hash` value (inside the existing single quotes).

   ```powershell
   & "C:\xampp\php\php.exe" -r 'echo password_hash(trim(fgets(STDIN)), PASSWORD_DEFAULT), PHP_EOL;'
   ```

7. Visit `http://localhost/vetclinic-demo/index.php` and sign in with that demo password. Try a staff search for Nina or David and a pet search for Max. The page uses native browser JavaScript; no CDN or internet access is required.

For another local server, use PHP 8.2+ with mysqli/mysqlnd, sessions and preferably mbstring, and MySQL/MariaDB. Use a deliberately private document root containing only the application and set the configuration path as needed. Do not use the example config directly.

## Maintenance and security

The database design, course report, requirements and original application concept are my 2023 work. I revisited the project in 2026 while studying data analytics and AI. This portfolio package includes AI-assisted security and reliability fixes to the PHP and JavaScript implementation, separate from the original coursework:

- Parameterised database queries and context-appropriate HTML escaping.
- A restricted database account, credentials outside the web root and ignored local config.
- Local password-based session login, direct loopback-only requests, POST-only write operations and CSRF tokens.
- Server-side input checks, ID-based changes, single execution of update/delete operations and a transaction for paired owner/pet insertion.
- Removed the external jQuery dependency and unverified profile image; retained the original form order, functionality and green visual theme.
- Demo contact values sanitised and the original report's student identifier removed.

The original requirements remain historical. This is not a production-ready veterinary system: staff role administration, auditing, TLS for remote use, password recovery, a complete record-history redesign and production testing are outside the scope. Multiple simultaneous history records can still produce repeated combinations in the medical-history query. A more mature data model would support multiple appointments per pet directly.

See [verification notes](tests/verification.md) for what has and has not been tested.

## Attribution

Original 2023 coursework: Anna Jouppi. The documentation identifies the original course and institution; that does not imply institutional endorsement of this portfolio project.
