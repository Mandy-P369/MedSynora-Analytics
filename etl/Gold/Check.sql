SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'DimPatient'
  AND TABLE_SCHEMA IN ('bronze', 'silver')
ORDER BY TABLE_SCHEMA, ORDINAL_POSITION;

---------------------------------------
GO
Select Encounter_ID,patient_ID
from gold.vw_EncounterAnalysis order by Encounter_ID,Patient_ID;

Select 
top(100)*
from gold.vw_EncounterAnalysis;
GO
Select top(100)* from  bronze.FactEncounter ;
GO
Select 
column_name,data_Type from INFORMATION_SCHEMA.columns where
table_schema='bronze' and table_name = 'FactEncounter';


-----------------------
Select * From gold.vw_EncounterAnalysis;
