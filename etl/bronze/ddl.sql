------- Date Definition Language--------
/*
Creating the tables
Dimensiions and Fact Tables
*/
--BridgeEncounterAdditionalServices : 
IF OBJECT_ID('bronze.BridgeEncounterAdditionalServices', 'U') IS NOT NULL
    DROP TABLE bronze.BridgeEncounterAdditionalServices;
GO
CREATE TABLE bronze.BridgeEncounterAdditionalServices
(
    Encounter_ID VARCHAR(100),
    AdditionalServiceID VARCHAR(100)
);
GO
Select * from bronze.BridgeEncounterAdditionalServices ;

GO

--BridgeEncounterDoctor
DROP TABLE IF EXISTS bronze.BridgeEncounterDoctor;
GO

CREATE TABLE bronze.BridgeEncounterDoctor
(
    Encounter_ID VARCHAR(100),
    Doctor_ID VARCHAR(100)
);
GO
Select * from bronze.BridgeEncounterDoctor ; 

--Addtional Services 
DROP TABLE IF EXISTS bronze.AdditionalService;
GO
CREATE TABLE bronze.AdditionalService
(
    AdditionalServiceID VARCHAR(100),
    ServiceName VARCHAR(255)
);
GO
Select * from bronze.AdditionalService ; 

GO 
--Dimension : Allergy 
IF OBJECT_ID('bronze.DimAllergy', 'U') IS NOT NULL
    DROP TABLE bronze.DimAllergy;
GO
CREATE TABLE bronze.DimAllergy
(
    AllergyID VARCHAR(100),
    AllergyName VARCHAR(255)
);
GO
Select * from bronze.DimAllergy

--Dimension : DimChronicDisease
IF OBJECT_ID('bronze.DimChronicDisease', 'U') IS NOT NULL
    DROP TABLE bronze.DimChronicDisease;
GO
CREATE TABLE bronze.DimChronicDisease
(
    ChronicDiseaseID VARCHAR(100),
    ChronicDiseaseName VARCHAR(255)
);
GO
Select * from bronze.DimChronicDisease ; 


--Dimesion : DimDate
IF OBJECT_ID('bronze.DimDate', 'U') IS NOT NULL
    DROP TABLE bronze.DimDate;
GO
CREATE TABLE bronze.DimDate
(
    [Date] VARCHAR(100),
    DateKey VARCHAR(100),
    [Year] VARCHAR(100),
    [Month] VARCHAR(100),
    [Day] VARCHAR(100),
    [Quarter] VARCHAR(100),
    [Weekday] VARCHAR(100),
    Date_String VARCHAR(100)
);
GO
Select * from bronze.DimDate ; 


--Dimension : DimDisease 
IF OBJECT_ID('bronze.DimDisease', 'U') IS NOT NULL
    DROP TABLE bronze.DimDisease;
GO
CREATE TABLE bronze.DimDisease
(
    Disease_ID VARCHAR(100),
    [Admission_Diagnosis] VARCHAR(255),
    [Disease_Type] VARCHAR(255),
    [Disease_Severity] VARCHAR(100),
    [Medical_Unit] VARCHAR(255)
);
GO
SELECT * FROM bronze.DimDisease;


--Dimension : DimDoctor 
IF OBJECT_ID('bronze.DimDoctor', 'U') IS NOT NULL
    DROP TABLE bronze.DimDoctor;
GO

CREATE TABLE bronze.DimDoctor
(
    Doctor_ID VARCHAR(100),
    [Doctor Name] VARCHAR(255),
    [Doctor Surname] VARCHAR(255),
    [Doctor Title] VARCHAR(255),
    [Doctor Nationality] VARCHAR(255),
    [Medical Unit] VARCHAR(255),
    [Max Patient Count] VARCHAR(100)
);
GO
Select * from bronze.DimDoctor ;

--Dimension : DimInsurance
IF OBJECT_ID('bronze.DimInsurance', 'U') IS NOT NULL
    DROP TABLE bronze.DimInsurance;
GO

CREATE TABLE bronze.DimInsurance
(
    InsuranceKey VARCHAR(100),
    [Insurance Plan Name] VARCHAR(255),
    [Coverage Limit] VARCHAR(100),
    Deductible VARCHAR(100),
    [Excluded Treatments] VARCHAR(MAX),
    [Partial Coverage Treatments] VARCHAR(MAX)
);
GO
Select * from bronze.DimInsurance ;
Select [Coverage Limit] from bronze.DimInsurance  ;

--Dimension : DimPatient
IF OBJECT_ID('bronze.DimPatient', 'U') IS NOT NULL
    DROP TABLE bronze.DimPatient;
GO

CREATE TABLE bronze.DimPatient
(
    Patient_ID VARCHAR(100),
    [First Name] VARCHAR(255),
    [Last Name] VARCHAR(255),
    Gender VARCHAR(100),
    [Birth Date] VARCHAR(100),
    Height VARCHAR(100),
    Weight VARCHAR(100),
    [Marital Status] VARCHAR(100),
    Nationality VARCHAR(100),
    [Blood Type] VARCHAR(100)
);
GO
Select * from bronze.DimPatient ; 


-- Dimension : DimRoom 
IF OBJECT_ID('bronze.DimRoom', 'U') IS NOT NULL
    DROP TABLE bronze.DimRoom;
GO

CREATE TABLE bronze.DimRoom
(
    RoomKey VARCHAR(100),
    Care_Level VARCHAR(100),
    [Room Type] VARCHAR(255)
);
GO
Select * from bronze.DimRoom ; 

--Dimension : SpecialLabTest
IF OBJECT_ID('bronze.DimSpecialTest', 'U') IS NOT NULL
    DROP TABLE bronze.DimSpecialTest;
GO

CREATE TABLE bronze.DimSpecialTest
(
    Encounter_ID VARCHAR(100),
    Test_ID VARCHAR(100),
    Test_Phase VARCHAR(100),
    Test_Name VARCHAR(255),
    Test_Result VARCHAR(100)
);
GO
Select * from bronze.DimSpecialTest ;

--Dimension : DimTreatment
IF OBJECT_ID('bronze.DimTreatment', 'U') IS NOT NULL
    DROP TABLE bronze.DimTreatment;
GO

CREATE TABLE bronze.DimTreatment
(
    Encounter_ID VARCHAR(100),
    Treatment_ID VARCHAR(100),
    Treatment_Type VARCHAR(100),
    Treatment_Name VARCHAR(255),
    Follow_Up VARCHAR(100),
    Complications VARCHAR(100),
    Drug_Boxes_Used VARCHAR(100),
    Therapy_Sessions VARCHAR(100)
);
GO
Select * from  bronze.DimTreatment  ;

--Fact  : FactCost
IF OBJECT_ID('bronze.FactCost', 'U') IS NOT NULL
    DROP TABLE bronze.FactCost;
GO

CREATE TABLE bronze.FactCost
(
    Encounter_ID VARCHAR(100),
    CostType VARCHAR(100),
    CostAmount VARCHAR(100)
);
GO
Select * from bronze.FactCost ; 

--Fact : Encounter 
IF OBJECT_ID('bronze.FactEncounter', 'U') IS NOT NULL
    DROP TABLE bronze.FactEncounter;
GO

CREATE TABLE bronze.FactEncounter
(
    Encounter_ID VARCHAR(100),
    Patient_ID VARCHAR(100),
    Disease_ID VARCHAR(100),
    ResponsibleDoctorID VARCHAR(100),
    InsuranceKey VARCHAR(100),
    RoomKey VARCHAR(100),
    CheckinDate VARCHAR(100),
    CheckoutDate VARCHAR(100),
    CheckinDateKey VARCHAR(100),
    CheckoutDateKey VARCHAR(100),
    Patient_Severity_Score VARCHAR(100),
    RadiologyType VARCHAR(100),
    RadiologyProcedureCount VARCHAR(100),
    EndoscopyType VARCHAR(100),
    EndoscopyProcedureCount VARCHAR(100),
    CompanionPresent VARCHAR(100)
);
GO
Select * from bronze.FactEncounter;

--Fact : FactLabTests
IF OBJECT_ID('bronze.FactLabTests', 'U') IS NOT NULL
    DROP TABLE bronze.FactLabTests;
GO

CREATE TABLE bronze.FactLabTests
(
    Encounter_ID VARCHAR(100),
    Patient_ID VARCHAR(100),
    Phase VARCHAR(100),
    LabType VARCHAR(100),
    TestName VARCHAR(255),
    TestValue VARCHAR(100)
);
GO
Select * from bronze.FactLabTests ; 

--Fact : FactSpecialTests
IF OBJECT_ID('bronze.FactSpecialTests', 'U') IS NOT NULL
    DROP TABLE bronze.FactSpecialTests;
GO

CREATE TABLE bronze.FactSpecialTests
(
    SpecialTest_ID VARCHAR(100),
    Encounter_ID VARCHAR(100),
    Test_Phase VARCHAR(100),
    Test_Name VARCHAR(255),
    Test_Result VARCHAR(100)
);
GO
Select * from bronze.FactSpecialTests ; 

--Fact : factTreatment
IF OBJECT_ID('bronze.FactTreatment', 'U') IS NOT NULL
    DROP TABLE bronze.FactTreatment;
GO

CREATE TABLE bronze.FactTreatment
(
    Encounter_ID VARCHAR(100),
    Treatment_ID VARCHAR(100),
    Treatment_Type VARCHAR(100),
    Treatment_Name VARCHAR(255),
    Follow_Up VARCHAR(100),
    Complications VARCHAR(100),
    Drug_Boxes_Used VARCHAR(100),
    Therapy_Sessions VARCHAR(100),
    Drug_Cost VARCHAR(100),
    Surgery_Cost VARCHAR(100),
    Post_Surgery_Care_Cost VARCHAR(100),
    Education_Rehab_Cost VARCHAR(100),
    Hospital_Drug_Quantity VARCHAR(100),
    Discharge_Drug_Quantity VARCHAR(100),
    Total_Drug_Quantity VARCHAR(100)
);
GO
Select * from bronze.FactTreatment ; 


--Fact : FactTreatmentCost
IF OBJECT_ID('bronze.FactTreatmentCost', 'U') IS NOT NULL
    DROP TABLE bronze.FactTreatmentCost;
GO

CREATE TABLE bronze.FactTreatmentCost
(
    Encounter_ID VARCHAR(100),
    Treatment_ID VARCHAR(100),
    Drug_Cost VARCHAR(100),
    Surgery_Cost VARCHAR(100),
    Post_Surgery_Care_Cost VARCHAR(100),
    Education_Rehab_Cost VARCHAR(100),
    Hospital_Drug_Quantity VARCHAR(100),
    Discharge_Drug_Quantity VARCHAR(100),
    Total_Drug_Quantity VARCHAR(100)
);
GO
Select * from bronze.FactTreatmentCost ; 

--Fact : factVitals
IF OBJECT_ID('bronze.FactVitals', 'U') IS NOT NULL
    DROP TABLE bronze.FactVitals;
GO

CREATE TABLE bronze.FactVitals
(
    Encounter_ID VARCHAR(100),
    Patient_ID VARCHAR(100),
    Phase VARCHAR(100),
    HeartRate VARCHAR(100),
    Temperature VARCHAR(100),
    SystolicBP VARCHAR(100),
    DiastolicBP VARCHAR(100),
    RespRate VARCHAR(100),
    O2Sat VARCHAR(100)
);
GO
Select * from bronze.factVitals ; 

--Fact : Patient_AdditionalServices 
IF OBJECT_ID('bronze.Patient_AdditionalService', 'U') IS NOT NULL
    DROP TABLE bronze.Patient_AdditionalService;
GO

CREATE TABLE bronze.Patient_AdditionalService
(
    Encounter_ID VARCHAR(100),
    AdditionalServiceID VARCHAR(100)
);
GO
SELECT * FROM bronze.Patient_AdditionalService ; 

--Fact : Patient_Allergy
IF OBJECT_ID('bronze.Patient_Allergy', 'U') IS NOT NULL
    DROP TABLE bronze.Patient_Allergy;
GO

CREATE TABLE bronze.Patient_Allergy
(
    Patient_ID VARCHAR(100),
    AllergyID VARCHAR(100)
);
GO
SELECT * FROM bronze.Patient_Allergy ; 

--Fact : Patient_ChronicDisease
IF OBJECT_ID('bronze.Patient_ChronicDisease', 'U') IS NOT NULL
    DROP TABLE bronze.Patient_ChronicDisease;
GO

CREATE TABLE bronze.Patient_ChronicDisease
(
    Patient_ID VARCHAR(100),
    ChronicDiseaseID VARCHAR(100)
);
GO
SELECT * FROM bronze.Patient_ChronicDisease ;





