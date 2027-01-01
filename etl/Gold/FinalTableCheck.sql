/*
==================================================
			 gold.vw_EncounterAnalyis
==================================================
*/
-------------------------------------------------
Select bfe.Encounter_ID,
sfe.Encounter_ID,
bfe.CheckinDate,
sfe.CheckinDate,
bfe.CheckinDateKey
from bronze.FactEncounter bfe
LEFT JOIN
silver.FactEncounter sfe
ON
bfe.Encounter_ID = sfe.Encounter_ID order by sfe.Encounter_ID;

/*Select count(Encounter_ID) from bronze.FactEncounter;
Select count(Encounter_ID) from silver.FactEncounter;

Select Encounter_ID,CheckinDate,CheckoutDate,CheckinTime,CheckoutTime from silver.FactEncounter order by Encounter_ID desc;
Select Encounter_ID,CheckinDate,CheckoutDate,CheckinTime,CheckoutTime from gold.vw_EncounterAnalysis;*/
Select * from gold.vw_EncounterAnalysis;

-------------------------------------------------
 SELECT
        E.Encounter_ID,
        -- Calculate patient Length of Stay in days
        CAST(
            DATEDIFF(SECOND,
                E.CheckinTime,
                E.CheckoutTime
            ) / 86400.0
            AS DECIMAL(10,2)
        )*100 AS LOS_Days,
        -- Hospital treatment cost
        C.CostAmount
    FROM silver.FactEncounter AS E
    INNER JOIN silver.FactCost AS C
        ON E.Encounter_ID = C.Encounter_ID
    WHERE
        E.CheckinTime IS NOT NULL
        AND E.CheckoutTime IS NOT NULL
        AND E.CheckoutTime >= E.CheckinTime
        AND C.CostAmount IS NOT NULL


/*
================================================
		gold.vw_PatientAnalysis
================================================
*/
Select * from silver.DimPatient;
	
