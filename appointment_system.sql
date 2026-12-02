DROP DATABASE IF EXISTS appointment_system;
CREATE DATABASE appointment_system;
USE appointment_system;

CREATE TABLE patient (
    patient_id    VARCHAR(4)   NOT NULL,
    patient_name  VARCHAR(100) NOT NULL,
    patient_phone VARCHAR(11)  NOT NULL,
    PRIMARY KEY (patient_id)
);

CREATE TABLE doctor (
    doctor_id   VARCHAR(3)   NOT NULL,
    doctor_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (doctor_id)
);

CREATE TABLE service (
    service_id   VARCHAR(3)   NOT NULL,
    service_name VARCHAR(100) NOT NULL,
    service_fee  DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (service_id)
);

CREATE TABLE appointment (
    appointment_id   VARCHAR(4) NOT NULL,
    booking_date     DATE       NOT NULL,
    patient_id       VARCHAR(4) NOT NULL,
    doctor_id        VARCHAR(3) NOT NULL,
    appointment_date DATE       NOT NULL,
    payment_status   VARCHAR(10) NOT NULL,
    PRIMARY KEY (appointment_id),
    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (patient_id) REFERENCES patient (patient_id),
    CONSTRAINT fk_appointment_doctor
        FOREIGN KEY (doctor_id) REFERENCES doctor (doctor_id),
    CONSTRAINT chk_payment_status
        CHECK (payment_status IN ('PAID', 'PENDING'))
);

-- ------------------------------------------------------------
-- 5. APPOINTMENT_SERVICE  (composite PK; FK: appointment_id, service_id)
-- ------------------------------------------------------------
CREATE TABLE appointment_service (
    appointment_id VARCHAR(4) NOT NULL,
    service_id     VARCHAR(3) NOT NULL,
    PRIMARY KEY (appointment_id, service_id),
    CONSTRAINT fk_apptsvc_appointment
        FOREIGN KEY (appointment_id) REFERENCES appointment (appointment_id),
    CONSTRAINT fk_apptsvc_service
        FOREIGN KEY (service_id) REFERENCES service (service_id)
);

-- ============================================================
-- INSERT RECORDS (from the original unnormalized data)
-- Parent tables first, then child tables.
-- ============================================================

INSERT INTO patient (patient_id, patient_name, patient_phone) VALUES
    ('P001', 'Mara Dizon',       '09171230001'),
    ('P002', 'Joel Ramos',       '09181230002'),
    ('P003', 'Nina Flores',      '09201230003'),
    ('P004', 'Marco Villanueva', '09301230004'),
    ('P005', 'Leah Cruz',        '09451230005');

INSERT INTO doctor (doctor_id, doctor_name) VALUES
    ('D01', 'Dr. Reyes'),
    ('D02', 'Dr. Lim'),
    ('D03', 'Dr. Santos');

INSERT INTO service (service_id, service_name, service_fee) VALUES
    ('S01', 'Consultation', 500.00),
    ('S02', 'X-ray',        800.00),
    ('S03', 'Blood Test',   350.00),
    ('S04', 'Urinalysis',   250.00);

INSERT INTO appointment
    (appointment_id, booking_date, patient_id, doctor_id, appointment_date, payment_status) VALUES
    ('A001', '2026-10-01', 'P001', 'D01', '2026-10-10', 'PAID'),
    ('A002', '2026-10-02', 'P002', 'D02', '2026-10-11', 'PENDING'),
    ('A003', '2026-10-03', 'P001', 'D01', '2026-10-15', 'PAID'),
    ('A004', '2026-10-04', 'P003', 'D02', '2026-10-16', 'PENDING'),
    ('A005', '2026-10-05', 'P004', 'D03', '2026-10-18', 'PAID'),
    ('A006', '2026-10-06', 'P002', 'D02', '2026-10-20', 'PAID'),
    ('A007', '2026-10-07', 'P005', 'D03', '2026-10-22', 'PENDING');

INSERT INTO appointment_service (appointment_id, service_id) VALUES
    ('A001', 'S01'),
    ('A001', 'S03'),
    ('A002', 'S01'),
    ('A003', 'S02'),
    ('A003', 'S03'),
    ('A004', 'S01'),
    ('A004', 'S04'),
    ('A005', 'S02'),
    ('A006', 'S03'),
    ('A006', 'S04'),
    ('A007', 'S01'),
    ('A007', 'S02');

SELECT a.appointment_id, a.booking_date, p.patient_id, p.patient_name, p.patient_phone,
       d.doctor_id, d.doctor_name, s.service_id, s.service_name, s.service_fee,
       a.appointment_date, a.payment_status
FROM appointment a
JOIN patient p              ON p.patient_id = a.patient_id
JOIN doctor d               ON d.doctor_id = a.doctor_id
JOIN appointment_service x  ON x.appointment_id = a.appointment_id
JOIN service s              ON s.service_id = x.service_id
ORDER BY a.appointment_id, s.service_id;

DROP DATABASE IF EXISTS clinic_appointment_system;
CREATE DATABASE clinic_appointment_system;
USE clinic_appointment_system;

CREATE TABLE patient (
    patient_id    VARCHAR(4)   NOT NULL,
    patient_name  VARCHAR(100) NOT NULL,
    patient_phone VARCHAR(11)  NOT NULL,
    PRIMARY KEY (patient_id)
);

CREATE TABLE doctor (
    doctor_id   VARCHAR(3)   NOT NULL,
    doctor_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (doctor_id)
);

CREATE TABLE service (
    service_id   VARCHAR(3)   NOT NULL,
    service_name VARCHAR(100) NOT NULL,
    service_fee  DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (service_id)
);

CREATE TABLE appointment (
    appointment_id   VARCHAR(4) NOT NULL,
    booking_date     DATE       NOT NULL,
    patient_id       VARCHAR(4) NOT NULL,
    doctor_id        VARCHAR(3) NOT NULL,
    appointment_date DATE       NOT NULL,
    payment_status   VARCHAR(10) NOT NULL,
    PRIMARY KEY (appointment_id),
    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (patient_id) REFERENCES patient (patient_id),
    CONSTRAINT fk_appointment_doctor
        FOREIGN KEY (doctor_id) REFERENCES doctor (doctor_id),
    CONSTRAINT chk_payment_status
        CHECK (payment_status IN ('PAID', 'PENDING'))
);

CREATE TABLE appointment_service (
    appointment_id VARCHAR(4) NOT NULL,
    service_id     VARCHAR(3) NOT NULL,
    PRIMARY KEY (appointment_id, service_id),
    CONSTRAINT fk_apptsvc_appointment
        FOREIGN KEY (appointment_id) REFERENCES appointment (appointment_id),
    CONSTRAINT fk_apptsvc_service
        FOREIGN KEY (service_id) REFERENCES service (service_id)
);

-- ============================================================
-- INSERT RECORDS (from the original unnormalized data)
-- Parent tables first, then child tables.
-- ============================================================

INSERT INTO patient (patient_id, patient_name, patient_phone) VALUES
    ('P001', 'Mara Dizon',       '09171230001'),
    ('P002', 'Joel Ramos',       '09181230002'),
    ('P003', 'Nina Flores',      '09201230003'),
    ('P004', 'Marco Villanueva', '09301230004'),
    ('P005', 'Leah Cruz',        '09451230005');

INSERT INTO doctor (doctor_id, doctor_name) VALUES
    ('D01', 'Dr. Reyes'),
    ('D02', 'Dr. Lim'),
    ('D03', 'Dr. Santos');

INSERT INTO service (service_id, service_name, service_fee) VALUES
    ('S01', 'Consultation', 500.00),
    ('S02', 'X-ray',        800.00),
    ('S03', 'Blood Test',   350.00),
    ('S04', 'Urinalysis',   250.00);

INSERT INTO appointment
    (appointment_id, booking_date, patient_id, doctor_id, appointment_date, payment_status) VALUES
    ('A001', '2026-10-01', 'P001', 'D01', '2026-10-10', 'PAID'),
    ('A002', '2026-10-02', 'P002', 'D02', '2026-10-11', 'PENDING'),
    ('A003', '2026-10-03', 'P001', 'D01', '2026-10-15', 'PAID'),
    ('A004', '2026-10-04', 'P003', 'D02', '2026-10-16', 'PENDING'),
    ('A005', '2026-10-05', 'P004', 'D03', '2026-10-18', 'PAID'),
    ('A006', '2026-10-06', 'P002', 'D02', '2026-10-20', 'PAID'),
    ('A007', '2026-10-07', 'P005', 'D03', '2026-10-22', 'PENDING');

INSERT INTO appointment_service (appointment_id, service_id) VALUES
    ('A001', 'S01'),
    ('A001', 'S03'),
    ('A002', 'S01'),
    ('A003', 'S02'),
    ('A003', 'S03'),
    ('A004', 'S01'),
    ('A004', 'S04'),
    ('A005', 'S02'),
    ('A006', 'S03'),
    ('A006', 'S04'),
    ('A007', 'S01'),
    ('A007', 'S02');

SELECT a.appointment_id, a.booking_date, p.patient_id, p.patient_name, p.patient_phone,
       d.doctor_id, d.doctor_name, s.service_id, s.service_name, s.service_fee,
       a.appointment_date, a.payment_status
FROM appointment a
JOIN patient p              ON p.patient_id = a.patient_id
JOIN doctor d               ON d.doctor_id = a.doctor_id
JOIN appointment_service x  ON x.appointment_id = a.appointment_id
JOIN service s              ON s.service_id = x.service_id
ORDER BY a.appointment_id, s.service_id;
