CREATE DATABASE IF NOT EXISTS RikkeiClinicDB;
USE RikkeiClinicDB;

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATETIME,
    status VARCHAR(20)
);

INSERT INTO Appointments VALUES
(101, 1, 11, '2026-06-10 08:00:00', 'Pending'),
(102, 2, 11, '2026-06-10 09:00:00', 'Cancelled'),
(103, 3, 12, '2026-06-10 10:00:00', 'Pending');

DELIMITER //

CREATE TRIGGER Check_Appointment_Insert
BEFORE INSERT ON Appointments
FOR EACH ROW
BEGIN

    IF EXISTS (
        SELECT 1
        FROM Appointments
        WHERE doctor_id = NEW.doctor_id
        AND appointment_date = NEW.appointment_date
        AND status <> 'Cancelled'
    ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Bac si da co lich kham vao thoi gian nay';

    END IF;

END //

DELIMITER ;

INSERT INTO Appointments
VALUES (
    104,
    4,
    11,
    '2026-06-10 11:00:00',
    'Pending'
);


INSERT INTO Appointments
VALUES (
    105,
    5,
    11,
    '2026-06-10 08:00:00',
    'Pending'
);

INSERT INTO Appointments
VALUES (
    106,
    6,
    11,
    '2026-06-10 09:00:00',
    'Pending'
);

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 101;

