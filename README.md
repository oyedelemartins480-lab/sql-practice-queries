# sql-practice-queries

Schema, seed data and solved queries.

## Run

```bash
python run.py
```

## Example output

```text
1. Average score per course [('CSC201', 68.5), ('GST101', 67.0), ('CSC205', 56.0)]
2. Students with no results yet [('Dayo',)]
3. Top student in each course [('CSC201', 'Ada', 82), ('CSC205', 'Ada', 74), ('GST101', 'Chidi', 67)]
4. Unit-weighted average per student [('Ada', 78.8), ('Chidi', 67.0), ('Bola', 48.2)]
5. Who failed anything (below 40)? [('Bola', 'CSC205', 38)]
```

## Concepts practised

- Joins
- Grouping
- Subqueries
- Window functions

## Tests

```bash
pytest
```
