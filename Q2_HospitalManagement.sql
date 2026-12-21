
-- Q2: Hospital Management System
-- Student Name: Sandhya

CREATE TABLE sandhya_Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE sandhya_Doctor (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100),
    Phone VARCHAR(20),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
        REFERENCES sandhya_Department(DepartmentID)
);

CREATE TABLE sandhya_DoctorSpecialty (
    SpecialtyID INT PRIMARY KEY,
    DoctorID INT,
    SpecialtyName VARCHAR(100),
    FOREIGN KEY (DoctorID)
        REFERENCES sandhya_Doctor(DoctorID)
);

CREATE TABLE sandhya_Patient (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100),
    DateOfBirth DATE,
    Gender VARCHAR(20),
    Phone VARCHAR(20),
    Address VARCHAR(200)
);

CREATE TABLE sandhya_Nurse (
    NurseID INT PRIMARY KEY,
    NurseName VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE sandhya_Room (
    RoomID INT PRIMARY KEY,
    RoomNumber VARCHAR(20),
    WardName VARCHAR(100),
    RoomType VARCHAR(50)
);

CREATE TABLE sandhya_Admission (
    AdmissionID INT PRIMARY KEY,
    PatientID INT,
    RoomID INT,
    AdmissionDate DATE,
    DischargeDate DATE,
    FOREIGN KEY (PatientID)
        REFERENCES sandhya_Patient(PatientID),
    FOREIGN KEY (RoomID)
        REFERENCES sandhya_Room(RoomID)
);

CREATE TABLE sandhya_Appointment (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATETIME,
    Status VARCHAR(30),
    FOREIGN KEY (PatientID)
        REFERENCES sandhya_Patient(PatientID),
    FOREIGN KEY (DoctorID)
        REFERENCES sandhya_Doctor(DoctorID)
);

CREATE TABLE sandhya_Treatment (
    TreatmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    TreatmentDate DATE,
    Diagnosis VARCHAR(200),
    FOREIGN KEY (PatientID)
        REFERENCES sandhya_Patient(PatientID),
    FOREIGN KEY (DoctorID)
        REFERENCES sandhya_Doctor(DoctorID)
);

CREATE TABLE sandhya_Prescription (
    PrescriptionID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    PrescriptionDate DATE,
    FOREIGN KEY (PatientID)
        REFERENCES sandhya_Patient(PatientID),
    FOREIGN KEY (DoctorID)
        REFERENCES sandhya_Doctor(DoctorID)
);

CREATE TABLE sandhya_Medicine (
    MedicineID INT PRIMARY KEY,
    MedicineName VARCHAR(100),
    Price DECIMAL(10,2)
);

CREATE TABLE sandhya_PrescriptionMedicine (
    PrescriptionMedicineID INT PRIMARY KEY,
    PrescriptionID INT,
    MedicineID INT,
    Dosage VARCHAR(100),
    Quantity INT,
    FOREIGN KEY (PrescriptionID)
        REFERENCES sandhya_Prescription(PrescriptionID),
    FOREIGN KEY (MedicineID)
        REFERENCES sandhya_Medicine(MedicineID)
);

CREATE TABLE sandhya_LabTest (
    LabTestID INT PRIMARY KEY,
    TestName VARCHAR(100),
    TestPrice DECIMAL(10,2)
);

CREATE TABLE sandhya_PatientLabTest (
    PatientLabTestID INT PRIMARY KEY,
    PatientID INT,
    LabTestID INT,
    TestDate DATE,
    Result VARCHAR(200),
    FOREIGN KEY (PatientID)
        REFERENCES sandhya_Patient(PatientID),
    FOREIGN KEY (LabTestID)
        REFERENCES sandhya_LabTest(LabTestID)
);

CREATE TABLE sandhya_Bill (
    BillID INT PRIMARY KEY,
    PatientID INT,
    TotalAmount DECIMAL(10,2),
    BillDate DATE,
    PaymentStatus VARCHAR(30),
    FOREIGN KEY (PatientID)
        REFERENCES sandhya_Patient(PatientID)
);

CREATE TABLE sandhya_AdmissionNurse (
    AdmissionNurseID INT PRIMARY KEY,
    AdmissionID INT,
    NurseID INT,
    FOREIGN KEY (AdmissionID)
        REFERENCES sandhya_Admission(AdmissionID),
    FOREIGN KEY (NurseID)
        REFERENCES sandhya_Nurse(NurseID)
);
