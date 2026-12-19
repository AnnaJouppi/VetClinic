"""Non-runtime structural checks; SQLite is only a cross-check of seed IDs/FKs."""
from pathlib import Path
import re
import sqlite3
import zipfile

ROOT = Path(__file__).resolve().parents[1]
SQL = (ROOT / 'database/vetclinic.sql').read_text(encoding='utf-8')
tables = dict(re.findall(r'CREATE TABLE `([^`]+)` \((.*?)\n\) ENGINE', SQL, re.S))
foreign_keys = {table: [] for table in tables}
for table, constraints in re.findall(r'ALTER TABLE `([^`]+)`\s+(ADD CONSTRAINT.*?);', SQL, re.S):
    for col, target, key in re.findall(r'FOREIGN KEY \(`([^`]+)`\) REFERENCES `([^`]+)` \(`([^`]+)`\)', constraints):
        foreign_keys[table].append((col, target, key))
assert len(tables) == 10
assert sum(map(len, foreign_keys.values())) == 16

conn = sqlite3.connect(':memory:')
conn.execute('PRAGMA foreign_keys=ON')
for table, cols in tables.items():
    pk = re.search(r'ALTER TABLE `' + re.escape(table) + r'`\s+ADD PRIMARY KEY \(`([^`]+)`\)', SQL)[1]
    # The original medical_history key is assigned manually.
    if table != 'medical_history':
        assert re.search(r'MODIFY `' + re.escape(pk) + r'` int\(11\) NOT NULL AUTO_INCREMENT', SQL)
    extra = [f'PRIMARY KEY (`{pk}`)']
    for col, target, key in foreign_keys[table]:
        extra.append(f'FOREIGN KEY (`{col}`) REFERENCES `{target}`(`{key}`) ON DELETE SET NULL ON UPDATE CASCADE')
    if table in ('vet', 'vet_tech'):
        extra.append('UNIQUE (license)')
    conn.execute(f'CREATE TABLE `{table}` ({cols}, ' + ', '.join(extra) + ')')
conn.execute('BEGIN')
conn.execute('PRAGMA defer_foreign_keys=ON')
for stmt in re.findall(r'INSERT INTO `[^`]+`.*?;', SQL, re.S):
    conn.execute(stmt)
conn.commit()
assert not conn.execute('PRAGMA foreign_key_check').fetchall()
counts = {table: conn.execute(f'SELECT COUNT(*) FROM `{table}`').fetchone()[0] for table in tables}
assert sum(counts.values()) == 102, counts
assert set(re.findall(r'@[\w.-]+\.[a-zA-Z]{2,}', SQL)) == {'@example.invalid'}

app = ROOT / 'application'
for path in app.glob('*.php'):
    source = path.read_text(encoding='utf-8')
    assert 'mysqli_query(' not in source, path
    if path.name.startswith(('get-', 'suggest')):
        assert 'require_login();' in source and 'search(' in source, path
        pairs = re.findall(r'\$(\w+) = "([^"]+?)";\s*\$\w+ = records\(\$\1, \[([^\]]+)\]\);', source, re.S)
        assert pairs, path
        for _, sql, params in pairs:
            assert '$' not in sql, path
            assert sql.count('?') == len(params.split(',')), path
        # Every database row value in emitted HTML must go through e().
        for line in source.splitlines():
            if 'echo ' in line and '$row[' in line:
                assert line.count('$row[') == line.count('e($row['), path
    if path.name in ('delete-owner.php', 'update-petowner.php', 'insert-petowner.php', 'logout.php'):
        assert 'write_request();' in source, path
assert not (app / 'connect.ini').exists()
assert not (ROOT / 'vetclinic-config.php').exists()
with zipfile.ZipFile(ROOT / 'database/vetclinic.mwb') as archive:
    assert archive.testzip() is None

print('PASS: 10 tables, 16 foreign keys, 102 sample rows and no orphan references in SQLite structural cross-check.')
print('PASS: reserved sample email domain, query placeholder counts, output escaping patterns and write guards.')
print('PASS: original Workbench archive readable; no local configuration included.')
print('PHP/MariaDB runtime behaviour is not verified by these checks.')
