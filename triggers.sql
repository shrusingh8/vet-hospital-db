-- Three BEFORE triggers that stop bad data at the door.

-- 1. Owner emails must look like name@domain.tld.
CREATE TRIGGER validate_owner_email_before_insert
BEFORE INSERT ON pet_owners
BEGIN
    SELECT CASE WHEN NEW.email NOT LIKE '%_@_%._%'
        THEN RAISE(ABORT, 'Invalid owner email address!') END;
END;

-- 2. A staff member with appointments cannot be deleted, so no appointment is left without its vet.
CREATE TRIGGER prevent_delete_staff_with_app
BEFORE DELETE ON staff
BEGIN
    SELECT CASE WHEN (SELECT COUNT(*) FROM appointments WHERE staff_id = OLD.staff_id) > 0
        THEN RAISE(ABORT, 'Cannot delete staff member with an attached appointment!') END;
END;

-- 3. A prescription cannot run for a negative number of days.
CREATE TRIGGER prevent_negative_prescription_duration
BEFORE INSERT ON prescriptions
BEGIN
    SELECT CASE WHEN NEW.duration_days < 0
        THEN RAISE(ABORT, 'Prescription duration days cannot be negative!') END;
END;
