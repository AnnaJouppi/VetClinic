# Verification notes

## Completed for this package

- Reviewed all PHP search, suggestion and write endpoints for SQL interpolation, unsafe row-value output and unauthenticated access; replaced the unsafe patterns.
- Ran `python tests/check_structure.py`: reconstructed the ten-table structure in SQLite for an independent seed-data check. All 102 seed records and 16 foreign-key relationships passed. This is not a MySQL/MariaDB import test.
- Checked search placeholder counts against parameter lists, output escaping patterns and write guards.
- Ran `node --check application/app.js` successfully.
- Verified that the original Workbench archive is readable; the requirements PDF is byte-identical to the source. The public report's student identifier was redacted and the remaining pages were verified unchanged.
- Inspected the public seed data and excluded live configuration and the original profile image of unverified provenance.

## Still to verify in XAMPP

The maintenance environment did not contain PHP or a MySQL/MariaDB server. PHP linting and full runtime integration have **not** been performed. Before treating this demo as working, run these checks on the new local demo database.

1. Run PHP lint on every PHP file with the XAMPP interpreter. In PowerShell from the repository directory:

   ```powershell
   Get-ChildItem .\application -Filter *.php | ForEach-Object { & "C:\xampp\php\php.exe" -l $_.FullName }
   ```

2. Complete README setup with a **new** database. Confirm all 10 tables and 16 foreign keys. Confirm the application database account has only the documented privileges.
3. Open the dashboard without signing in; it should redirect to the login page. An unauthenticated search endpoint should return HTTP 401. Wrong password should fail, correct password should sign in; logout should end the session.
4. Search staff by Nina, David, and a full name. Search pets/owners by Max, owners' full names, and a literal apostrophe. Confirm both name and history autocomplete work.
5. Search medical and appointment history for a seeded pet. Missing optional procedures should not suppress the other medical details.
6. Add a fictional new owner and pet with a note containing the literal text `<b>test</b>`. Verify it displays as text and is not interpreted as markup. Verify the new pet refers to the new owner's real primary key and chosen vet.
7. Enter an invalid birth date, email, phone or veterinarian ID; invalid submissions should not persist. Confirm one click creates one owner and one pet.
8. Add two fictional owners with the same name, then edit and delete only one using its ID. Confirm the other remains unchanged, and deleting an owner retains the pet with a null owner reference.
9. With the browser developer tools on your own local demo, verify GET requests to write endpoints are rejected (405 when signed in), a POST without a valid CSRF token is rejected (403), and no private configuration is served under the document root.
10. Confirm the Apache/PHP application cannot be accessed over a LAN address. Keep the demo local. Never test with actual client or veterinary patient records.

This is a scoped portfolio maintenance pass, **not an independent penetration test or a production security certification**.
