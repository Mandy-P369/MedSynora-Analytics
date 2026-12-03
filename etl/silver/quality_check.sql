--Quality Check 
Select distinct ServiceName from bronze.AdditionalService;

Select column_name,data_type from INFORMATION_SCHEMA.columns where table_Schema= 'silver' and 
table_name = 'AdditionalService'; 

Select distinct ServiceName from bronze.AdditionalService;
SELECT
    AdditionalServiceID,
    ServiceName,
    CASE
        WHEN TRIM(ServiceName) IN
            ('Family Accommodation', 'Luxury Toiletries')
            THEN 'Accommodation & Support'

        WHEN TRIM(ServiceName) IN
            ('Gym Access', 'Massage Therapy', 'Spa Treatments')
            THEN 'Wellness & Fitness'

        WHEN TRIM(ServiceName) IN
            ('Interpreter Services', 'Personal Concierge', 'Pet Boarding')
            THEN 'Patient Support'

        WHEN TRIM(ServiceName) = 'Premium Entertainment'
            THEN 'Entertainment'

        WHEN TRIM(ServiceName) = 'Private Nurse'
            THEN 'Medical Care'

        ELSE 'Others'
    END AS AmenityCategory
FROM bronze.AdditionalService;

------------------------
SELECT
    ServiceName,
    LEN(ServiceName) AS LenValue,
    DATALENGTH(ServiceName) AS DataLength,
    ASCII(RIGHT(ServiceName, 1)) AS LastCharacterASCII
FROM bronze.AdditionalService;

-------------------------
SELECT
        AdditionalServiceID,
        ServiceName,
        TRIM(
            REPLACE(
                REPLACE(ServiceName, CHAR(13), ''),
                CHAR(10), ''
            )
        ) AS CleanServiceName
    FROM bronze.AdditionalService;
 

/*silver.DimAllergy*/
Select db_name() as currentDatabase ; 
SELECT
    s.name AS SchemaName,
    t.name AS TableName
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
WHERE s.name = 'silver';


Select * from bronze.BridgeEncounterAdditionalServices ;
drop table bronze.BridgeEncounterAdditionalService ; 
------------------------------------------------
/*
silver.BridgeEncounteDoctor
*/
Select * from bronze.BridgeEncounterDoctor ;

Select column_name,data_type from INFORMATION_SCHEMA.columns where TABLE_SCHEMA = 'bronze' 
and TABLE_NAME = 'BridgeEncounterDoctor';


Select column_name,data_type from INFORMATION_SCHEMA.columns where TABLE_SCHEMA = 'bronze' 
and TABLE_NAME = 'DimDoctor';


Select 
CAST(
	TRIM(
		REPLACE(
			REPLACE(bed.Doctor_ID, CHAR(13), ''),
			CHAR(10), ''
		)
	) AS INT
) AS Doctor_ID,
CAST(
	TRIM(
		REPLACE(
			REPLACE(dd.Doctor_ID, CHAR(13), ''),
			CHAR(10), ''
		)
	) AS INT
) AS Doctor_ID,
CAST(
	TRIM(
		REPLACE(
			REPLACE(dd.[Doctor Name], CHAR(13), ''),
			CHAR(10), ''
		)
	) AS INT
) AS Doctor_Name
from
bronze.BridgeEncounterDoctor bed
LEFT JOIN
bronze.DimDoctor dd
ON bed.Doctor_ID = dd.Doctor_ID;

Select * from bronze.DimDoctor ; 
Select * from bronze.DimDoctor WHERE Doctor_ID != TRIM(Doctor_ID);  

SELECT *
FROM bronze.BridgeEncounterDoctor AS BED
WHERE TRIM(BED.Doctor_ID) IN
(
    SELECT TRIM(Doctor_ID)
    FROM bronze.DimDoctor
);


IF OBJECT_ID('silver.BridgeEncounterDoctor', 'U') IS NOT NULL
    DROP TABLE silver.BridgeEncounterDoctor;
GO

CREATE TABLE silver.BridgeEncounterDoctor
(
    Encounter_ID INT,
    Doctor_ID INT,
	dwh_create_dt DATETIME2 DEFAULT GETDATE()
);
GO
Select * from silver.BridgeEncounterDoctor ;


Select column_name,data_type from INFORMATION_SCHEMA.columns where TABLE_SCHEMA = 'silver' and
table_name = 'DimDate';



Select column_name,data_type from INFORMATION_SCHEMA.columns where 
			table_schema = 'bronze' and table_name = 'DimDisease';



IF OBJECT_ID('silver.DimDisease', 'U') IS NOT NULL
    DROP TABLE silver.DimDisease;
GO

CREATE TABLE silver.DimDisease
(
    Disease_ID INT,
    [Admission Diagnosis] VARCHAR(255),
    [Disease Type] VARCHAR(255),
    [Disease Severity] VARCHAR(100),
    [Medical Unit] VARCHAR(255)
);
GO
Select * from silver.DimDisease;


Select * from bronze.DimDisease; 
---------------------------------------
Select 
	CAST(Disease_ID AS INT),
	[Admission Diagnosis],
	Disease_Type,
	CAST(Disease_Severity AS INT),
	Medical_Unit
from bronze.DimDisease ;


SELECT
Disease_Severity,
    TRY_CAST(
        TRIM(
            REPLACE(
                REPLACE(Disease_Severity, CHAR(13), ''),
                CHAR(10), ''
            )
        ) AS INT
    ) AS Disease_Severity
FROM 
bronze.DimDisease;

Select * from bronze.DimDisease ; 


/*silver.DimDisease*/
WITH DimDisease_CleanData AS
(
SELECT 
CAST(Disease_ID AS INT) AS Disease_ID,
[Admission Diagnosis],
Disease_Type,

TRY_CAST(
        TRIM(
            REPLACE(
                REPLACE(Disease_Severity, CHAR(13), ''),
                CHAR(10), ''
            )
        ) AS INT
    ) AS Disease_Severity,
Medical_Unit
FROM 
bronze.DimDisease
)
Select 
*,
Disease_Severity,
CASE
    WHEN TRY_CAST((Disease_Severity) AS INT) >= 0 AND TRY_CAST((Disease_Severity) AS INT) <= 20
        THEN 'Very Low'
    WHEN TRY_CAST((Disease_Severity) AS INT) >= 21 AND TRY_CAST((Disease_Severity) AS INT) <= 40
        THEN 'Low'
    WHEN TRY_CAST((Disease_Severity) AS INT) >= 41 AND TRY_CAST((Disease_Severity) AS INT) <= 60
        THEN 'Moderate'
    WHEN TRY_CAST((Disease_Severity) AS INT) >= 61 AND TRY_CAST((Disease_Severity) AS INT) <= 80
        THEN 'High'
    WHEN TRY_CAST((Disease_Severity) AS INT) >= 81 AND TRY_CAST((Disease_Severity) AS INT) <= 100
        THEN 'Very High'
    ELSE 'Unknown'
END AS Disease_Severity_Category
from DimDisease_CleanData ;


--------------------------------------------
--silver.DimInsurance 
Select * from bronze.DimInsurance ; 

Select 
column_name,
data_type
FROM 
INFORMATION_SCHEMA.columns where TABLE_SCHEMA = 'bronze' and table_name = 'DimInsurance' ; 

Select * from bronze.DimInsurance;

SELECT
    [Coverage Limit],
	CAST(FLOOR([Coverage Limit] + 0.5) AS DECIMAL(5,1))
FROM bronze.DimInsurance;

Select * from bronze.DimInsurance ; 

Select 
CAST(InsuranceKey AS INT) AS InsuranceKey,
TRIM([Insurance Plan Name]) AS [Insurance Plan Name],
[Coverage Limit],
CAST(ROUND([Coverage Limit], 2) AS DECIMAL(5,4)) AS Coverage_Limit,
TRIM(
    REPLACE(
        REPLACE(
            REPLACE(
                REPLACE([Excluded Treatments], '"', ''),
                '''', ''
            ),
            CHAR(13), ''
        ),
        CHAR(10), ''
    )
) AS Excluded_Treatment,
TRIM(
    REPLACE(
        REPLACE(
            REPLACE(
                REPLACE([Partial Coverage Treatments], '"', ''),
                '''', ''
            ),
            CHAR(13), ''
        ),
        CHAR(10), ''
    )
) AS Partial_Coverage_Treatments
FROM
bronze.DimInsurance ;



IF OBJECT_ID('silver.DimInsurance', 'U') IS NOT NULL
    DROP TABLE silver.DimInsurance;
GO

CREATE TABLE silver.DimInsurance
(
    InsuranceKey INT,
    [Insurance Plan Name] VARCHAR(255),
    Coverage_Limit DECIMAL(10,2),
    Excluded_Treatment VARCHAR(MAX),
    Partial_Coverage_Treatments VARCHAR(MAX)
);
GO

Select column_name,data_type from INFORMATION_SCHEMA.columns where TABLE_SCHEMA = 'silver' and
table_name = 'DimInsurance' ;


Select * from bronze.DimPatient;

WITH cte AS
(
    SELECT
        Patient_ID,
        LEFT(Patient_ID, PATINDEX('%[0-9]%', Patient_ID) - 1) AS Patient_Prefix,
		CONCAT([First Name],' ',[Last Name]) AS fullname,
		Gender,
		(GETDATE()-[Birth Date]) AS age,
		Height
    FROM bronze.DimPatient
)
SELECT distinct Patient_Prefix
FROM cte;

SELECT
    CONCAT(
        FLOOR(TRY_CAST(TRIM(Height) AS DECIMAL(10,2)) / 2.54 / 12),
        ''' ',
        ROUND(
            (TRY_CAST(TRIM(Height) AS DECIMAL(10,2)) / 2.54) % 12,
            0
        ),
        '"'
    ) AS Height_Feet_Inches
FROM bronze.DimPatient;



Select  top 10000 * from bronze.DimPatient;
SELECT DISTINCT
    YEAR(CAST([Birth Date] AS DATE)) AS Birth_Year
FROM bronze.DimPatient;



-------------------------------------
IF OBJECT_ID('silver.DimSpecialTest', 'U') IS NOT NULL
    DROP TABLE silver.DimSpecialTest;
GO
CREATE TABLE silver.DimSpecialTest
(
    Encounter_ID INT,
    Test_ID INT,
    Test_Phase VARCHAR(50),
    Test_Name VARCHAR(255),
    Test_Result DECIMAL(7,2)
);




Select count(*) from bronze.DimSpecialTest;


Select column_name,data_type from INFORMATION_SCHEMA.columns where TABLE_SCHEMA = 'bronze' and
table_name = 'DimSpecialTest';

SELECT 
    CAST(TRIM(REPLACE(Test_Result, CHAR(13), '')) AS NUMERIC(7,2)) AS Test_Result
FROM bronze.DimSpecialTest;



IF object_id('silver.DimTreatment','U') is not null
		drop table silver.DimTreatment;
create table silver.DImTreatment
(
Encounter_ID Int,
Treatment_ID Int,
Treatment_Type varchar(100),
Treatment_Name varchar(100),
Follow_Up varchar(100),
Complications varchar(100),
Drug_Boxes_Used int,
Therapy_Sessions int
)

IF object_id('silver.FactCost','U') is not null
		drop table silver.FactCost;
CREATE TABLE silver.FactCost
(
    Encounter_ID INT,
    CostType VARCHAR(100),
    CostAmount DECIMAL(18,2)
);
