"""Build vet_hospital.db from the SQL files, then report any rows that break a foreign key.

python build_db.py
"""
import sqlite3
from pathlib import Path

HERE = Path(__file__).parent
FILES = ['schema.sql', 'triggers.sql', 'seed.sql', 'views.sql']


def build(path=':memory:'):
    con = sqlite3.connect(path)
    for f in FILES:
        con.executescript((HERE / f).read_text(encoding='utf-8'))
    return con


def orphans(con):
    """Rows whose foreign key points at nothing. SQLite does not block these unless foreign_keys is ON."""
    return con.execute('PRAGMA foreign_key_check').fetchall()


if __name__ == '__main__':
    db = HERE / 'vet_hospital.db'
    db.unlink(missing_ok=True)
    con = build(str(db))
    for t in ['pet_owners', 'patients', 'staff', 'appointments', 'medical_records', 'prescriptions']:
        print(f'{t:16} {con.execute(f"SELECT COUNT(*) FROM {t}").fetchone()[0]} rows')
    for v in ['director_view', 'front_desk_view']:
        print(f'{v:16} {con.execute(f"SELECT COUNT(*) FROM {v}").fetchone()[0]} rows')
    for table, rowid, parent, _ in orphans(con):
        row = con.execute(f'SELECT * FROM {table} WHERE rowid = ?', (rowid,)).fetchone()
        print(f'orphan: {table} row {row[0]} points to a missing {parent} row')
    con.commit()
