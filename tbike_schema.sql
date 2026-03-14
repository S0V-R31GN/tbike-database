CREATE TABLE Employee (
    national_id INT PRIMARY KEY,
    email VARCHAR2(50)  NOT NULL UNIQUE,
    birth_date DATE,
    Fname VARCHAR2(20),
    Lname VARCHAR2(20),
    salary NUMBER NOT NULL CHECK (salary >= 0),
    Gender VARCHAR2(1) NOT NULL CHECK (Gender IN ('M', 'F')),
    dept_id INT,
    city VARCHAR2(15),
    street VARCHAR2(25),
    BuildingNo INT,
    phoneNo VARCHAR2(14) NOT NULL UNIQUE
);

CREATE TABLE Department(
    dept_id INT PRIMARY KEY,
    name VARCHAR2(30) NOT NULL,
    Manager_national_id INT,
    branch_id INT
);

CREATE TABLE Branch(
    branch_id INT PRIMARY KEY,
    name VARCHAR2(30) NOT NULL,
    city VARCHAR2(15) NOT NULL,
    street VARCHAR2(25) NOT NULL, 
    buildingNo INT NOT NULL,
    parking_slotsNo INT NOT NULL,
    max_row_letter VARCHAR2(1) NOT NULL,
    max_col_number INT NOT NULL,
    manager_national_id INT
);

ALTER TABLE Employee
ADD CONSTRAINT fk_emp_dept
FOREIGN KEY (dept_id)
REFERENCES Department(dept_id)
ON DELETE SET NULL;


ALTER TABLE Department
ADD CONSTRAINT fk_dept_emp
FOREIGN KEY (manager_national_id)
REFERENCES Employee(national_id)
ON DELETE SET NULL;

ALTER TABLE Department
ADD CONSTRAINT fk_dept_branch
FOREIGN KEY (branch_id)
REFERENCES Branch(branch_id)
ON DELETE SET NULL;

ALTER TABLE Branch
ADD CONSTRAINT fk_branch_emp
FOREIGN KEY (manager_national_id)
REFERENCES Employee(national_id)
ON DELETE SET NULL;

CREATE TABLE Customer(
    national_id INT PRIMARY KEY,
    email VARCHAR2(50) UNIQUE NOT NULL,
    name VARCHAR2(40) NOT NULL,
    phoneNo VARCHAR2(14) NOT NULL UNIQUE
);

CREATE TABLE Customer_addresses(
	customer_national_id INT REFERENCES Customer(national_id) ON DELETE CASCADE,
    city VARCHAR2(15),
    street VARCHAR2(25),
    buildingNo INT,
    CONSTRAINT pk_address
    PRIMARY KEY(customer_national_id,city,street,buildingNo)
);

CREATE TABLE Bike(
    serial_no INT PRIMARY KEY,
    brand VARCHAR2(25) NOT NULL,
    model VARCHAR2(25) NOT NULL,
    manufacture_year INT NOT NULL,
    type VARCHAR2(25) NOT NULL,
    color VARCHAR2(10) NOT NULL,
    status VARCHAR2(1) NOT NULL CHECK(status IN ('A','M','C') ),
    price_per_day NUMBER,
    branch_id REFERENCES Branch(branch_id) ON DELETE SET NULL,
    customer_national_id REFERENCES Customer(national_id) ON DELETE SET NULL,
    branch_parked_at_id REFERENCES Branch(branch_id) ON DELETE SET NULL,
    row_letter VARCHAR2(1) NOT NULL,
    col_number INT NOT NULL,
    monthly_charge NUMBER,
    CHECK((branch_id IS NULL 
    AND customer_national_id IS NOT NULL 
    AND monthly_charge IS NOT NULL 
    AND price_per_day IS NULL) 
    OR (branch_id IS NOT NULL 
    AND customer_national_id IS NULL
    AND monthly_charge IS NULL
    AND price_per_day IS NOT NULL)),
    UNIQUE(branch_parked_at_id,row_letter,col_number)
);

CREATE TABLE Rent(
    start_date DATE,
    end_date DATE NOT NULL,
    total_price NUMBER NOT NULL,
    status VARCHAR2(25) NOT NULL CHECK(status in ('returned','not returned')),
    bike_serial_no INT REFERENCES Bike(serial_no) ON DELETE SET NULL,
    customer_national_id REFERENCES Customer(national_id) ON DELETE SET NULL,
    CONSTRAINT pk_rent
    PRIMARY KEY (start_date,bike_serial_no,customer_national_id)
);

INSERT INTO Employee VALUES (
    1000000000,
    'k.alharbi@tbike.com',
    TO_DATE('1994-03-15','YYYY-MM-DD'),
    'Khalid',
    'Alharbi',
    6200,
    'M',
    NULL,
    'Riyadh',
    'Fahd Rd',
    12,
    '+966550123456'
);

INSERT INTO Employee VALUES (
    1000000001,
    'k.alshari@tbike.com',
    TO_DATE('1997-12-05','YYYY-MM-DD'),
    'Khalid',
    'Alshari',
    7100,
    'M',
    NULL,
    'Jeddah',
    'Sultan St',
    33,
    '+966552345678'
);

INSERT INTO Employee VALUES (
    1000000002,
    's.bakhella@tbike.com',
    TO_DATE('1994-10-11','YYYY-MM-DD'),
    'Saeed',
    'Bakhella',
    6700,
    'M',
    NULL,
    'Riyadh',
    'Saud St',
    27,
    '+966554567890'
);

INSERT INTO Employee VALUES (
    1000000003,
    'f.almalki@tbike.com',
    TO_DATE('1994-07-22','YYYY-MM-DD'),
    'Fatimah',
    'Almalki',
    5800,
    'F',
    NULL,
    'Jeddah',
    'Sultan St',
    44,
    '+966551234567'
);

INSERT INTO Employee VALUES (
    1000000004,
    'm.alzahrani@tbike.com',
    TO_DATE('1996-02-19','YYYY-MM-DD'),
    'Mona',
    'Alzahrani',
    5400,
    'F',
    NULL,
    'Riyadh',
    'Tahlia St',
    18,
    '+966553456789'
);

INSERT INTO Employee VALUES (
    1000000005,
    'y.alsubhi@tbike.com',
    TO_DATE('1992-10-11','YYYY-MM-DD'),
    'Yousef',
    'Alsubhi',
    6700,
    'M',
    NULL,
    'Dammam',
    'Saud St',
    27,
    '+966554567891'
);

INSERT INTO Employee VALUES (
    1000000006,
    'h.alotaibi@tbike.com',
    TO_DATE('1997-09-25','YYYY-MM-DD'),
    'Huda',
    'Alotaibi',
    5600,
    'F',
    NULL,
    'Dammam',
    'Fahd Rd',
    6,
    '+966555678901'
);

INSERT INTO Employee VALUES (
    1000000007,
    'a.alqahtani@tbike.com',
    TO_DATE('1987-06-02','YYYY-MM-DD'),
    'Abdullah',
    'Alqahtani',
    7300,
    'M',
    NULL,
    'Jeddah',
    'Rania St',
    39,
    '+966556789012'
);

INSERT INTO Employee VALUES (
    1000000008,
    's.alanazi@tbike.com',
    TO_DATE('1995-04-29','YYYY-MM-DD'),
    'Sara',
    'Alanazi',
    5900,
    'F',
    NULL,
    'Riyadh',
    'Imam Rd',
    22,
    '+966557890123'
);

INSERT INTO Employee VALUES (
    1000000009,
    'n.alshammari@tbike.com',
    TO_DATE('1998-08-08','YYYY-MM-DD'),
    'Noura',
    'Alshammari',
    5200,
    'F',
    NULL,
    'Jeddah',
    'Madina Rd',
    7,
    '+966559012345'
);

INSERT INTO Employee VALUES (
    1000000010,
    't.alharithy@tbike.com',
    TO_DATE('1993-04-12','YYYY-MM-DD'),
    'Talal',
    'Alharithy',
    6000,
    'M',
    NULL,
    'Riyadh',
    'Fahd Rd',
    21,
    '+966560111111'
);

INSERT INTO Employee VALUES (
    1000000011,
    'n.alghamdi@tbike.com',
    TO_DATE('1996-07-18','YYYY-MM-DD'),
    'Nawal',
    'Alghamdi',
    5600,
    'F',
    NULL,
    'Jeddah',
    'Sultan St',
    25,
    '+966560222222'
);

INSERT INTO Employee VALUES (
    1000000012,
    'm.alsaif@tbike.com',
    TO_DATE('1992-11-09','YYYY-MM-DD'),
    'Majed',
    'Alsaif',
    5900,
    'M',
    NULL,
    'Dammam',
    'Saud St',
    10,
    '+966560333333'
);

INSERT INTO Employee VALUES (
    1000000013,
    'h.almazroui@tbike.com',
    TO_DATE('1995-02-21','YYYY-MM-DD'),
    'Hanin',
    'Almazroui',
    5300,
    'F',
    NULL,
    'Riyadh',
    'Imam Rd',
    14,
    '+966560444444'
);

INSERT INTO Employee VALUES (
    1000000014,
    'r.alsubaie@tbike.com',
    TO_DATE('1997-09-30','YYYY-MM-DD'),
    'Rakan',
    'AlSubaie',
    5700,
    'M',
    NULL,
    'Jeddah',
    'Madina Rd',
    19,
    '+966560555555'
);

INSERT INTO Branch (
    branch_id, name, city, street, buildingNo,
    parking_slotsNo, max_row_letter, max_col_number, manager_national_id
)
VALUES (
    1,
    'Riyadh Main Branch',
    'Riyadh',
    'Fahd Rd',
    10,
    60,
    'F',
    10,
    NULL
);

INSERT INTO Branch (
    branch_id, name, city, street, buildingNo,
    parking_slotsNo, max_row_letter, max_col_number, manager_national_id
)
VALUES (
    2,
    'Jeddah Central Branch',
    'Jeddah',
    'Rawdah St',
    22,
    55,
    'E',
    10,
    NULL
);

INSERT INTO Branch (
    branch_id, name, city, street, buildingNo,
    parking_slotsNo, max_row_letter, max_col_number, manager_national_id
)
VALUES (
    3,
    'Dammam East Branch',
    'Dammam',
    'Fahd Rd',
    15,
    40,
    'D',
    10,
    NULL
);

INSERT INTO Branch (
    branch_id, name, city, street, buildingNo,
    parking_slotsNo, max_row_letter, max_col_number, manager_national_id
)
VALUES (
    4,
    'Riyadh North Branch',
    'Riyadh',
    'Saud St',
    8,
    50,
    'E',
    10,
    NULL
);

INSERT INTO Branch (
    branch_id, name, city, street, buildingNo,
    parking_slotsNo, max_row_letter, max_col_number, manager_national_id
)
VALUES (
    5,
    'Jeddah South Branch',
    'Jeddah',
    'Rania St',
    5,
    45,
    'D',
    10,
    NULL
);


UPDATE Branch
SET manager_national_id = 1000000000
WHERE branch_id = 1;

UPDATE Branch
SET manager_national_id = 1000000001
WHERE branch_id = 2;

UPDATE Branch
SET manager_national_id = 1000000006
WHERE branch_id = 3;

UPDATE Branch
SET manager_national_id = 1000000002
WHERE branch_id = 4;

UPDATE Branch
SET manager_national_id = 1000000007
WHERE branch_id = 5;


INSERT INTO Department (dept_id, name, Manager_national_id, branch_id)
VALUES (1, 'Accounting', NULL, 1);

INSERT INTO Department (dept_id, name, Manager_national_id, branch_id)
VALUES (2, 'Customer Service', NULL, 1);

INSERT INTO Department (dept_id, name, Manager_national_id, branch_id)
VALUES (3, 'Accounting', NULL, 2);

INSERT INTO Department (dept_id, name, Manager_national_id, branch_id)
VALUES (4, 'Customer Service', NULL, 2);

INSERT INTO Department (dept_id, name, Manager_national_id, branch_id)
VALUES (5, 'Accounting', NULL, 3);

INSERT INTO Department (dept_id, name, Manager_national_id, branch_id)
VALUES (6, 'Customer Service', NULL, 3);

INSERT INTO Department (dept_id, name, Manager_national_id, branch_id)
VALUES (7, 'Accounting', NULL, 4);

INSERT INTO Department (dept_id, name, Manager_national_id, branch_id)
VALUES (8, 'Customer Service', NULL, 4);

INSERT INTO Department (dept_id, name, Manager_national_id, branch_id)
VALUES (9, 'Accounting', NULL, 5);

INSERT INTO Department (dept_id, name, Manager_national_id, branch_id)
VALUES (10, 'Customer Service', NULL, 5);

UPDATE Department SET Manager_national_id = 1000000004 WHERE dept_id = 1;

UPDATE Department SET Manager_national_id = 1000000010 WHERE dept_id = 2;

UPDATE Department SET Manager_national_id = 1000000003 WHERE dept_id = 3;

UPDATE Department SET Manager_national_id = 1000000011 WHERE dept_id = 4;

UPDATE Department SET Manager_national_id = 1000000005 WHERE dept_id = 5;

UPDATE Department SET Manager_national_id = 1000000012 WHERE dept_id = 6;

UPDATE Department SET Manager_national_id = 1000000008 WHERE dept_id = 7;

UPDATE Department SET Manager_national_id = 1000000013 WHERE dept_id = 8;

UPDATE Department SET Manager_national_id = 1000000009 WHERE dept_id = 9;

UPDATE Department SET Manager_national_id = 1000000014 WHERE dept_id = 10;

UPDATE Employee SET dept_id = 1 WHERE national_id = 1000000004;

UPDATE Employee SET dept_id = 2 WHERE national_id = 1000000010;

UPDATE Employee SET dept_id = 3 WHERE national_id = 1000000003;

UPDATE Employee SET dept_id = 4 WHERE national_id = 1000000011;

UPDATE Employee SET dept_id = 5 WHERE national_id = 1000000005;

UPDATE Employee SET dept_id = 6 WHERE national_id = 1000000012;

UPDATE Employee SET dept_id = 7 WHERE national_id = 1000000008;

UPDATE Employee SET dept_id = 8 WHERE national_id = 1000000013;

UPDATE Employee SET dept_id = 9 WHERE national_id = 1000000009;

UPDATE Employee SET dept_id = 10 WHERE national_id = 1000000014;

INSERT INTO Employee VALUES (1000000015,'a.almutairi@tbike.com',TO_DATE('1999-01-11','YYYY-MM-DD'),'Ahmed','Almutairi',4800,'M',1,'Riyadh','King Rd',12,'+966561111111');

INSERT INTO Employee VALUES (1000000016,'l.alshehri@tbike.com',TO_DATE('1998-03-21','YYYY-MM-DD'),'Lama','Alshehri',4500,'F',1,'Riyadh','King Rd',14,'+966561111112');

INSERT INTO Employee VALUES (1000000017,'r.alotaibi@tbike.com',TO_DATE('1997-07-09','YYYY-MM-DD'),'Raed','Alotaibi',4700,'M',2,'Riyadh','Imam Rd',7,'+966561111113');

INSERT INTO Employee VALUES (1000000018,'s.alqarni@tbike.com',TO_DATE('1996-04-25','YYYY-MM-DD'),'Samar','Alqarni',4600,'F',2,'Riyadh','Imam Rd',22,'+966561111114');

INSERT INTO Employee VALUES (1000000019,'y.aljohani@tbike.com',TO_DATE('1995-02-17','YYYY-MM-DD'),'Yazeed','Aljohani',5000,'M',3,'Jeddah','Tahir St',18,'+966562222221');

INSERT INTO Employee VALUES (1000000020,'h.alshamrani@tbike.com',TO_DATE('1999-11-12','YYYY-MM-DD'),'Huda','Alshamrani',4300,'F',3,'Jeddah','Tahir St',21,'+966562222222');

INSERT INTO Employee VALUES (1000000021,'t.alharbi2@tbike.com',TO_DATE('1998-06-07','YYYY-MM-DD'),'Turki','Alharbi',4400,'M',4,'Jeddah','Quraish Rd',9,'+966562222223');

INSERT INTO Employee VALUES (1000000022,'d.alamri@tbike.com',TO_DATE('1997-10-29','YYYY-MM-DD'),'Dana','Alamri',4200,'F',4,'Jeddah','Quraish Rd',5,'+966562222224');

INSERT INTO Employee VALUES (1000000023,'f.alghamdi@tbike.com',TO_DATE('1994-01-05','YYYY-MM-DD'),'Faisal','Alghamdi',5200,'M',5,'Dammam','Corniche Rd',33,'+966563333331');

INSERT INTO Employee VALUES (1000000024,'n.alrashed@tbike.com',TO_DATE('2000-02-22','YYYY-MM-DD'),'Nadine','Alrashed',4000,'F',5,'Dammam','Corniche Rd',30,'+966563333332');

INSERT INTO Employee VALUES (1000000025,'z.alenzi@tbike.com',TO_DATE('1998-09-09','YYYY-MM-DD'),'Ziyad','Alenzi',5100,'M',6,'Dammam','Khaleej Rd',14,'+966563333333');

INSERT INTO Employee VALUES (1000000026,'m.alkhalifa@tbike.com',TO_DATE('1996-12-14','YYYY-MM-DD'),'Maha','Alkhalifa',4800,'F',6,'Dammam','Khaleej Rd',6,'+966563333334');

INSERT INTO Employee VALUES (1000000027,'s.alduhailan@tbike.com',TO_DATE('1999-05-20','YYYY-MM-DD'),'Saleh','Alduhailan',4700,'M',7,'Riyadh','Takhassusi Rd',19,'+966564444441');

INSERT INTO Employee VALUES (1000000028,'r.alzamil@tbike.com',TO_DATE('1997-07-14','YYYY-MM-DD'),'Reem','Alzamil',4450,'F',7,'Riyadh','Takhassusi Rd',5,'+966564444442');

INSERT INTO Employee VALUES (1000000029,'a.alqahtani2@tbike.com',TO_DATE('1996-09-03','YYYY-MM-DD'),'Ali','Alqahtani',4550,'M',8,'Riyadh','Olya St',27,'+966564444443');

INSERT INTO Employee VALUES (1000000030,'j.alsulami@tbike.com',TO_DATE('1998-03-23','YYYY-MM-DD'),'Jawaher','Alsulami',4300,'F',8,'Riyadh','Olya St',15,'+966564444444');

INSERT INTO Employee VALUES (1000000031,'h.almazidi@tbike.com',TO_DATE('1997-04-02','YYYY-MM-DD'),'Hassan','Almazidi',4600,'M',9,'Jeddah','Falasteen St',10,'+966565555551');

INSERT INTO Employee VALUES (1000000032,'s.alshmrani2@tbike.com',TO_DATE('1996-08-10','YYYY-MM-DD'),'Sahar','Alshmrani',4500,'F',9,'Jeddah','Falasteen St',18,'+966565555552');

INSERT INTO Employee VALUES (1000000033,'o.alshahrani@tbike.com',TO_DATE('1999-06-18','YYYY-MM-DD'),'Omar','Alshahrani',4800,'M',10,'Jeddah','Andalus Rd',17,'+966565555553');

INSERT INTO Employee VALUES (1000000034,'m.alkhudair@tbike.com',TO_DATE('1998-11-28','YYYY-MM-DD'),'Mona','Alkhudair',4400,'F',10,'Jeddah','Andalus Rd',9,'+966565555554');

INSERT INTO Customer VALUES (1100000001, 'ahmad@gmail.com', 'Ahmad', '+966501111111');

INSERT INTO Customer VALUES (1100000002, 'sara@gmail.com', 'Sara', '+966501111112');

INSERT INTO Customer VALUES (1100000003, 'fahad@gmail.com', 'Fahad', '+966501111113');

INSERT INTO Customer VALUES (1100000004, 'nora@gmail.com', 'Nora', '+966501111114');

INSERT INTO Customer VALUES (1100000005, 'mohammed@gmail.com', 'Mohammed', '+966501111115');

INSERT INTO Customer VALUES (1100000006, 'lana@gmail.com', 'Lana', '+966501111116');

INSERT INTO Customer VALUES (1100000007, 'turki@gmail.com', 'Turki', '+966501111117');

INSERT INTO Customer VALUES (1100000008, 'renad@gmail.com', 'Renad', '+966501111118');

INSERT INTO Customer VALUES (1100000009, 'saad@gmail.com', 'Saad', '+966501111119');

INSERT INTO Customer VALUES (1100000010, 'amal@gmail.com', 'Amal', '+966501111120');

INSERT INTO Customer VALUES (1100000011, 'hassan@gmail.com', 'Hassan', '+966501111121');

INSERT INTO Customer VALUES (1100000012, 'mona@gmail.com', 'Mona', '+966501111122');

INSERT INTO Customer VALUES (1100000013, 'yousef@gmail.com', 'Yousef', '+966501111123');

INSERT INTO Customer VALUES (1100000014, 'dlal@gmail.com', 'Dlal', '+966501111124');

INSERT INTO Customer VALUES (1100000015, 'khaled@gmail.com', 'Khaled', '+966501111125');

INSERT INTO Customer VALUES (1100000016, 'ayman@gmail.com', 'Ayman', '+966501111126');

INSERT INTO Customer VALUES (1100000017, 'shaikha@gmail.com', 'Shaikha', '+966501111127');

INSERT INTO Customer VALUES (1100000018, 'nadeer@gmail.com', 'Nadeer', '+966501111128');

INSERT INTO Customer VALUES (1100000019, 'hala@gmail.com', 'Hala', '+966501111129');

INSERT INTO Customer VALUES (1100000020, 'ibrahim@gmail.com', 'Ibrahim', '+966501111130');

INSERT INTO Customer_addresses (customer_national_id, city, street, buildingNo)
VALUES (1100000001, 'Riyadh', 'King Fahd Rd', 12);

INSERT INTO Customer_addresses VALUES (1100000001, 'Jeddah', 'Tahlia St', 44);

INSERT INTO Customer_addresses VALUES (1100000002, 'Medina', 'Qiba Rd', 7);

INSERT INTO Customer_addresses VALUES (1100000003, 'Dammam', 'Corniche Rd', 25);

INSERT INTO Customer_addresses VALUES (1100000003, 'Khobar', 'Prince Turki St', 18);

INSERT INTO Customer_addresses VALUES (1100000004, 'Riyadh', 'Olya St', 33);

INSERT INTO Customer_addresses VALUES (1100000005, 'Jeddah', 'Rawdah St', 14);

INSERT INTO Customer_addresses VALUES (1100000005, 'Makkah', 'Haram Rd', 8);

INSERT INTO Customer_addresses VALUES (1100000005, 'Taif', 'Shubra St', 10);

INSERT INTO Customer_addresses VALUES (1100000006, 'Khobar', 'Corniche Rd', 5);

INSERT INTO Customer_addresses VALUES (1100000007, 'Dammam', 'Airport Rd', 19);

INSERT INTO Customer_addresses VALUES (1100000007, 'Riyadh', 'Imam Saud Rd', 41);

INSERT INTO Customer_addresses VALUES (1100000008, 'Jeddah', 'Falasteen St', 22);

INSERT INTO Customer_addresses VALUES (1100000009, 'Makkah', 'Umm AlQura Rd', 9);

INSERT INTO Customer_addresses VALUES (1100000010, 'Riyadh', 'Takhassusi Rd', 3);

INSERT INTO Customer_addresses VALUES (1100000010, 'Jeddah', 'Andalus Rd', 27);

INSERT INTO Customer_addresses VALUES (1100000011, 'Madinah', 'Sultana Rd', 16);

INSERT INTO Customer_addresses VALUES (1100000012, 'Dammam', 'King Khalid St', 8);

INSERT INTO Customer_addresses VALUES (1100000012, 'Khobar', 'Seaside Rd', 2);

INSERT INTO Customer_addresses VALUES (1100000013, 'Riyadh', 'Anas Bin Malik Rd', 55);

INSERT INTO Customer_addresses VALUES (1100000014, 'Jeddah', 'Quraish Rd', 18);

INSERT INTO Customer_addresses VALUES (1100000015, 'Riyadh', 'Olaya St', 101);

INSERT INTO Customer_addresses VALUES (1100000015, 'Jeddah', 'Palestine St', 20);

INSERT INTO Customer_addresses VALUES (1100000016, 'Makkah', 'King Fahd Rd', 4);

INSERT INTO Customer_addresses VALUES (1100000017, 'Khobar', 'King Abdullah Rd', 11);

INSERT INTO Customer_addresses VALUES (1100000018, 'Dammam', 'Dhahran Rd', 9);

INSERT INTO Customer_addresses VALUES (1100000019, 'Jeddah', 'Prince Majid St', 14);

INSERT INTO Customer_addresses VALUES (1100000019, 'Madinah', 'Airport Rd', 2);

INSERT INTO Customer_addresses VALUES (1100000020, 'Riyadh', 'King Khalid Rd', 88);

INSERT INTO Bike VALUES (1001,'Honda','CBR500',2020,'Sport','Red','A',80,1,NULL,1,'A',1,NULL);

INSERT INTO Bike VALUES (1002,'Yamaha','MT07',2021,'Naked','Blue','A',90,1,NULL,1,'A',2,NULL);

INSERT INTO Bike VALUES (1003,'Kawasaki','Ninja400',2019,'Sport','Green','A',75,1,NULL,1,'A',3,NULL);

INSERT INTO Bike VALUES (1004,'Suzuki','GSX250',2022,'Sport','Black','A',60,1,NULL,1,'A',4,NULL);

INSERT INTO Bike VALUES (1005,'TVS','Apache310',2020,'Sport','White','A',55,1,NULL,1,'A',5,NULL);

INSERT INTO Bike VALUES (1006,'Honda','Rebel500',2021,'Cruiser','Gray','A',85,1,NULL,1,'B',1,NULL);

INSERT INTO Bike VALUES (1007,'Yamaha','R3',2018,'Sport','Blue','A',70,1,NULL,1,'B',2,NULL);

INSERT INTO Bike VALUES (1008,'Kawasaki','Z650',2022,'Naked','Black','A',95,1,NULL,1,'B',3,NULL);

INSERT INTO Bike VALUES (1009,'Honda','CB300R',2019,'Naked','Red','A',65,1,NULL,1,'B',4,NULL);

INSERT INTO Bike VALUES (1010,'Suzuki','VStrom650',2021,'Touring','Yellow','A',120,1,NULL,1,'B',5,NULL);

INSERT INTO Bike VALUES (1011,'Honda','CB500X',2020,'Touring','Red','A',110,2,NULL,2,'A',1,NULL);

INSERT INTO Bike VALUES (1012,'Yamaha','Tracer700',2021,'Touring','Blue','A',130,2,NULL,2,'A',2,NULL);

INSERT INTO Bike VALUES (1013,'Kawasaki','Versys300',2018,'Touring','Black','A',75,2,NULL,2,'A',3,NULL);

INSERT INTO Bike VALUES (1014,'Honda','PCX150',2022,'Scooter','White','A',40,2,NULL,2,'B',1,NULL);

INSERT INTO Bike VALUES (1015,'Yamaha','NMax155',2021,'Scooter','Gray','A',45,2,NULL,2,'B',2,NULL);

INSERT INTO Bike VALUES (1016,'Suzuki','Burgman400',2020,'Scooter','Black','A',70,2,NULL,2,'B',3,NULL);

INSERT INTO Bike VALUES (1017,'Kawasaki','Z400',2021,'Naked','Green','A',85,2,NULL,2,'C',1,NULL);

INSERT INTO Bike VALUES (1018,'Honda','CRF250L',2019,'Offroad','Red','A',60,2,NULL,2,'C',2,NULL);

INSERT INTO Bike VALUES (1019,'Honda','CRF150',2020,'Offroad','Red','A',50,3,NULL,3,'A',1,NULL);

INSERT INTO Bike VALUES (1020,'Yamaha','WR155',2021,'Offroad','Blue','A',55,3,NULL,3,'A',2,NULL);

INSERT INTO Bike VALUES (1021,'Suzuki','DRZ400',2018,'Offroad','Yellow','A',75,3,NULL,3,'A',3,NULL);

INSERT INTO Bike VALUES (1022,'Honda','CBR250',2019,'Sport','Black','A',65,3,NULL,3,'B',1,NULL);

INSERT INTO Bike VALUES (1023,'Yamaha','XSR155',2022,'Retro','White','A',85,3,NULL,3,'B',2,NULL);

INSERT INTO Bike VALUES (1024,'Kawasaki','KLX230',2020,'Offroad','Green','A',60,3,NULL,3,'B',3,NULL);

INSERT INTO Bike VALUES (1025,'Honda','Forza350',2021,'Scooter','Blue','A',95,4,NULL,4,'A',1,NULL);

INSERT INTO Bike VALUES (1026,'Yamaha','R15',2020,'Sport','Blue','A',50,4,NULL,4,'A',2,NULL);

INSERT INTO Bike VALUES (1027,'Honda','CB650R',2021,'Naked','Red','A',140,4,NULL,4,'B',1,NULL);

INSERT INTO Bike VALUES (1028,'Suzuki','GSX750',2019,'Sport','Black','A',150,4,NULL,4,'B',2,NULL);

INSERT INTO Bike VALUES (1029,'Honda','ADV150',2020,'Scooter','Black','A',55,5,NULL,5,'A',1,NULL);

INSERT INTO Bike VALUES (1030,'Yamaha','Aerox155',2021,'Scooter','Yellow','A',60,5,NULL,5,'A',2,NULL);

INSERT INTO Bike VALUES (1031,'Honda','Rebel300',2020,'Cruiser','Black','A',NULL,NULL,1100000001,3,'C',1,250);

INSERT INTO Bike VALUES (1032,'Yamaha','R25',2019,'Sport','Blue','A',NULL,NULL,1100000002,1,'C',6,300);

INSERT INTO Bike VALUES (1033,'Suzuki','Gixxer150',2021,'Sport','Red','A',NULL,NULL,1100000003,5,'A',3,180);

INSERT INTO Bike VALUES (1034,'Kawasaki','Z125',2018,'Naked','Green','M',NULL,NULL,1100000004,2,'D',4,200);

INSERT INTO Bike VALUES (1035,'Honda','Dio110',2022,'Scooter','White','A',NULL,NULL,1100000005,4,'C',2,150);

INSERT INTO Bike VALUES (1036,'Yamaha','Bolt950',2017,'Cruiser','Gray','A',NULL,NULL,1100000006,3,'D',1,350);

INSERT INTO Bike VALUES (1037,'Honda','CB125F',2020,'Standard','Black','A',NULL,NULL,1100000007,1,'D',3,190);

INSERT INTO Bike VALUES (1038,'Suzuki','Hayate125',2018,'Standard','Blue','C',NULL,NULL,1100000008,5,'B',6,160);

INSERT INTO Bike VALUES (1039,'Kawasaki','W175',2023,'Retro','Brown','A',NULL,NULL,1100000009,2,'C',5,320);

INSERT INTO Bike VALUES (1040,'Honda','Monkey125',2021,'Mini','Yellow','A',NULL,NULL,1100000010,4,'D',3,280);

INSERT INTO Bike VALUES (1041,'Yamaha','FZ150',2020,'Naked','Red','A',NULL,NULL,1100000011,3,'C',4,260);

INSERT INTO Bike VALUES (1042,'Honda','CB500F',2019,'Naked','Black','A',NULL,NULL,1100000012,1,'E',1,400);

INSERT INTO Bike VALUES (1043,'Suzuki','Access125',2022,'Scooter','Silver','A',NULL,NULL,1100000013,5,'D',2,170);

INSERT INTO Bike VALUES (1044,'Kawasaki','KLX140',2018,'Offroad','Green','A',NULL,NULL,1100000014,2,'A',7,240);

INSERT INTO Bike VALUES (1045,'Honda','Forza125',2020,'Scooter','Blue','A',NULL,NULL,1100000015,4,'E',5,300);

INSERT INTO Bike VALUES (1046,'Yamaha','XSR900',2021,'Retro','Black','A',NULL,NULL,1100000016,3,'E',3,450);

INSERT INTO Bike VALUES (1047,'Honda','Wave110',2019,'Scooter','White','A',NULL,NULL,1100000017,1,'F',2,140);

INSERT INTO Bike VALUES (1048,'Suzuki','GSX150',2020,'Sport','Blue','A',NULL,NULL,1100000018,2,'B',9,230);

INSERT INTO Bike VALUES (1049,'Kawasaki','Z900',2019,'Naked','Black','A',NULL,NULL,1100000019,5,'C',4,600);

INSERT INTO Bike VALUES (1050,'Honda','CRF300L',2022,'Offroad','Red','A',NULL,NULL,1100000020,4,'C',6,350);

INSERT INTO Rent VALUES (DATE '2025-01-01', DATE '2025-01-05',
(SELECT price_per_day * (DATE '2025-01-05' - DATE '2025-01-01') FROM Bike WHERE serial_no = 1001),
'returned', 1001, 1100000001);

INSERT INTO Rent VALUES (DATE '2025-02-01', DATE '2025-02-05',
(SELECT price_per_day * (DATE '2025-02-05' - DATE '2025-02-01') FROM Bike WHERE serial_no = 1001),
'returned', 1001, 1100000002);

INSERT INTO Rent VALUES (DATE '2025-03-01', DATE '2025-03-05',
(SELECT price_per_day * (DATE '2025-03-05' - DATE '2025-03-01') FROM Bike WHERE serial_no = 1001),
'returned', 1001, 1100000003);

INSERT INTO Rent VALUES (DATE '2025-04-01', DATE '2025-04-05',
(SELECT price_per_day * (DATE '2025-04-05' - DATE '2025-04-01') FROM Bike WHERE serial_no = 1001),
'returned', 1001, 1100000004);

INSERT INTO Rent VALUES (DATE '2025-05-01', DATE '2025-05-05',
(SELECT price_per_day * (DATE '2025-05-05' - DATE '2025-05-01') FROM Bike WHERE serial_no = 1001),
'not returned', 1001, 1100000005);

INSERT INTO Rent VALUES (DATE '2025-05-06', DATE '2025-05-12',
(SELECT price_per_day * (DATE '2025-05-12' - DATE '2025-05-06') FROM Bike WHERE serial_no = 1001),
'not returned', 1001, 1100000005);

INSERT INTO Rent VALUES (DATE '2025-01-06', DATE '2025-01-10',
(SELECT price_per_day * (DATE '2025-01-10' - DATE '2025-01-06') FROM Bike WHERE serial_no = 1002),
'returned', 1002, 1100000006);

INSERT INTO Rent VALUES (DATE '2025-01-02', DATE '2025-01-06',
(SELECT price_per_day * (DATE '2025-01-06' - DATE '2025-01-02') FROM Bike WHERE serial_no = 1003),
'returned', 1003, 1100000011);

INSERT INTO Rent VALUES (DATE '2025-02-02', DATE '2025-02-06',
(SELECT price_per_day * (DATE '2025-02-06' - DATE '2025-02-02') FROM Bike WHERE serial_no = 1003),
'returned', 1003, 1100000012);

INSERT INTO Rent VALUES (DATE '2025-03-02', DATE '2025-03-06',
(SELECT price_per_day * (DATE '2025-03-06' - DATE '2025-03-02') FROM Bike WHERE serial_no = 1003),
'returned', 1003, 1100000013);

INSERT INTO Rent VALUES (DATE '2025-01-04', DATE '2025-01-08',
(SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04') FROM Bike WHERE serial_no = 1005),
'returned', 1005, 1100000001);

INSERT INTO Rent VALUES (DATE '2025-02-04', DATE '2025-02-08',
(SELECT price_per_day * (DATE '2025-02-08' - DATE '2025-02-04') FROM Bike WHERE serial_no = 1005),
'returned', 1005, 1100000002);

INSERT INTO Rent VALUES (DATE '2025-03-04', DATE '2025-03-08',
(SELECT price_per_day * (DATE '2025-03-08' - DATE '2025-03-04') FROM Bike WHERE serial_no = 1005),
'returned', 1005, 1100000003);

INSERT INTO Rent VALUES (DATE '2025-04-04', DATE '2025-04-08',
(SELECT price_per_day * (DATE '2025-04-08' - DATE '2025-04-04') FROM Bike WHERE serial_no = 1005),
'returned', 1005, 1100000004);

INSERT INTO Rent VALUES (DATE '2025-05-04', DATE '2025-05-08',
(SELECT price_per_day * (DATE '2025-05-08' - DATE '2025-05-04') FROM Bike WHERE serial_no = 1005),
'not returned', 1005, 1100000005);

INSERT INTO Rent VALUES (DATE '2025-01-01', DATE '2025-01-06',
(SELECT price_per_day * (DATE '2025-01-06' - DATE '2025-01-01') FROM Bike WHERE serial_no = 1006),
'returned', 1006, 1100000006);

INSERT INTO Rent VALUES (DATE '2025-02-01', DATE '2025-02-06',
(SELECT price_per_day * (DATE '2025-02-06' - DATE '2025-02-01') FROM Bike WHERE serial_no = 1006),
'returned', 1006, 1100000007);

INSERT INTO Rent VALUES (DATE '2025-03-01', DATE '2025-03-06',
(SELECT price_per_day * (DATE '2025-03-06' - DATE '2025-03-01') FROM Bike WHERE serial_no = 1006),
'returned', 1006, 1100000008);

INSERT INTO Rent VALUES (DATE '2025-01-02', DATE '2025-01-07',
(SELECT price_per_day * (DATE '2025-01-07' - DATE '2025-01-02') FROM Bike WHERE serial_no = 1007),
'returned', 1007, 1100000011);

INSERT INTO Rent VALUES (DATE '2025-02-02', DATE '2025-02-07',
(SELECT price_per_day * (DATE '2025-02-07' - DATE '2025-02-02') FROM Bike WHERE serial_no = 1007),
'returned', 1007, 1100000012);

INSERT INTO Rent VALUES (DATE '2025-03-02', DATE '2025-03-07',
(SELECT price_per_day * (DATE '2025-03-07' - DATE '2025-03-02') FROM Bike WHERE serial_no = 1007),
'returned', 1007, 1100000013);

INSERT INTO Rent VALUES (DATE '2025-01-03', DATE '2025-01-07',
(SELECT price_per_day * (DATE '2025-01-07' - DATE '2025-01-03') FROM Bike WHERE serial_no = 1008),
'returned', 1008, 1100000016);

INSERT INTO Rent VALUES (DATE '2025-02-03', DATE '2025-02-07',
(SELECT price_per_day * (DATE '2025-02-07' - DATE '2025-02-03') FROM Bike WHERE serial_no = 1008),
'returned', 1008, 1100000017);

INSERT INTO Rent VALUES (DATE '2025-03-03', DATE '2025-03-07',
(SELECT price_per_day * (DATE '2025-03-07' - DATE '2025-03-03') FROM Bike WHERE serial_no = 1008),
'returned', 1008, 1100000018);

INSERT INTO Rent VALUES (DATE '2025-04-03', DATE '2025-04-07',
(SELECT price_per_day * (DATE '2025-04-07' - DATE '2025-04-03') FROM Bike WHERE serial_no = 1008),
'returned', 1008, 1100000019);

INSERT INTO Rent VALUES (DATE '2025-05-03', DATE '2025-05-07',
(SELECT price_per_day * (DATE '2025-05-07' - DATE '2025-05-03') FROM Bike WHERE serial_no = 1008),
'not returned', 1008, 1100000020);

INSERT INTO Rent VALUES (DATE '2025-01-04', DATE '2025-01-08',
(SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04') FROM Bike WHERE serial_no = 1009),
'returned', 1009, 1100000001);

INSERT INTO Rent VALUES (
    DATE '2025-01-04',
    DATE '2025-01-08',
    (SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04')
     FROM Bike WHERE serial_no = 1010),
    'returned',
    1010,
    1100000002
);

INSERT INTO Rent VALUES (
    DATE '2025-01-04',
    DATE '2025-01-08',
    (SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04')
     FROM Bike WHERE serial_no = 1011),
    'returned',
    1011,
    1100000003
);

INSERT INTO Rent VALUES (
    DATE '2025-01-04',
    DATE '2025-01-08',
    (SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04')
     FROM Bike WHERE serial_no = 1012),
    'returned',
    1012,
    1100000004
);

INSERT INTO Rent VALUES (
    DATE '2025-01-04',
    DATE '2025-01-08',
    (SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04')
     FROM Bike WHERE serial_no = 1013),
    'returned',
    1013,
    1100000005
);

INSERT INTO Rent VALUES (
    DATE '2025-01-04',
    DATE '2025-01-08',
    (SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04')
     FROM Bike WHERE serial_no = 1014),
    'returned',
    1014,
    1100000006
);

INSERT INTO Rent VALUES (
    DATE '2025-01-04',
    DATE '2025-01-08',
    (SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04')
     FROM Bike WHERE serial_no = 1015),
    'returned',
    1015,
    1100000007
);

INSERT INTO Rent VALUES (
    DATE '2025-01-04',
    DATE '2025-01-08',
    (SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04')
     FROM Bike WHERE serial_no = 1016),
    'returned',
    1016,
    1100000008
);

INSERT INTO Rent VALUES (
    DATE '2025-01-04',
    DATE '2025-01-08',
    (SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04')
     FROM Bike WHERE serial_no = 1017),
    'returned',
    1017,
    1100000009
);

INSERT INTO Rent VALUES (
    DATE '2025-01-04',
    DATE '2025-01-08',
    (SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04')
     FROM Bike WHERE serial_no = 1018),
    'returned',
    1018,
    1100000010
);

INSERT INTO Rent VALUES (
    DATE '2025-01-04',
    DATE '2025-01-08',
    (SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04')
     FROM Bike WHERE serial_no = 1019),
    'returned',
    1019,
    1100000011
);

INSERT INTO Rent VALUES (
    DATE '2025-01-04',
    DATE '2025-01-08',
    (SELECT price_per_day * (DATE '2025-01-08' - DATE '2025-01-04')
     FROM Bike WHERE serial_no = 1020),
    'returned',
    1020,
    1100000012
);






SELECT B.Branch_ID AS "Branch ID", B.serial_no AS "Bike Serial Number", B.brand, B.model, B.type AS "Bike Type", B.price_per_day AS "Rent Price per Day"
FROM Bike B
WHERE B.BRANCH_ID IS NOT NULL AND B.serial_no NOT IN (
      SELECT R.bike_serial_no 
      FROM Rent R
      WHERE R.end_date >= TO_DATE('Start Date', 'YYYY-MM-DD')
        AND R.start_date <= TO_DATE('End Date', 'YYYY-MM-DD')
  )
ORDER BY Branch_ID ASC, price_per_day DESC;



SELECT Br.branch_id AS "Branch ID", Br.name AS "Branch Name", SUM(R.total_price) AS total_revenue
FROM Branch Br
JOIN Bike B ON Br.branch_id = B.branch_id
JOIN Rent R ON B.serial_no = R.bike_serial_no
WHERE R.start_date BETWEEN TO_DATE('Start Date', 'YYYY-MM-DD') 
AND TO_DATE('End Date', 'YYYY-MM-DD')
GROUP BY Br.branch_id, Br.name
ORDER BY total_revenue DESC;



SELECT C.national_id AS "National ID", C.name AS "Customer Name", COUNT(R.bike_serial_no) AS rental_count, SUM(R.total_price) AS total_spent
FROM Customer C
JOIN Rent R ON C.national_id = R.customer_national_id
WHERE R.start_date BETWEEN TO_DATE('Start Date', 'YYYY-MM-DD') 
AND TO_DATE('End Date', 'YYYY-MM-DD')
GROUP BY C.national_id, C.name
ORDER BY rental_count DESC, total_spent DESC;


SELECT Br.branch_id, Br.name, Br.parking_slotsNo AS total_slots,
       COUNT(B.serial_no) AS occupied_slots,
       (Br.parking_slotsNo - COUNT(B.serial_no)) AS free_slots
FROM Branch Br
JOIN Bike B ON Br.branch_id = B.branch_parked_at_id
WHERE Br.branch_id = [Branch ID] --Remove Brackets when used
GROUP BY Br.branch_id, Br.name, Br.parking_slotsNo;



SELECT B.brand, B.model, COUNT(R.bike_serial_no) AS times_rented
FROM Bike B
JOIN Rent R ON B.serial_no = R.bike_serial_no
WHERE R.start_date BETWEEN TO_DATE('Start Date', 'YYYY-MM-DD') AND TO_DATE('End Date', 'YYYY-MM-DD')
GROUP BY B.brand, B.model
ORDER BY times_rented DESC;



SELECT B.serial_no AS "Bike Serial Number", B.brand, B.model, COUNT(R.bike_serial_no) AS rental_count
FROM Bike B
JOIN Rent R ON B.serial_no = R.bike_serial_no
WHERE B.branch_id = [Branch ID] --Remove Brackets when used
  AND R.start_date BETWEEN TO_DATE('Start Date', 'YYYY-MM-DD') AND TO_DATE('End Date', 'YYYY-MM-DD')
GROUP BY B.serial_no, B.brand, B.model
HAVING COUNT(R.bike_serial_no) > (
    SELECT AVG(bike_count)
    FROM (
        SELECT COUNT(R2.bike_serial_no) AS bike_count
        FROM Bike B2
        JOIN Rent R2 ON B2.serial_no = R2.bike_serial_no
        WHERE B2.branch_id = [Branch ID] --Remove Brackets when used
          AND R2.start_date BETWEEN TO_DATE('Start Date', 'YYYY-MM-DD') AND TO_DATE('End Date', 'YYYY-MM-DD')
        GROUP BY B2.serial_no
    )
)
ORDER BY rental_count DESC;


