-- Role-based views: each role sees only what its job needs.

-- Director: the full picture, one row per appointment and prescription.
-- LEFT JOIN on prescriptions keeps visits that ended without one (they show NULLs).
CREATE VIEW director_view AS
SELECT a.appointment_id, a.appt_time, a.reason, a.status,
       p.patient_id, p.name AS patient_name, p.species, p.birth_date,
       o.owner_id, o.first_name || ' ' || o.last_name AS owner_name, o.city, o.zip, o.phone, o.email,
       s.staff_id, s.first_name || ' ' || s.last_name AS vet_name, s.role, s.department,
       r.record_id, r.diagnosis, r.treatment, r.record_date,
       rx.rx_id, rx.medication, rx.dosage, rx.duration_days
FROM appointments a
JOIN patients p        ON p.patient_id = a.patient_id
JOIN pet_owners o      ON o.owner_id = p.owner_id
JOIN staff s           ON s.staff_id = a.staff_id
JOIN medical_records r ON r.appointment_id = a.appointment_id
LEFT JOIN prescriptions rx ON rx.record_id = r.record_id
ORDER BY a.appt_time;

-- Front desk: scheduling and contact details only, with no diagnoses or prescriptions.
CREATE VIEW front_desk_view AS
SELECT a.appointment_id, a.appt_time, a.reason, a.status,
       p.patient_id, p.name AS patient_name, p.species, p.birth_date,
       o.owner_id, o.first_name || ' ' || o.last_name AS owner_name, o.address, o.city, o.zip, o.phone, o.email,
       s.staff_id, s.first_name || ' ' || s.last_name AS vet_name, s.role
FROM appointments a
JOIN patients p   ON p.patient_id = a.patient_id
JOIN pet_owners o ON o.owner_id = p.owner_id
JOIN staff s      ON s.staff_id = a.staff_id
ORDER BY a.appt_time;
