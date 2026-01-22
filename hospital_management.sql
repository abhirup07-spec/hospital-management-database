-- Hospital Patient Management System

CREATE DATABASE IF NOT EXISTS hospital_management;
USE hospital_management;

-- Departments
CREATE TABLE department (
  dept_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  floor VARCHAR(20),
  phone VARCHAR(20)
) ENGINE=InnoDB;

-- Rooms
CREATE TABLE rooms (
  room_id INT AUTO_INCREMENT PRIMARY KEY,
  room_number VARCHAR(20) NOT NULL UNIQUE,
  room_type ENUM('General','Semi-Private','Private','ICU') NOT NULL DEFAULT 'General',
  rate_per_day DECIMAL(10,2) DEFAULT 0.00,
  status ENUM('available','occupied','maintenance') DEFAULT 'available',
  notes VARCHAR(255)
) ENGINE=InnoDB;

-- Doctors
CREATE TABLE doctor (
  doctor_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50),
  dept_id INT NOT NULL,
  speciality VARCHAR(100),
  phone VARCHAR(20),
  email VARCHAR(100),
  FOREIGN KEY (dept_id) REFERENCES department(dept_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Patients
CREATE TABLE patient (
  patient_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50),
  gender ENUM('M','F','O') DEFAULT 'O',
  dob DATE,
  phone VARCHAR(20),
  email VARCHAR(100),
  address VARCHAR(255),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Appointments
CREATE TABLE appointment (
  appointment_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  dept_id INT NOT NULL,
  appointment_datetime DATETIME NOT NULL,
  reason VARCHAR(255),
  status ENUM('scheduled','completed','cancelled','no-show') DEFAULT 'scheduled',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (patient_id) REFERENCES patient(patient_id) ON DELETE CASCADE,
  FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id) ON DELETE RESTRICT,
  FOREIGN KEY (dept_id) REFERENCES department(dept_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Admissions
CREATE TABLE admission (
  admission_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  admitting_doctor_id INT NOT NULL,
  admitted_on DATETIME NOT NULL,
  discharged_on DATETIME NULL,
  room_id INT NOT NULL,
  status ENUM('admitted','discharged','transferred') DEFAULT 'admitted',
  reason VARCHAR(255),
  FOREIGN KEY (patient_id) REFERENCES patient(patient_id) ON DELETE CASCADE,
  FOREIGN KEY (admitting_doctor_id) REFERENCES doctor(doctor_id) ON DELETE RESTRICT,
  FOREIGN KEY (room_id) REFERENCES rooms(room_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Medication catalog
CREATE TABLE medication (
  med_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  form VARCHAR(50),
  default_dose VARCHAR(50)
) ENGINE=InnoDB;

-- Prescriptions
CREATE TABLE prescription (
  prescription_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  appointment_id INT NULL,
  admission_id INT NOT NULL,
  med_id INT NOT NULL,
  dosage VARCHAR(100),
  frequency VARCHAR(100),
  duration VARCHAR(50),
  notes VARCHAR(255),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (patient_id) REFERENCES patient(patient_id) ON DELETE CASCADE,
  FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id) ON DELETE RESTRICT,
  FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id) ON DELETE RESTRICT,
  FOREIGN KEY (admission_id) REFERENCES admission(admission_id) ON DELETE RESTRICT,
  FOREIGN KEY (med_id) REFERENCES medication(med_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Billing
CREATE TABLE billing (
  bill_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  admission_id INT NULL,
  appointment_id INT NULL,
  amount DECIMAL(10,2) NOT NULL,
  paid BOOLEAN DEFAULT FALSE,
  billing_date DATE DEFAULT (CURDATE()),
  details VARCHAR(255),
  FOREIGN KEY (patient_id) REFERENCES patient(patient_id) ON DELETE CASCADE,
  FOREIGN KEY (admission_id) REFERENCES admission(admission_id) ON DELETE RESTRICT,
  FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Seed data
-- Departments
INSERT INTO department (name, floor, phone) VALUES
('General Medicine', '2nd Floor', '022-2001001'),
('Pediatrics', '1st Floor', '022-2001002'),
('Orthopedics', '3rd Floor', '022-2001003'),
('Cardiology', '4th Floor', '022-2001004'),
('Radiology', 'Ground Floor', '022-2001005'),
('Emergency', 'Ground Floor', '022-2001006');

-- Rooms
INSERT INTO rooms (room_number, room_type, rate_per_day, status, notes) VALUES
('G-101','General',1500.00,'available','Near nurses station'),
('G-102','General',1500.00,'available','Standard general ward'),
('SP-201','Semi-Private',4000.00,'available','Shared semi-private room'),
('P-301','Private',8000.00,'occupied','Sea-view'),
('ICU-1','ICU',15000.00,'occupied','Ventilator available'),
('P-302','Private',8000.00,'available','Quiet corner room'),
('SP-202','Semi-Private',4000.00,'maintenance','AC service'),
('G-103','General',1500.00,'occupied','General ward, bed 3');

-- Doctors
INSERT INTO doctor (first_name, last_name, dept_id, speciality, phone, email) VALUES
('Amit', 'Sharma', 1, 'General Physician', '9898000001', 'amit.sharma@hosp.org'),
('Sonal', 'Kapur', 2, 'Pediatrician', '9898000002', 'sonal.kapur@hosp.org'),
('Rakesh', 'Patel', 3, 'Orthopedic Surgeon', '9898000003', 'rakesh.patel@hosp.org'),
('Meera', 'Iyer', 4, 'Interventional Cardiologist', '9898000004', 'meera.iyer@hosp.org'),
('Vikram', 'Singh', 5, 'Radiologist', '9898000005', 'vikram.singh@hosp.org'),
('Nina', 'Bedi', 6, 'Emergency Physician', '9898000006', 'nina.bedi@hosp.org');

-- Patients (40)
INSERT INTO patient (first_name, last_name, gender, dob, phone, email, address) VALUES
('Rahul','Verma','M','1988-05-12','9876501001','rahul.verma@example.com','Mumbai'),
('Priya','Kumar','F','1995-11-03','9876501002','priya.kumar@example.com','Pune'),
('Arjun','Das','M','2002-02-23','9876501003','arjun.das@example.com','Mumbai'),
('Sana','Qureshi','F','1979-09-10','9876501004','sana.qureshhi@example.com','Nagpur'),
('Karan','Mehta','M','1968-07-01','9876501005','karan.mehta@example.com','Mumbai'),
('Nisha','Roy','F','2018-03-15','9876501006','nisha.roy@example.com','Pune'),
('Tanvi','Patil','F','1990-12-21','9876501007','tanvi.patil@example.com','Nashik'),
('Sameer','Khan','M','1985-06-30','9876501008','sameer.khan@example.com','Mumbai'),
('Maya','Shah','F','1998-08-07','9876501009','maya.shah@example.com','Thane'),
('Dev','Gupta','M','1958-10-12','9876501010','dev.gupta@example.com','Mumbai'),
('Riya','Nair','F','1992-04-28','9876501011','riya.nair@example.com','Pune'),
('Ankit','Bhardwaj','M','2000-01-15','9876501012','ankit.b@example.com','Mumbai'),
('Isha','Menon','F','1975-05-02','9876501013','isha.menon@example.com','Kalyan'),
('Rohit','Sharma','M','1982-03-18','9876501014','rohit.sharma@example.com','Navi Mumbai'),
('Leela','Thomas','F','2010-07-09','9876501015','leela.thomas@example.com','Pune'),
('Vikas','Pawar','M','1997-06-11','9876501016','vikas.pawar@example.com','Kolhapur'),
('Sneha','Kulkarni','F','1993-04-03','9876501017','sneha.kulkarni@example.com','Pune'),
('Harsh','Tiwari','M','1989-01-29','9876501018','harsh.tiwari@example.com','Lucknow'),
('Zara','Shaikh','F','2001-09-14','9876501019','zara.shaikh@example.com','Mumbai'),
('Aayush','Pandey','M','1994-10-05','9876501020','aayush.pandey@example.com','Delhi'),
('Kavya','Reddy','F','1996-03-19','9876501021','kavya.reddy@example.com','Hyderabad'),
('Manoj','Yadav','M','1980-08-22','9876501022','manoj.yadav@example.com','Kanpur'),
('Pooja','Saxena','F','1999-12-01','9876501023','pooja.saxena@example.com','Indore'),
('Farhan','Ahmed','M','1987-04-26','9876501024','farhan.ahmed@example.com','Bhopal'),
('Simran','Gill','F','2003-07-30','9876501025','simran.gill@example.com','Chandigarh'),
('Anjali','Pillai','F','1991-02-11','9876501026','anjali.pillai@example.com','Kochi'),
('Kunal','Deshmukh','M','1998-11-18','9876501027','kunal.deshmukh@example.com','Aurangabad'),
('Tara','Chawla','F','1972-06-07','9876501028','tara.chawla@example.com','Delhi'),
('Naveen','Joshi','M','1984-09-25','9876501029','naveen.joshi@example.com','Jaipur'),
('Aisha','Mirza','F','1997-10-29','9876501030','aisha.mirza@example.com','Surat'),
('Deepak','Jain','M','1983-03-03','9876501031','deepak.jain@example.com','Vadodara'),
('Samar','Sethi','M','1992-08-12','9876501032','samar.sethi@example.com','Amritsar'),
('Reema','Pathak','F','2004-01-04','9876501033','reema.pathak@example.com','Nagpur'),
('Ojas','Chitale','M','2012-05-17','9876501034','ojas.chitale@example.com','Pune'),
('Mehul','Trivedi','M','1970-12-09','9876501035','mehul.trivedi@example.com','Rajkot'),
('Divya','Shinde','F','1995-09-22','9876501036','divya.shinde@example.com','Pune'),
('Parth','Gandhi','M','1999-06-20','9876501037','parth.gandhi@example.com','Ahmedabad'),
('Rachit','Soni','M','1986-07-03','9876501038','rachit.soni@example.com','Mumbai'),
('Heena','Kazi','F','1993-01-27','9876501039','heena.kazi@example.com','Thane'),
('Yash','Bhatt','M','2001-11-15','9876501040','yash.bhatt@example.com','Surat');

-- Medication
INSERT INTO medication (name, form, default_dose) VALUES
('Paracetamol','Tablet','500 mg'),
('Amoxicillin','Capsule','500 mg'),
('Ibuprofen','Tablet','400 mg'),
('Atorvastatin','Tablet','10 mg'),
('Salbutamol','Inhaler','2 puffs'),
('Pantoprazole','Tablet','40 mg');

-- Appointments (40)
INSERT INTO appointment 
(patient_id, doctor_id, dept_id, appointment_datetime, reason, status) 
VALUES
(1,1,1,'2025-01-05 10:00:00','Fever','completed'),
(2,2,2,'2025-01-06 11:00:00','Cold & cough','completed'),
(3,3,3,'2025-01-07 09:30:00','Sports injury','completed'),
(4,1,1,'2025-01-08 14:00:00','High BP follow-up','scheduled'),
(5,4,4,'2025-01-09 16:30:00','Chest discomfort','completed'),
(6,2,2,'2025-01-10 10:45:00','Vaccination','completed'),
(7,6,6,'2025-01-11 02:15:00','Emergency check','completed'),
(8,1,1,'2025-01-12 13:00:00','Diabetes follow-up','cancelled'),
(9,5,5,'2025-01-13 10:30:00','X-ray referral','completed'),
(10,1,1,'2025-01-14 09:20:00','Fatigue','completed'),
(11,2,2,'2025-01-15 11:45:00','Pediatric fever','scheduled'),
(12,1,1,'2025-01-16 12:30:00','Seasonal flu','completed'),
(13,4,4,'2025-01-17 15:15:00','Palpitations','completed'),
(14,3,3,'2025-01-18 08:55:00','Back pain','completed'),
(15,2,2,'2025-01-19 10:05:00','Growth check-up','scheduled'),
(16,1,1,'2025-01-20 10:40:00','Stomach infection','completed'),
(17,2,2,'2025-01-21 11:10:00','Fever in child','completed'),
(18,3,3,'2025-01-22 09:15:00','Shoulder sprain','no-show'),
(19,1,1,'2025-01-23 14:35:00','Migraine','completed'),
(20,4,4,'2025-01-24 16:10:00','Chest heaviness','completed'),
(21,1,1,'2025-01-25 10:25:00','Viral fever','completed'),
(22,2,2,'2025-01-26 11:50:00','Pediatric stomach pain','scheduled'),
(23,3,3,'2025-01-27 09:05:00','Fracture follow-up','completed'),
(24,4,4,'2025-01-28 13:30:00','Heartburn','completed'),
(25,5,5,'2025-01-29 15:00:00','Ultrasound referral','cancelled'),
(26,1,1,'2025-01-30 10:00:00','Cough & cold','completed'),
(27,2,2,'2025-01-31 12:00:00','Child vaccination','completed'),
(28,3,3,'2025-02-01 09:30:00','Sports knee injury','completed'),
(29,4,4,'2025-02-02 16:00:00','Chest tightness','scheduled'),
(30,6,6,'2025-02-03 01:50:00','Night emergency','completed'),
(31,1,1,'2025-02-04 10:10:00','Weakness','no-show'),
(32,1,1,'2025-02-05 14:40:00','Skin rash','completed'),
(33,2,2,'2025-02-06 11:35:00','Flu symptoms','completed'),
(34,3,3,'2025-02-07 09:50:00','Joint pain','scheduled'),
(35,4,4,'2025-02-08 16:15:00','Hypertension review','completed'),
(36,5,5,'2025-02-09 10:50:00','MRI request','completed'),
(37,6,6,'2025-02-10 02:30:00','Late-night emergency','completed'),
(38,1,1,'2025-02-11 12:00:00','Headache','cancelled'),
(39,2,2,'2025-02-12 13:15:00','Child cold & cough','completed'),
(40,3,3,'2025-02-13 10:40:00','Shoulder injury','completed');


-- Admissions (original 20)
INSERT INTO admission (patient_id, admitting_doctor_id, admitted_on, discharged_on, room_id, status, reason) VALUES
(5,4,'2025-02-01 19:00:00','2025-02-05 10:00:00',4,'discharged','Angioplasty'),
(7,3,'2025-02-03 12:30:00','2025-02-06 09:00:00',3,'discharged','Post ACL repair'),
(11,6,'2025-02-05 22:00:00','2025-02-09 08:30:00',5,'discharged','Severe asthma'),
(14,3,'2025-02-08 14:20:00','2025-02-10 08:30:00',1,'discharged','Back injury'),
(19,1,'2025-02-09 18:45:00','2025-02-12 11:00:00',2,'discharged','High fever'),
(20,4,'2025-02-10 21:10:00','2025-02-14 09:20:00',5,'discharged','Heart rhythm issue'),
(22,2,'2025-02-11 10:30:00','2025-02-13 09:30:00',1,'discharged','Severe dehydration'),
(25,5,'2025-02-12 15:00:00','2025-02-13 18:10:00',7,'discharged','MRI evaluation'),
(26,1,'2025-02-13 17:30:00','2025-02-15 10:30:00',3,'discharged','Dengue'),
(27,2,'2025-02-14 11:20:00','2025-02-16 09:15:00',1,'discharged','High fever'),
(29,4,'2025-02-15 20:00:00','2025-02-18 14:10:00',6,'discharged','Chest pain'),
(30,6,'2025-02-16 23:10:00','2025-02-18 07:40:00',8,'discharged','Accident wound care'),
(31,1,'2025-02-17 10:05:00','2025-02-19 09:20:00',2,'discharged','Food poisoning'),
(33,2,'2025-02-17 14:30:00','2025-02-18 16:00:00',1,'discharged','Viral infection'),
(34,3,'2025-02-18 16:40:00','2025-02-20 08:10:00',3,'discharged','Knee injury rehab'),
(36,5,'2025-02-19 09:05:00','2025-02-21 10:00:00',4,'discharged','CT scan monitoring'),
(37,6,'2025-02-20 03:30:00','2025-02-23 11:00:00',5,'discharged','Severe trauma'),
(38,1,'2025-02-20 13:10:00','2025-02-22 09:50:00',2,'discharged','High fever'),
(39,2,'2025-02-21 10:20:00','2025-02-23 08:40:00',1,'discharged','Flu complications'),
(40,3,'2025-02-22 15:00:00','2025-02-24 09:30:00',3,'discharged','Shoulder surgery');

-- Admissions (added 21..28,29..35 etc. for prescriptions/billing references to exist)
-- NOTE: we explicitly set patient ids so the referenced admission_id values (21..40) exist.
INSERT INTO admission (admission_id, patient_id, admitting_doctor_id, admitted_on, discharged_on, room_id, status, reason) VALUES
(21,1,1,'2025-01-05 09:00:00','2025-01-06 10:00:00',1,'discharged','Observation'),
(22,2,2,'2025-01-06 10:00:00','2025-01-07 09:00:00',1,'discharged','Fever & dehydration'),
(23,3,3,'2025-01-07 08:00:00','2025-01-08 10:00:00',3,'discharged','Ortho evaluation'),
(24,4,1,'2025-01-08 11:00:00','2025-01-09 09:00:00',1,'discharged','BP monitoring'),
(25,6,2,'2025-01-10 09:30:00','2025-01-11 08:30:00',1,'discharged','Pediatric observation'),
(26,8,1,'2025-01-12 12:00:00','2025-01-13 09:00:00',2,'discharged','Diabetes evaluation'),
(27,9,5,'2025-01-13 09:30:00','2025-01-14 08:30:00',5,'discharged','Radiology referral'),
(28,10,1,'2025-01-14 08:30:00','2025-01-15 09:00:00',2,'discharged','Fatigue assessment'),
(29,12,1,'2025-01-16 11:30:00','2025-01-17 10:00:00',1,'discharged','Flu care'),
(30,13,4,'2025-01-17 14:00:00','2025-01-18 09:00:00',4,'discharged','Palpitations'),
(31,15,2,'2025-01-19 09:00:00','2025-01-20 08:30:00',1,'discharged','Child check-up'),
(32,16,1,'2025-01-20 09:00:00','2025-01-21 09:00:00',2,'discharged','Acidity'),
(33,17,2,'2025-01-21 10:30:00','2025-01-22 09:00:00',1,'discharged','Child fever'),
(34,18,3,'2025-01-22 08:30:00','2025-01-23 10:00:00',3,'discharged','Sprain care'),
(35,21,1,'2025-01-25 09:00:00','2025-01-26 09:30:00',1,'discharged','General fever'),
(36,23,3,'2025-01-27 08:00:00','2025-01-28 10:00:00',3,'discharged','Fracture check'),
(37,24,4,'2025-01-28 12:00:00','2025-01-29 10:00:00',4,'discharged','Gastric issue'),
(38,28,3,'2025-02-01 09:00:00','2025-02-02 10:00:00',3,'discharged','Knee injury'),
(39,32,1,'2025-02-05 11:00:00','2025-02-06 09:30:00',2,'discharged','Skin rash'),
(40,35,4,'2025-02-08 15:00:00','2025-02-09 10:00:00',4,'discharged','Hypertension review');

-- Prescriptions (40) - all admission_id values now exist (1..40)
INSERT INTO prescription (patient_id, doctor_id, appointment_id, admission_id, med_id, dosage, frequency, duration, notes) VALUES
(1,1,1,21,1,'500 mg','TID','5 days','After food'),
(2,2,2,22,2,'500 mg','BID','7 days','Complete course'),
(3,3,3,23,3,'400 mg','TID','5 days','Pain relief'),
(4,1,4,24,1,'500 mg','TID','3 days','Standard fever treatment'),
(5,4,5,1,4,'10 mg','OD','30 days','Post cardiac care'),
(6,2,6,25,2,'500 mg','BID','3 days','Pediatric dose'),
(7,6,7,2,5,'2 puffs','PRN','As needed','Asthma relief'),
(8,1,8,26,6,'40 mg','OD','14 days','Gastric protection'),
(9,5,9,27,5,'2 puffs','BID','7 days','Bronchodilator'),
(10,1,10,28,1,'500 mg','TID','5 days','General infection'),
(11,2,11,3,2,'500 mg','BID','7 days','Hydration recommended'),
(12,1,12,29,1,'500 mg','TID','4 days','Standard viral care'),
(13,4,13,30,4,'10 mg','OD','45 days','Cardiac care'),
(14,3,14,4,3,'400 mg','TID','6 days','Spine pain'),
(15,2,15,31,2,'250 mg','BID','5 days','Child dose'),
(16,1,16,32,6,'40 mg','OD','7 days','Acidity'),
(17,2,17,33,2,'500 mg','BID','4 days','Flu care'),
(18,3,18,34,3,'400 mg','TID','5 days','Sprain recovery'),
(19,1,19,5,1,'500 mg','TID','3 days','Migraine relief'),
(20,4,20,6,4,'10 mg','OD','60 days','Cardiology treatment'),
(21,1,21,35,1,'500 mg','TID','5 days','Fever'),
(22,2,22,7,2,'500 mg','BID','3 days','Child fever'),
(23,3,23,36,3,'400 mg','TID','10 days','Bone recovery'),
(24,4,24,37,6,'40 mg','OD','14 days','Gastric issue'),
(25,5,25,8,5,'2 puffs','TID','5 days','Respiratory'),
(26,1,26,9,1,'500 mg','TID','5 days','Viral treatment'),
(27,2,27,10,2,'250 mg','BID','3 days','Pediatric'),
(28,3,28,38,3,'400 mg','TID','7 days','Injury care'),
(29,4,29,11,4,'10 mg','OD','90 days','Chest pain care'),
(30,6,30,12,5,'2 puffs','PRN','As needed','Breathing support'),
(31,1,31,13,1,'500 mg','TID','3 days','Weakness'),
(32,1,32,39,6,'40 mg','OD','5 days','Acidity'),
(33,2,33,14,2,'500 mg','BID','3 days','Flu'),
(34,3,34,15,3,'400 mg','TID','5 days','Joint pain'),
(35,4,35,40,4,'10 mg','OD','30 days','Hypertension'),
(36,5,36,16,5,'2 puffs','TID','5 days','Respiratory aid'),
(37,6,37,17,1,'500 mg','TID','5 days','Emergency care'),
(38,1,38,18,6,'40 mg','OD','10 days','Acid reflux'),
(39,2,39,19,2,'500 mg','BID','3 days','Child fever'),
(40,3,40,20,3,'400 mg','TID','6 days','Shoulder pain');

-- Billing (40) - admission_id values are available (21..40 included)
INSERT INTO billing (patient_id, admission_id, appointment_id, amount, paid, billing_date, details) VALUES
(1,21,1,500.00,TRUE,'2025-01-05','Consultation'),
(2,22,2,600.00,TRUE,'2025-01-06','Consultation'),
(3,23,3,1200.00,TRUE,'2025-01-07','Ortho + X-ray'),
(4,24,4,700.00,TRUE,'2025-01-08','Consultation'),
(5,1,5,150000.00,TRUE,'2025-02-05','Angioplasty'),
(6,25,6,400.00,TRUE,'2025-01-10','Vaccination'),
(7,2,7,900.00,TRUE,'2025-01-11','Emergency charges'),
(8,26,8,600.00,TRUE,'2025-01-12','Diabetes review'),
(9,27,9,800.00,TRUE,'2025-01-13','Radiology'),
(10,28,10,700.00,TRUE,'2025-01-14','Consultation'),
(11,3,11,4500.00,TRUE,'2025-02-13','Dehydration treatment'),
(12,29,12,500.00,TRUE,'2025-01-16','Consultation'),
(13,30,13,1500.00,TRUE,'2025-01-17','Cardiology consult'),
(14,4,14,3200.00,TRUE,'2025-02-10','Back injury care'),
(15,31,15,600.00,TRUE,'2025-01-19','Child check-up'),
(16,32,16,700.00,TRUE,'2025-01-20','Consultation'),
(17,33,17,600.00,TRUE,'2025-01-21','Pediatric fever'),
(18,34,18,1000.00,TRUE,'2025-01-22','Sprain care'),
(19,5,19,900.00,TRUE,'2025-01-23','Migraine treatment'),
(20,6,20,20000.00,FALSE,'2025-02-10','Cardiac issue'),
(21,35,21,500.00,TRUE,'2025-01-25','Consultation'),
(22,7,22,600.00,TRUE,'2025-01-26','Child stomach care'),
(23,36,23,2200.00,TRUE,'2025-01-27','Fracture review'),
(24,37,24,800.00,TRUE,'2025-01-28','Gastric treatment'),
(25,8,25,700.00,TRUE,'2025-01-29','Radiology'),
(26,9,26,600.00,TRUE,'2025-01-30','Consultation'),
(27,10,27,500.00,TRUE,'2025-01-31','Vaccination'),
(28,38,28,1200.00,TRUE,'2025-02-01','Knee injury'),
(29,11,29,3500.00,FALSE,'2025-02-16','Chest monitoring'),
(30,12,30,4000.00,TRUE,'2025-02-18','Accident case'),
(31,13,31,800.00,TRUE,'2025-02-17','Food poisoning care'),
(32,39,32,600.00,TRUE,'2025-02-05','Rash treatment'),
(33,14,33,500.00,TRUE,'2025-02-06','Flu consultation'),
(34,15,34,950.00,TRUE,'2025-02-07','Joint care'),
(35,40,35,1500.00,TRUE,'2025-02-08','Hypertension review'),
(36,16,36,3000.00,TRUE,'2025-02-09','MRI scan'),
(37,17,37,25000.00,FALSE,'2025-02-20','Trauma emergency'),
(38,18,38,700.00,TRUE,'2025-02-11','Fever'),
(39,19,39,600.00,TRUE,'2025-02-12','Child consultation'),
(40,20,40,5000.00,TRUE,'2025-02-24','Shoulder surgery');
