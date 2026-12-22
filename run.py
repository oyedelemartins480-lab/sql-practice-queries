"""Load the schema into SQLite and print each query with its rows."""
import sqlite3
from pathlib import Path

here = Path(__file__).parent


def solve():
    db = sqlite3.connect(":memory:")
    db.executescript((here / "schema.sql").read_text())
    out = []
    for block in (here / "queries.sql").read_text().split("-- ")[1:]:
        title, sql = block.split("\n", 1)
        out.append((title, db.execute(sql).fetchall()))
    return out


if __name__ == "__main__":
    for title, rows in solve():
        print(title, rows)
