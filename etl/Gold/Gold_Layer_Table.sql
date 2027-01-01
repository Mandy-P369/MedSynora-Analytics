/*
================================
	Gold layer implementation 
================================
*/
-- ============================================================
-- GOLD LAYER: BUSINESS-READY ANALYTICAL VIEWS
-- ============================================================

-- ============================================================
-- 1. vw_EncounterAnalysis
-- PURPOSE:
-- Provides a consolidated view of patient encounters within
-- the healthcare facility. Combines encounter, patient,
-- disease, doctor, insurance and room information to analyse
-- hospital visits, admissions, discharges, patient severity,
-- length of stay (LOS), and encounter-related procedures.
-- ============================================================

-- ============================================================
-- 2. vw_PatientAnalysis
-- PURPOSE:
-- Provides a patient-centric view to analyse patient
-- demographics, age groups, gender distribution, medical
-- history and healthcare utilization. Helps identify unique
-- patients, repeat visits, and patient encounter patterns.
-- ============================================================
-- ============================================================
-- 3. vw_DoctorAnalysis
-- PURPOSE:
-- Provides a doctor-centric view to analyse doctor workload,
-- encounter distribution, patient handling and specialization-
-- wise activity. Helps evaluate the distribution of patient
-- encounters across doctors and their specializations.
-- ============================================================

-- ============================================================
-- 4. vw_DiseaseAnalysis
-- PURPOSE:
-- Provides a disease-centric view to analyse disease
-- frequency, patient distribution, encounter patterns and
-- disease-wise length of stay. Helps identify commonly
-- recorded diseases and understand their relationship with
-- healthcare utilization.
-- ============================================================

-- ============================================================
-- 5. vw_CostAnalysis
-- PURPOSE:
-- Provides a consolidated view of healthcare-related costs
-- to analyse treatment expenses, drug costs, surgery costs,
-- additional service costs and other available cost
-- components. Helps understand cost distribution across
-- patients, encounters, treatments and insurance providers.
-- ============================================================

-- ============================================================
-- 6. vw_LabTestAnalysis
-- PURPOSE:
-- Provides a laboratory-centric view to analyse laboratory
-- test frequency, test categories, patient test records and
-- recorded test values. Helps examine testing patterns and
-- variations in laboratory measurements across patients,
-- diseases and encounters.
-- ============================================================

-- ============================================================
-- 7. vw_TreatmentAnalysis
-- PURPOSE:
-- Provides a treatment-centric view to analyse treatments
-- administered to patients, treatment frequency, associated
-- drugs, treatment procedures and treatment-related costs.
-- Helps understand treatment patterns and the distribution
-- of healthcare resources across different encounters.
-- ============================================================
 
-- ============================================================
-- GOLD LAYER: ENCOUNTER ANALYSIS
-- PURPOSE:
-- Provides a consolidated view of individual patient
-- encounters to analyse hospital visits, admissions,
-- discharges, patient severity, length of stay,
-- doctor workload and encounter-related procedures.
--
-- GRAIN:
-- One row per Encounter_ID.
-- ============================================================
GO
CREATE OR ALTER VIEW gold.vw_EncounterAnalysis
AS
	SELECT
		--Encounter identification
		fe.Encounter_ID,
		fe.Patient_ID,
		--Patient information
		dp.FullName as Patient_name,
		dp.Gender,
		dp.Year_age,
		--Disease information
		dd.[Admission Diagnosis] AS disease_name,
		--Doctor information
		doc.Doctor_Name AS doctor_name,
		doc.Medical_Unit,
		--Insurance information
		ins.[Insurance Plan Name] AS insurance_name,
		--Room Information
		dr.Room_Type,
		--Service name
		--ads.ServiceName,
		 --Encounter-related procedures
		fe.RadiologyType,
		fe.RadiologyProcedureCount,
		fe.EndoscopyType,
		fe.EndoscopyProcedureCount,
		--Patient severity
		fe.Patient_Severity_Score,
		--Additional information
		fe.CompanionPresent,
		--Encounter dates and times
		fe.CheckinDate,
		fe.CheckinTime,
		fe.CheckoutDate,
		fe.CheckoutTime
FROM silver.FactEncounter fe
LEFT JOIN silver.DimPatient dp
    ON fe.Patient_ID = dp.Patient_ID
LEFT JOIN silver.DimDisease dd
    ON fe.Disease_ID = dd.Disease_ID
LEFT JOIN silver.DimDoctor doc
    ON fe.ResponsibleDoctorID = doc.Doctor_ID
LEFT JOIN silver.DimInsurance ins
    ON fe.Insurance_Key = ins.InsuranceKey
LEFT JOIN silver.DimRoom dr
ON fe.RoomKey = dr.RoomKey;
/*left join silver.BridgeEncounterAdditionalServices beas
ON beas.Encounter_ID = fe.Encounter_ID
left join silver.AdditionalService ads
ON ads.AdditionalServiceID = beas.AdditionalServiceID;
left join silver.FactCost fc
ON fe.Encounter_ID = fc.Encounter_ID;*/

/*
================================================
			gold.vw_PatientAnalysis
================================================
*/
Select * from gold.vw_EncounterAnalysis;
Select * from silver.DimPatient;

create or alter view gold.vw_patientAnalyis AS
(
Select dp.Patient_ID,
vea.Patient_ID,
dp.FullName,
dp.Gender,
dp.[Birth Date],
dp.Year_age,
dp.Height,
dp.[Weight],
dp.Patient_Generation,
dp.[Marital Status],
dp.Nationality
from silver.DimPatient dp
LEFT JOIN
gold.vw_EncounterAnalysis vea
ON  vea.Patient_ID = dp.Patient_ID);

-------------------------------------
Select * from gold.vw_patientAnalyis;
Select * from gold.vw_patientAnalyis;








