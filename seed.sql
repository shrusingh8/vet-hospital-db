-- Sample data from the original Spring 2026 project (all people and contact details are fictional).
-- Note: APT-106 refers to patient PAT-009, which does not exist. This was in the original data; see README.

INSERT INTO pet_owners VALUES
('OWN-7501', 'John', 'Smith', '0142334455', 'j.smith@provider.fr', '12 Rivoli St', 'Paris', '75001'),
('OWN-7502', 'Mary', 'Johnson', '0145667788', 'm.johnson@provider.fr', '45 Montaigne Ave', 'Paris', '75008'),
('OWN-6901', 'Luke', 'Brown', '0478223344', 'l.brown@provider.fr', '10 Bellecour Sq', 'Lyon', '69002'),
('OWN-3301', 'Chloe', 'Miller', '0556112233', 'c.miller@provider.fr', '8 Intendance St', 'Bordeaux', '33000'),
('OWN-1301', 'Monica', 'Williams', '0491334455', 'm.williams@provider.fr', '22 Port Quay', 'Marseille', '13002'),
('OWN-7503', 'Peter', 'Davis', '0153445566', 'p.davis@provider.fr', '30 Schools St', 'Paris', '75005'),
('OWN-0601', 'Camilla', 'Wilson', '0493889900', 'c.wilson@provider.fr', '5 Angels Promenade', 'Nice', '06000'),
('OWN-6701', 'Thomas', 'Anderson', '0388112233', 't.anderson@provider.fr', '14 Dome St', 'Strasbourg', '67000'),
('OWN-3101', 'Sarah', 'Taylor', '0561223344', 's.taylor@provider.fr', '3 Alsace-Lorraine St', 'Toulouse', '31000'),
('OWN-4401', 'Hugh', 'Moore', '0240112233', 'h.moore@provider.fr', '18 Crebillon St', 'Nantes', '44000');

INSERT INTO patients VALUES
('PAT-001', 'OWN-7501', 'Rex', 'Dog', '2018-05-12'),
('PAT-002', 'OWN-7501', 'Whiskers', 'Cat', '2020-11-20'),
('PAT-003', 'OWN-7502', 'Bella', 'Dog', '2015-03-10'),
('PAT-004', 'OWN-6901', 'Simba', 'Cat', '2021-08-05'),
('PAT-005', 'OWN-3301', 'Bunny', 'Rabbit', '2022-01-15'),
('PAT-006', 'OWN-1301', 'Oscar', 'Dog', '2019-07-30'),
('PAT-007', 'OWN-7503', 'Luna', 'Cat', '2017-12-25'),
('PAT-008', 'OWN-0601', 'Coco', 'Parrot', '2010-06-14'),
('PAT-010', 'OWN-3101', 'Nala', 'Cat', '2023-04-18'),
('PAT-011', 'OWN-4401', 'Buddy', 'Dog', '2021-02-10');

INSERT INTO staff VALUES
('STF-01', 'Alice', 'Dubois', 'Vet', 'Surgery'),
('STF-02', 'Mark', 'Lambert', 'Vet', 'Dermatology'),
('STF-03', 'Sophie', 'Martin', 'Vet', 'Dentistry'),
('STF-04', 'Juliette', 'Bonnet', 'Nurse', 'Intensive Care'),
('STF-05', 'Antoine', 'Faure', 'Nurse', 'Imaging'),
('STF-06', 'Elodie', 'Mercier', 'Receptionist', 'Front Desk'),
('STF-07', 'Nicolas', 'Girard', 'Vet', 'Cardiology'),
('STF-08', 'Ines', 'Leroy', 'Nurse', 'Anesthesia'),
('STF-09', 'Paul', 'Bertrand', 'Vet', 'Emergency'),
('STF-10', 'Clara', 'Fontaine', 'Receptionist', 'Administration');

INSERT INTO appointments VALUES
('APT-101', 'PAT-001', 'STF-01', '2026-04-20 09:00', 'VACCINE', 'Completed'),
('APT-102', 'PAT-003', 'STF-02', '2026-04-20 10:30', 'ALLERGY', 'Completed'),
('APT-103', 'PAT-005', 'STF-09', '2026-04-21 14:00', 'EMERGENCY', 'Completed'),
('APT-104', 'PAT-007', 'STF-03', '2026-04-21 16:00', 'DENTAL_CLEAN', 'Completed'),
('APT-105', 'PAT-002', 'STF-01', '2026-04-22 08:30', 'VACCINE', 'Completed'),
('APT-106', 'PAT-009', 'STF-07', '2026-04-22 11:00', 'HEART_CHECK', 'Completed'),
('APT-107', 'PAT-006', 'STF-01', '2026-04-23 13:00', 'STERILIZATION', 'Scheduled'),
('APT-108', 'PAT-004', 'STF-02', '2026-04-23 15:30', 'SKIN_ISSUE', 'Scheduled'),
('APT-109', 'PAT-010', 'STF-03', '2026-04-24 09:00', 'CHECKUP', 'Scheduled'),
('APT-110', 'PAT-008', 'STF-09', '2026-04-24 10:00', 'WING_TRIM', 'Scheduled');

INSERT INTO medical_records VALUES
('REC-101', 'APT-101', 'Healthy', 'Annual exam and shots', '2026-04-20'),
('REC-102', 'APT-102', 'Dermatitis', 'Skin cleaning and meds', '2026-04-20'),
('REC-103', 'APT-103', 'Leg Fracture', 'Splint applied', '2026-04-21'),
('REC-104', 'APT-104', 'Severe Tartar', 'Ultrasonic scaling', '2026-04-21'),
('REC-105', 'APT-105', 'Healthy', 'Booster vaccine', '2026-04-22'),
('REC-106', 'APT-106', 'Heart Murmur', 'Echocardiogram performed', '2026-04-22'),
('REC-107', 'APT-107', 'Pre-op', 'Blood work cleared', '2026-04-23'),
('REC-108', 'APT-108', 'Pyoderma', 'Topical treatment', '2026-04-23'),
('REC-109', 'APT-109', 'Post-op Followup', 'Stitches removed', '2026-04-24'),
('REC-110', 'APT-110', 'Damaged Feathers', 'Vitamin supplements', '2026-04-24');

INSERT INTO prescriptions VALUES
('RX-001', 'REC-101', 'Nobivac Vaccine', '1 injection', 0),
('RX-002', 'REC-102', 'Apoquel', '5mg once daily', 30),
('RX-003', 'REC-103', 'Meloxicam', '0.5ml daily', 5),
('RX-004', 'REC-104', 'Clindamycin', '25mg twice daily', 7),
('RX-005', 'REC-105', 'Feline Booster', '1 injection', 0),
('RX-006', 'REC-106', 'Benazepril', '2.5mg once daily', 90),
('RX-007', 'REC-108', 'Hydrocortisone Spray', '2 sprays daily', 10),
('RX-008', 'REC-103', 'Enrofloxacin', '10mg once daily', 10),
('RX-009', 'REC-104', 'Antiseptic Rinse', 'Local application', 14),
('RX-010', 'REC-106', 'Pimobendan', '1.25mg twice daily', 90);
