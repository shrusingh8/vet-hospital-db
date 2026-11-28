-- Six tables for a small veterinary hospital.
-- Foreign keys are declared, but SQLite only enforces them with PRAGMA foreign_keys = ON (see build_db.py).

CREATE TABLE pet_owners (
    owner_id   TEXT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name  TEXT NOT NULL,
    phone      TEXT,
    email      TEXT,
    address    TEXT,
    city       TEXT,
    zip        TEXT
);

CREATE TABLE patients (
    patient_id TEXT PRIMARY KEY,
    owner_id   TEXT NOT NULL REFERENCES pet_owners(owner_id),
    name       TEXT NOT NULL,
    species    TEXT NOT NULL,
    birth_date TEXT
);

CREATE TABLE staff (
    staff_id   TEXT PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name  TEXT NOT NULL,
    role       TEXT NOT NULL,          -- Vet, Nurse, Receptionist
    department TEXT
);

CREATE TABLE appointments (
    appointment_id TEXT PRIMARY KEY,
    patient_id     TEXT NOT NULL REFERENCES patients(patient_id),
    staff_id       TEXT NOT NULL REFERENCES staff(staff_id),
    appt_time      TEXT NOT NULL,      -- 'YYYY-MM-DD HH:MM'
    reason         TEXT,
    status         TEXT CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);

CREATE TABLE medical_records (
    record_id      TEXT PRIMARY KEY,
    appointment_id TEXT NOT NULL REFERENCES appointments(appointment_id),
    diagnosis      TEXT,
    treatment      TEXT,
    record_date    TEXT
);

CREATE TABLE prescriptions (
    rx_id         TEXT PRIMARY KEY,
    record_id     TEXT NOT NULL REFERENCES medical_records(record_id),
    medication    TEXT NOT NULL,
    dosage        TEXT,
    duration_days INTEGER
);
