/*
=========================================================
        BULK LOAD DATA INTO BRONZE TABLE
=========================================================
1. Check the CSV file path and column order.

2. Use BULK INSERT to load CSV data into the
   corresponding Bronze table.

3. Keep the Bronze table structure aligned with
   the CSV source columns.

4. Load the raw data without applying transformations.

5. Handle CSV settings:
   - FORMAT = 'CSV'
   - FIELDQUOTE = '"'
   - FIRSTROW = 2
   - FIELDTERMINATOR = ','
   - ROWTERMINATOR = '0x0a'
   - CODEPAGE = '65001' if UTF-8 is required

6. After loading, verify:
   - Row count
   - NULL values
   - Sample records
   - Column alignment
   - Data truncation/errors

7. Bronze data should remain as close as possible
   to the original source data.
=========================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze 
AS
BEGIN
	DECLARE @start_time Datetime , @end_time Datetime,@batch_start_time Datetime,@batch_end_time Datetime;
	BEGIN TRY 
		print '=====================================';
		print 'Loading Bronze Layer';
		print '=====================================';

		Print 'Batch Start time Start';
		SET @start_time  = GETDATE();

		Print 'Truncating Tables bronze.AdditionalService.csv';
		Truncate Table bronze.AdditionalService ; 
		Print 'Inserting Data into bronze.AdditionalService.csv';
		
		Bulk insert bronze.AdditionalService
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimAdditionalService.csv' 
		with (
			firstrow = 2,
			fieldterminator = ',',
			Tablock 
		);
		Select top 1000 * from bronze.AdditionalService;
		set @end_time = GETDATE();
		PRINT CONCAT('Load Duration : ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');

		Print '--------------------------------';
		/*Bronze.AddtionalService.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table Bronze.AdditionalService.csv';
		Truncate Table bronze.AdditionalService;
		print '>> Inserting Data into: Bronze.AdditionalService.csv';
		BULK INSERT bronze.AdditionalService
		FROM 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimAdditionalService.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			ROWTERMINATOR = '0x0a',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration : ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.AdditionalService; 
		print '-----------------------------';
		/*Bronze.DimAllergy.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table Bronze.DimAllergy.csv';
		Truncate Table bronze.DimAllergy;
		print '>> Inserting Data into: Bronze.DimAllergy.csv';
		BULK INSERT bronze.DimAllergy
		FROM 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimAllergy.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			ROWTERMINATOR = '0x0a',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration : ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimAllergy ; 
		print '-----------------------------';

		/*bronze.BridgeEncounterAdditionalServices.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.BridgeEncounterAdditionalServices.csv';
		Truncate Table bronze.BridgeEncounterAdditionalServices;
		print '>> Inserting Data into: bronze.BridgeEncounterAdditionalServices.csv';
		BULK INSERT bronze.BridgeEncounterAdditionalServices
		FROM 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\BridgeEncounterAdditionalService.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			ROWTERMINATOR = '0x0a',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration : ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.BridgeEncounterAdditionalServices ; 
		print '-----------------------------';

		/*bronze.BridgeEncounterDoctor.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.BridgeEncounterDoctor.csv';
		Truncate Table bronze.BridgeEncounterDoctor;
		print '>> Inserting Data into: bronze.BridgeEncounterDoctor.csv';
		BULK INSERT bronze.BridgeEncounterDoctor
		FROM 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\BridgeEncounterDoctor.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			ROWTERMINATOR = '0x0a',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration : ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.BridgeEncounterDoctor ; 
		print '-----------------------------';

		/*Bronze.DimChronicDisease.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.DimchronicDisease.csv';
		Truncate Table bronze.DimChronicDisease;
		print '>> Inserting Data into: bronze.DimChronicDisease.csv';
		BULK INSERT bronze.DimChronicDisease
		FROM 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimChronicDisease.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			ROWTERMINATOR = '0x0a',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration : ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimChronicDisease;
		print '-----------------------------';
		/*==========================================================================================*/
		/*Bronze.DimDate.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.DimDate.csv'; 
		Truncate Table bronze.DimDate;
		print '>> Inserting Data into : bronze.DimDate.csv';
		Bulk insert bronze.DimDate
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimDate.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimDate;
		print '---------------------';
		/*=======================================================*/
		/*Bronze.DimDate*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.DimDisease.csv'; 
		Truncate Table bronze.DimDisease;
		print '>> Inserting Data into : bronze.DimDisease.csv';
		Bulk insert bronze.DimDisease
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimDisease.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimDisease;
		print '---------------------';
		/*=======================================================*/
		/*Bronze.DimDoctor*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.DimDoctor.csv'; 
		Truncate Table bronze.DimDoctor;
		print '>> Inserting Data into : bronze.DimDoctor.csv';
		Bulk insert bronze.DimDoctor
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimDoctor.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimDoctor;
		print '---------------------';

		/*=======================================================*/
		/*Bronze.DimDoctor*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.DimInsurance.csv'; 
		Truncate Table bronze.DimInsurance;
		print '>> Inserting Data into : bronze.DimInsurance.csv';
		Bulk insert bronze.DimInsurance
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimInsurance.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimInsurance
		print '---------------------';


		/*=======================================================*/
		/*Bronze.DimDoctor*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.DimInsurance.csv'; 
		Truncate Table bronze.DimInsurance;
		print '>> Inserting Data into : bronze.DimInsurance.csv';
		Bulk insert bronze.DimInsurance
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimInsurance.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimInsurance
		print '---------------------';

		/*=======================================================*/
		/*Bronze.DimPatient.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.DimPatient.csv'; 
		Truncate Table bronze.DimPatient;
		print '>> Inserting Data into : bronze.DimPatient.csv';
		Bulk insert bronze.DimPatient
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimPatient.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimPatient;
		print '---------------------';
			/*=======================================================*/
		/*Bronze.DimPatient.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.DimPatient.csv'; 
		Truncate Table bronze.DimPatient;
		print '>> Inserting Data into : bronze.DimPatient.csv';
		Bulk insert bronze.DimPatient
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimPatient.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimPatient;
		print '---------------------';
	/*=======================================================*/

		/*Bronze.DimRoom.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.DimRoom.csv'; 
		Truncate Table bronze.DimRoom;
		print '>> Inserting Data into : bronze.DimRoom.csv';
		Bulk insert bronze.DimRoom
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimRoom.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimRoom;
		print '---------------------';

		/*=======================================================*/

		/*Bronze.DimSpecialTest.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.DimSpecialTest.csv'; 
		Truncate Table bronze.DimSpecialTest;
		print '>> Inserting Data into : bronze.DimSpecialTest.csv';
		Bulk insert bronze.DimSpecialTest
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimSpecialTest.csv'
		with 
		(
			FORMAT = 'CSV',
			FIRSTROW = 2,
			FIELDQUOTE = '"',
			FIELDTERMINATOR = ',',
			ROWTERMINATOR = '0x0a',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimSpecialTest order by Test_Result;
		print '---------------------';

		/*=======================================================*/
		/*Bronze.DimTreatment.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.DimTreatment.csv'; 
		Truncate Table bronze.DimTreatment;
		print '>> Inserting Data into : bronze.Treatment.csv';
		Bulk insert bronze.DimTreatment
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\DimTreatment.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.DimTreatment;
		print '---------------------';

		/*=======================================================*/
		/*Bronze.FactCost.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.FactCost.csv'; 
		Truncate Table bronze.FactCost
		print '>> Inserting Data into : bronze.factCost.csv';
		Bulk insert bronze.FactCost
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\FactCost.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.FactCost;
		print '---------------------';

		/*=======================================================*/
		/*Bronze.FactEncounter.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.FactEncounter.csv'; 
		Truncate Table bronze.FactEncounter
		print '>> Inserting Data into : bronze.factEncounter.csv';
		Bulk insert bronze.FactEncounter
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\FactEncounter.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.FactEncounter;
		print '---------------------';

		/*=======================================================*/
		/*Bronze.FactSpecialTests.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.FactSpecialTests.csv'; 
		Truncate Table bronze.FactSpecialTests;
		print '>> Inserting Data into : bronze.FastLabTests.csv';
		Bulk insert bronze.FactSpecialTests
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\FactSpecialTests.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.FactSpecialTests;
		print '---------------------';

		/*=======================================================*/
		/*Bronze.FactTreatment.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.FactTreatment.csv'; 
		Truncate Table bronze.FactTreatment;
		print '>> Inserting Data into : bronze.FactTreatment.csv';
		Bulk insert bronze.FactTreatment
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\FactTreatment.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.FactTreatment;
		print '---------------------';
		/*=======================================================*/
		/*Bronze.FactTreatmentCost.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.FactTreatmentCost.csv'; 
		Truncate Table bronze.FactTreatmentCost;
		print '>> Inserting Data into : bronze.FactTreatmentCost.csv';
		Bulk insert bronze.FactTreatmentCost
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\FactTreatmentCost.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.FactTreatmentCost;
		print '---------------------';

		/*=======================================================*/
		/*Bronze.FactVitals.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.FactVitals.csv'; 
		Truncate Table bronze.FactVitals;
		print '>> Inserting Data into : bronze.FactVitals.csv';
		Bulk insert bronze.FactVitals
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\FactVitals.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.FactVitals;
		print '---------------------'

		
		/*=======================================================*/
		/*Bronze.Patient_AdditionalService.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.Patient_AdditionalService.csv'; 
		Truncate Table bronze.Patient_AdditionalService;
		print '>> Inserting Data into : bronze.Patient_AdditionalService.csv';
		Bulk insert bronze.Patient_AdditionalService
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\Patient_AdditionalService.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.Patient_AdditionalService;
		print '---------------------'

		/*=======================================================*/
		/*Bronze.Patient_Allergy.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.Patient_Allergy.csv'; 
		Truncate Table bronze.Patient_Allergy;
		print '>> Inserting Data into : bronze.Patient_Allergy.csv';
		Bulk insert bronze.Patient_Allergy
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\Patient_Allergy.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.Patient_Allergy;
		print '---------------------'

		/*=======================================================*/
		/*Bronze.Patient_ChronicDisease.csv*/
		SET @start_time = GETDATE();
		print '>> Truncating Table bronze.Patient_ChronicDisease.csv'; 
		Truncate Table bronze.Patient_ChronicDisease;
		print '>> Inserting Data into : bronze.Patient_ChronicDisease.csv';
		Bulk insert bronze.Patient_ChronicDisease
		from 'C:\HEALTHCARE DATASET 700MB\MedSynora DW\Patient_ChronicDisease.csv'
		with 
		(
			firstrow = 2,
			fieldterminator = ',',
			rowterminator = '0x0a',
			Tablock 
		);
		SET @end_time = GETDATE();
		PRINT CONCAT('Load Duration: ',DATEDIFF(SECOND, @Start_time, @End_time),'seconds');
		Select top 1000 * from bronze.Patient_ChronicDisease;
		print '---------------------'

		/*================
