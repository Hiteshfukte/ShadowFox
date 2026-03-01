-- CUSTOMER
CREATE TABLE Customer (
    CustomerID INTEGER PRIMARY KEY,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    MobileNumber TEXT,
    Email TEXT UNIQUE NOT NULL,
    Address TEXT,
    DriverLicenseNumber TEXT UNIQUE NOT NULL
);

-- SALESPERSON
CREATE TABLE Salesperson (
    SalespersonID INTEGER PRIMARY KEY,
    FullName TEXT NOT NULL,
    Email TEXT UNIQUE NOT NULL,
    MobileNumber TEXT,
    AnnualSalary REAL CHECK (AnnualSalary > 0),
    CommissionRate REAL CHECK (CommissionRate > 0 AND CommissionRate < 10)
);

-- VEHICLE
CREATE TABLE Vehicle (
    VIN TEXT PRIMARY KEY,
    Make TEXT NOT NULL,
    Model TEXT NOT NULL,
    BuildYear INTEGER,
    Odometer INTEGER CHECK (Odometer >= 0),
    Colour TEXT,
    TransmissionType TEXT,
    ListedPrice REAL CHECK (ListedPrice > 0),
    VehicleStatus TEXT CHECK (VehicleStatus IN ('FOR_SALE','SOLD')),
    VehicleType TEXT CHECK (VehicleType IN ('NEW','PRE_OWNED')),
    PreviousOwnerName TEXT
);

-- SALE
CREATE TABLE Sale (
    SaleID INTEGER PRIMARY KEY,
    SaleDate TEXT NOT NULL,
    BasePrice REAL CHECK (BasePrice > 0),
    DiscountPrice REAL CHECK (DiscountPrice >= 0),
    FinalPrice REAL CHECK (FinalPrice > 0),
    SaleStatus TEXT CHECK (SaleStatus IN ('PENDING','COMPLETED')),
    CustomerID INTEGER NOT NULL,
    VIN TEXT UNIQUE NOT NULL,
    SalespersonID INTEGER NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (VIN) REFERENCES Vehicle(VIN),
    FOREIGN KEY (SalespersonID) REFERENCES Salesperson(SalespersonID)
);

-- TESTDRIVE
CREATE TABLE TestDrive (
    TestDriveID INTEGER PRIMARY KEY,
    TestDriveDate TEXT NOT NULL,
    TestDriveTime TEXT NOT NULL,
    Feedback TEXT,
    CustomerID INTEGER NOT NULL,
    VIN TEXT NOT NULL,
    SalespersonID INTEGER NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (VIN) REFERENCES Vehicle(VIN),
    FOREIGN KEY (SalespersonID) REFERENCES Salesperson(SalespersonID)
);

INSERT INTO Customer VALUES
(1,'Rahul','Sharma','9876543210','rahul@gmail.com','Pune','DL123');

INSERT INTO Salesperson VALUES
(1,'Amit Kulkarni','amit@bag.com','9123456780',600000,5.5);

INSERT INTO Vehicle VALUES
('VIN001','Hyundai','Creta',2022,0,'White','Automatic',1500000,'FOR_SALE','NEW',NULL);

INSERT INTO TestDrive VALUES
(1,'2024-09-10','11:30','Smooth drive',1,'VIN001',1);

INSERT INTO Sale VALUES
(1,'2024-09-10',1500000,50000,1450000,'COMPLETED',1,'VIN001',1);