# Veterinary hospital database

A relational database for a small veterinary hospital: owners, patients, staff, appointments, medical records,
and prescriptions, with role-based views and triggers that keep bad data out.

Built in SQLite for NYU's Data Management and Analysis course (Spring 2026) by a team of three (Leslie, Shru, Angel).
The original notebook was not kept, so this repo rebuilds the schema, data, views, and triggers from our final
presentation and adds tests.

## Schema

```mermaid
erDiagram
    pet_owners ||--o{ patients : owns
    patients ||--o{ appointments : books
    staff ||--o{ appointments : sees
    appointments ||--|| medical_records : produces
    medical_records ||--o{ prescriptions : includes
```

Six normalized tables, 10 sample rows each (all names and contact details are fictional).

## Role-based views

| View | Who uses it | What it shows |
|---|---|---|
| `director_view` | Hospital director | Every visit joined across all six tables, one row per prescription (11 rows). Visits with no prescription are kept with a `LEFT JOIN`. |
| `front_desk_view` | Receptionists | Scheduling and owner contact details only. No diagnoses, treatments, or medications (9 rows). |

## Triggers

| Trigger | Blocks |
|---|---|
| `validate_owner_email_before_insert` | Owner emails that don't look like `name@domain.tld` |
| `prevent_delete_staff_with_app` | Deleting a staff member who still has appointments, which would orphan them |
| `prevent_negative_prescription_duration` | Prescriptions with a negative duration in days |

## A bug I found while rebuilding it

Appointment `APT-106` points to patient `PAT-009`, which was never created. Both views use inner joins, so that
visit (a heart check with an echocardiogram and two prescriptions) silently disappears from them.
It got in because SQLite only enforces foreign keys when `PRAGMA foreign_keys = ON`, which we never set.
`build_db.py` now runs `PRAGMA foreign_key_check` and reports it, and a test pins it down. The fix in a real
system would be to turn foreign keys on and reject the insert.

## Run

```bash
python build_db.py        # builds vet_hospital.db, prints row counts and any orphaned rows
python -m pytest -q       # 7 tests: each trigger, both views, and the orphan check
```
