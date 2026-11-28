import sqlite3

import pytest

from build_db import build, orphans


@pytest.fixture
def con():
    return build()


def test_tables_load(con):
    for t in ['pet_owners', 'patients', 'staff', 'appointments', 'medical_records', 'prescriptions']:
        assert con.execute(f'SELECT COUNT(*) FROM {t}').fetchone()[0] == 10


def test_bad_email_is_rejected(con):
    with pytest.raises(sqlite3.IntegrityError, match='Invalid owner email'):
        con.execute("INSERT INTO pet_owners VALUES ('OWN-9999','A','B','0','not-an-email','x','Paris','75001')")


def test_staff_with_appointments_cannot_be_deleted(con):
    with pytest.raises(sqlite3.IntegrityError, match='attached appointment'):
        con.execute("DELETE FROM staff WHERE staff_id = 'STF-01'")
    con.execute("DELETE FROM staff WHERE staff_id = 'STF-04'")  # a nurse with no appointments can go


def test_negative_prescription_duration_is_rejected(con):
    with pytest.raises(sqlite3.IntegrityError, match='cannot be negative'):
        con.execute("INSERT INTO prescriptions VALUES ('RX-999','REC-101','Test','1mg',-3)")


def test_front_desk_view_hides_medical_data(con):
    cols = [d[0] for d in con.execute('SELECT * FROM front_desk_view').description]
    assert not {'diagnosis', 'treatment', 'medication', 'dosage'} & set(cols)


def test_director_view_keeps_visits_without_prescriptions(con):
    rows = con.execute("SELECT medication FROM director_view WHERE appointment_id = 'APT-107'").fetchall()
    assert rows == [(None,)]


def test_original_data_has_one_orphan_appointment(con):
    # APT-106 points to PAT-009, which was never created, so both views silently drop it
    assert [(t, p) for t, _, p, _ in orphans(con)] == [('appointments', 'patients')]
    assert con.execute("SELECT COUNT(*) FROM front_desk_view WHERE appointment_id = 'APT-106'").fetchone()[0] == 0
