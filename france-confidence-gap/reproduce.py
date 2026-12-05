import csv
import sqlite3
from pathlib import Path

root = Path(__file__).resolve().parent
with sqlite3.connect(':memory:') as db:
    db.execute('''CREATE TABLE evidence (
        id TEXT PRIMARY KEY, date TEXT, market TEXT, stage TEXT, input_mode TEXT,
        battery TEXT, item_eur REAL, fee_eur REAL, shipping_eur REAL,
        total_eur REAL, artifact TEXT, observation TEXT)''')
    with (root / 'evidence.csv').open(encoding='utf-8-sig', newline='') as source:
        rows = csv.reader(source)
        next(rows)
        db.executemany('INSERT INTO evidence VALUES (?,?,?,?,?,?,?,?,?,?,?,?)',
                       ([cell if cell else None for cell in row] for row in rows))
    db.executescript((root / 'analysis.sql').read_text(encoding='utf-8'))
    for name in ('basket_audit', 'scenario_model'):
        cursor = db.execute(f'SELECT * FROM {name}')
        print(' | '.join(column[0] for column in cursor.description))
        for row in cursor:
            print(' | '.join(map(str, row)))
    assert db.execute('SELECT COUNT(*) FROM basket_audit WHERE reconciliation_eur = 0').fetchone() == (2,)
    assert db.execute('SELECT monthly_net_eur FROM scenario_model').fetchall() == [(-3500,), (1000,), (5500,)]
