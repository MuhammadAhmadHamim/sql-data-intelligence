-- CASE STUDY — FastCabs Database Normalization to 3NF

/*
Problems in UNF:
-> Client details are repeated across multiple jobs.
-> Driver details are repeated across multiple jobs.
-> Client address depends on Client_ID.
-> Driver name and Taxi_ID depend on Driver_ID.
-> Repeated data causes insertion, update and deletion anomalies.
*/

-- UNF (Unnormalized Form)

CREATE TABLE FastCabs_UNF(
    JobID INT,
    ClientID VARCHAR(5),
    JobPickUpAddress VARCHAR(50),

    DriverID VARCHAR(5),
    JobDateTime DATETIME,

    DriverName VARCHAR(30),
    TaxiID VARCHAR(5),

    PRIMARY KEY(JobID)
);

-- 1NF
-- Rule:
-- Remove repeating groups and ensure atomic values.

CREATE TABLE FastCabs_1NF(
    JobID INT,
    ClientID VARCHAR(5),
    JobPickUpAddress VARCHAR(50),

    DriverID VARCHAR(5),
    JobDateTime DATETIME,

    DriverName VARCHAR(30),
    TaxiID VARCHAR(5),

    PRIMARY KEY(JobID)
);

-- 2NF
-- Rule:
-- Remove partial dependency.
-- JobID is a single-column primary key,
-- so there is no partial dependency to remove.

CREATE TABLE FastCabs_2NF(
    JobID INT PRIMARY KEY,
    ClientID VARCHAR(5),
    JobPickUpAddress VARCHAR(50),

    DriverID VARCHAR(5),
    JobDateTime DATETIME,

    DriverName VARCHAR(30),
    TaxiID VARCHAR(5)
);

-- 3NF
-- Rule:
-- Remove transitive dependencies by separating
-- client and driver information from job information.

CREATE TABLE Client(
    ClientID VARCHAR(5) PRIMARY KEY,
    JobPickUpAddress VARCHAR(50) NOT NULL
);

CREATE TABLE Driver(
    DriverID VARCHAR(5) PRIMARY KEY,
    DriverName VARCHAR(30) NOT NULL,
    TaxiID VARCHAR(5) NOT NULL,

    UNIQUE(TaxiID)
);

CREATE TABLE Job(
    JobID INT PRIMARY KEY,

    ClientID VARCHAR(5) NOT NULL,
    DriverID VARCHAR(5) NOT NULL,

    JobDateTime DATETIME NOT NULL,

    FOREIGN KEY(ClientID)
    REFERENCES Client(ClientID),

    FOREIGN KEY(DriverID)
    REFERENCES Driver(DriverID)
);