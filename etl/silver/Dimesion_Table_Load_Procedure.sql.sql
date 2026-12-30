CREATE OR ALTER PROCEDURE silver.load_silver AS
BEGIN
		/*
		==================================================
				silver.AdditionalService
		==================================================
		*/
		BEGIN TRY
			BEGIN TRANSACTION;
		PRINT 'Truncating Table silver.AdditionalService';
		TRUNCATE TABLE silver.AdditionalService;
		PRINT 'Insert data into silver.AdditionalService';
		-- Insert data into the silver.AdditionalService
		WITH CleanData AS
					(
						SELECT
							CAST(AdditionalServiceID AS INT) as AdditionalServiceID,
							TRIM(
								REPLACE(
									REPLACE(ServiceName, CHAR(13), ''),
									CHAR(10), ''
								)
							) AS CleanServiceName
						FROM bronze.AdditionalService
					)
					INSERT INTO silver.AdditionalService
					(
						AdditionalServiceID,
						ServiceName,
						AmenityCategory
					)
					SELECT
						AdditionalServiceID,
						CleanServiceName,
						CASE
							WHEN CleanServiceName IN
								('Family Accommodation', 'Luxury Toiletries')
								THEN 'Accommodation & Support'

							WHEN CleanServiceName IN
								('Gym Access', 'Massage Therapy', 'Spa Treatments')
								THEN 'Wellness & Fitness'

							WHEN CleanServiceName IN
								('Interpreter Services', 'Personal Concierge', 'Pet Boarding')
								THEN 'Patient Support'

							WHEN CleanServiceName = 'Premium Entertainment'
								THEN 'Entertainment'

							WHEN CleanServiceName = 'Private Nurse'
								THEN 'Medical Care'

							ELSE 'Others'
						END AS AmenityCategory
					FROM CleanData;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncating Table silver.AdditionalService: ' + ERROR_MESSAGE();
		END CATCH

				
			/*
			==========================================
						silver.DimAllergy
			==========================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
		PRINT 'truncating table silver.DimAllergy';
		Truncate Table silver.DimAllergy;
		PRINT 'Inserting data into silver.DimAllergy';
		/*Inserting data into the silver.DimAllergy*/
		WITH DimAllergy_CleanData AS
				(
					SELECT
					CAST(AllergyID AS INT) AS AllergyID,
						AllergyName,
						TRIM(
							REPLACE(
								REPLACE(AllergyName, CHAR(13), ''),
								CHAR(10), ''
							)
						) AS CleanAllergyName
					FROM bronze.DimAllergy
				)
				INSERT INTO silver.DimAllergy
				(
					AllergyID,
					AllergyName,
					AllergyCategory
				)
				SELECT
					AllergyID,
					CleanAllergyName AS AllergyName,
					CASE
						WHEN CleanAllergyName IN
						(
							'Chia Seeds', 'Peanuts', 'Ginseng', 'Shellfish', 'Grapes',
							'Sesame', 'Blueberries', 'Melon', 'Milk', 'Horseradish',
							'Pumpkin', 'Zucchini', 'Basil', 'Avocado', 'Seafood', 'Beef',
							'Raspberries', 'Garlic', 'Mushrooms', 'Eggs', 'Figs',
							'Tree Nuts', 'Tea', 'Green Beans', 'Strawberries', 'Tomato',
							'Soy', 'Bean', 'Peaches', 'Coffee', 'Plums', 'Cinnamon',
							'Wheat', 'Sunflower Seeds', 'Celery', 'Cucumbers', 'Thyme',
							'Eggplant', 'Mustard', 'Caraway', 'Citrus', 'Parsley',
							'Pea Protein', 'Apricots', 'Cabbage', 'Spinach', 'Coconut',
							'Cocoa', 'Poppy Seeds', 'Stevia', 'Oregano', 'Potatoes',
							'Corn Syrup', 'Radishes', 'Pineapple', 'Chicken', 'Cranberries',
							'Cardamom', 'Dill', 'Kiwi', 'Mint', 'Olives', 'Blackberries',
							'Chamomile', 'Lettuce', 'Quinoa', 'Lupin', 'Rosemary', 'Bananas',
							'Cloves', 'Gelatin', 'Barley', 'Fenugreek', 'Chickpeas',
							'Paprika', 'Bell Peppers', 'Pear', 'Saffron'
						)
						THEN 'Food'

						WHEN CleanAllergyName IN
						(
							'Penicillin', 'Aspirin', 'Antibiotics', 'Anesthetics'
						)
						THEN 'Medication'

						WHEN CleanAllergyName IN
						(
							'Ragweed', 'Dust', 'Mold', 'Pollen',
							'Cladosporium', 'Meadow Grass'
						)
						THEN 'Environmental'
						WHEN CleanAllergyName IN
						(
							'Pet Feather', 'Dander'
						)
						THEN 'Animal'
						WHEN CleanAllergyName IN
						(
							'Nickel', 'Latex', 'Cobalt', 'Gold', 'Silver'
						)
						THEN 'Contact/Material'

						WHEN CleanAllergyName = 'Insect Stings'
						THEN 'Insect'

						WHEN CleanAllergyName IN
						(
							'Fragrance', 'Perfumes', 'Propylene Glycol',
							'Tobacco Smoke', 'Sulfur Dioxide', 'Limonene',
							'Isopropyl Alcohol'
						)
						THEN 'Chemical/Fragrance'
						WHEN CleanAllergyName IN
						(
							'Azo Dyes', 'Sulfites', 'Cottonseed Oil', 'Soybean Oil',
							'Sesame Oil', 'Caramel Coloring', 'Tartrazine',
							'Aspartame', 'Butylated Hydroxytoluene (BHT)',
							'Yellow Dye No. 5', 'Bromine'
						)
						THEN 'Food Additive'
						ELSE 'Other'
					END AS AllergyCategory
				FROM DimAllergy_CleanData ;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading truncating table silver.DimAllergy: ' + ERROR_MESSAGE();
		END CATCH
 

		/*
		====================================================================
						silver.BridgeEncounterAdditionalService
		====================================================================
		*/
		BEGIN TRY
			BEGIN TRANSACTION;
		PRINT 'Truncating Table silver.BridgeEncounterAdditionalService';
		Truncate Table silver.BridgeEncounterAdditionalServices ; 
		PRINT 'Inserting data into the silver.BridgeEncounterAdditionalService';
		/*
		Changing the data type of Encounter_ID and AdditionalServiceID 
		along with the insertion of data inside the silver.BridgeEncounterAdditionalService
		*/
		INSERT INTO silver.BridgeEncounterAdditionalServices
			(
				Encounter_ID,
				AdditionalServiceID
			)
			SELECT
				CAST(
					TRIM(
						REPLACE(
							REPLACE(Encounter_ID, CHAR(13), ''),
							CHAR(10), ''
						)
					) AS INT
				) AS Encounter_ID,

				CAST(
					TRIM(
						REPLACE(
							REPLACE(AdditionalServiceID, CHAR(13), ''),
							CHAR(10), ''
						)
					) AS INT
				) AS AdditionalServiceID
			FROM bronze.BridgeEncounterAdditionalServices;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncating Table silver.BridgeEncounterAdditionalService: ' + ERROR_MESSAGE();
		END CATCH



			/*
			=================================================================
							silver.BridgeEncounterDoctor
			=================================================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
			PRINT 'Truncating Table silver.BridgeEncounterDoctor';
			Truncate Table silver.BridgeEncounterDoctor;
			PRINT 'Inserting data into the silver.BridgeEncounterDoctor';
			/*
			
			*/
			INSERT INTO silver.BridgeEncounterDoctor 
			(
				Encounter_ID,
				Doctor_ID
			)
			SELECT 
				CAST(
					TRIM(
						REPLACE(
							REPLACE(Encounter_ID, CHAR(13), ''),
							CHAR(10), ''
						)
					) AS INT
				) AS Encounter_ID,
				CAST(
					TRIM(
						REPLACE(
							REPLACE(Doctor_ID, CHAR(13), ''),
							CHAR(10), ''
						)
					) AS INT
				) AS Doctor_ID
			FROM 
			bronze.BridgeEncounterDoctor;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncating Table silver.BridgeEncounterDoctor: ' + ERROR_MESSAGE();
		END CATCH


			/*
			===========================================================
							 silver.DimChronicDisease
			===========================================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
			PRINT 'Truncaiting Table silver.DimChronicDisease';
			Truncate Table silver.DimChronicDisease;
			PRINT 'Inserting data into silver.DimChronicDisease';
			Insert into silver.DimChronicDisease
			(
			ChronicDiseaseID,
			ChronicDiseaseName
			)
			SELECT 
			CAST(
			TRIM(
				REPLACE(
					REPLACE(ChronicDiseaseID, CHAR(13), ''),
					CHAR(10), ''
				)
			) AS INT
			) AS ChronicDiseaseID,
			ChronicDiseaseName
			FROM bronze.DimChronicDisease;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncaiting Table silver.DimChronicDisease: ' + ERROR_MESSAGE();
		END CATCH


			/*
			===============================================================
									silver.DimDate
			===============================================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
			PRINT 'Truncating Table silver.DimDate';
			Truncate Table silver.DimDate;
			PRINT 'Inserting data into silver.DimDate';
			/*
				Changing Data Type :
					Date : DateTime
					DateKey : BigInt
					Year : Int
					Month : Int
					Day : Int
					Quarter : Int
					Weekday : Int
					Date_String : varchar
				2) Inserting data into the silver.DimDate
			*/
			Insert into silver.DimDate
			(
				[Date],
				DateKey,
				[Year],
				[Month],
				[Day],
				[Quarter],
				[Weekday],
				Date_String
			)
			Select
			CAST([Date] AS DATE),
			CAST(DateKey AS INT),
			CAST([Year] AS INT),
			CAST([Month] AS INT),
			CAST([Day] AS INT),
			CAST([Quarter] AS INT),
			CAST([Weekday] AS INT),
			Date_String
			from bronze.DimDate;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncating Table silver.DimDate: ' + ERROR_MESSAGE();
		END CATCH
 


			/*
			==========================================================
							silver.DimDisease
			==========================================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
			PRINT 'Truncating Table silver.DimDisease';
			Truncate Table silver.DimDisease;
			PRINT 'Inserting data into the silver.DimDisease';
			
			/*silver.DimDisease*/
			WITH DimDisease_CleanData AS
			(
				SELECT 
					TRY_CAST(Disease_ID AS INT) AS Disease_ID,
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
				FROM bronze.DimDisease
			)
			INSERT INTO silver.DimDisease
			(
				Disease_ID,
				[Admission Diagnosis],
				[Disease Type],
				[Disease Severity],
				[Medical Unit],
				Disease_Severity_Class
			)
			SELECT 
				Disease_ID,
				[Admission Diagnosis],
				Disease_Type,
				Disease_Severity,
				Medical_Unit,

				CASE
					WHEN Disease_Severity BETWEEN 0 AND 20 THEN 'Very Low'
					WHEN Disease_Severity BETWEEN 21 AND 40 THEN 'Low'
					WHEN Disease_Severity BETWEEN 41 AND 60 THEN 'Moderate'
					WHEN Disease_Severity BETWEEN 61 AND 80 THEN 'High'
					WHEN Disease_Severity BETWEEN 81 AND 100 THEN 'Very High'
					ELSE 'Unknown'
				END AS Disease_Severity_Class
			FROM DimDisease_CleanData;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncating Table silver.DimDisease: ' + ERROR_MESSAGE();
		END CATCH

			/*
			===============================================================
								silver.DimDoctor 
			===============================================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
			PRINT 'Truncate Table silver.DimDoctor';
			Truncate Table silver.DimDoctor;
			PRINT 'Inserting data into DimDoctor';
			/*
			
			*/
			WITH DimDoctor_CleanData AS
			(
				SELECT
				CAST(Doctor_ID AS INT) AS Doctor_ID,
				TRIM([Doctor Name]) AS firstname,
				TRIM([Doctor Surname]) AS lastname,
				TRIM([Doctor Title]) AS Doctor_Title,
				TRIM([Doctor Nationality]) AS Doctor_Nationality,
				TRIM([Medical Unit]) AS Medical_Unit,
				TRY_CAST(
				TRIM(
					REPLACE(
						REPLACE([Max Patient Count], CHAR(13), ''),
						CHAR(10), ''
					)
				) AS INT
				) AS [Max Patient Count] FROM bronze.DimDoctor
			)
			Insert into silver.DimDoctor
			(
				Doctor_ID,
				Doctor_Name,
				Doctor_Nationality,
				Nationality_Region,
				medical_Unit,
				[Max Patient Count]
			)
			SELECT 
			Doctor_ID,
			CONCAT(firstname,' ',lastname) AS Doctor_Name,
			Doctor_Nationality,
			CASE
				WHEN Doctor_Nationality IN ('American','Canadian') THEN 'North America'
				WHEN Doctor_Nationality IN ('Argentinian','Brazilian','Chilean','Colombian') THEN 'South America'
				WHEN Doctor_Nationality IN ('Austrian','Bulgarian','Croatian','Czech','Danish','Dutch','Estonian','English','German','Greek','Hungarian','Irish','Italian','Latvian','Lithuanian','Norwegian','Polish','Portuguese','Russian','Slovak','Spanish','Swedish','Swiss','Ukrainian') THEN 'Europe'
				WHEN Doctor_Nationality IN ('Arabic','Chinese','Filipino','Georgian','Indonesian','Japanese','Korean','Thai','Turkish') THEN 'Asia'
				WHEN Doctor_Nationality = 'Egyptian' THEN 'Africa'
				WHEN Doctor_Nationality = 'New Zealander' THEN 'Oceania'
				ELSE 'Other'
			END AS Nationality_Region,
			Medical_Unit,
			[Max Patient Count]
			FROM DimDoctor_CleanData;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncate Table silver.DimDoctor: ' + ERROR_MESSAGE();
		END CATCH

			/*
			=============================================================
								silver.DimInsurance
			=============================================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
			PRINT 'Truncating Table silver.DimInsurance';
			Truncate Table silver.DimInsurance;
			PRINT 'Inserting data into silver.DinInsurance';
			INSERT INTO silver.DimInsurance
			(
				InsuranceKey,
				[Insurance Plan Name],
				Coverage_Limit,
				Excluded_Treatment,
				Partial_Coverage_Treatments
			)
			SELECT 
				CAST(InsuranceKey AS INT) AS InsuranceKey,
				TRIM([Insurance Plan Name]),
				CAST(ROUND([Coverage Limit], 2) AS DECIMAL(10,2)),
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
			FROM bronze.DimInsurance;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncating Table silver.DimInsurance: ' + ERROR_MESSAGE();
		END CATCH


			/*
			====================================================
							silver.DimPatient
			====================================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
			PRINT 'Truncating Table silver.DimPatient';
			Truncate Table silver.DimPatient;
			PRINT 'Inserting data into silver.DimPatient';
			-----------------------------------------------
			WITH cte AS
			(
				SELECT
					Patient_ID,
					LEFT(Patient_ID, PATINDEX('%[0-9]%', Patient_ID) - 1) AS Patient_Prefix,
					CONCAT([First Name],' ',[Last Name]) AS fullname,
					CAST([Birth Date] AS DATE) AS [Birth Date],
					CAST(Weight AS INT) AS weight,
					TRIM(Gender) AS Gender,
					CAST(Height AS INT) AS Height,
					TRIM([Marital Status]) as [Marital Status],
					TRIM([Nationality]) AS Nationality,
					DATEDIFF(YEAR,[Birth Date],GETDATE()) as age
				FROM bronze.DimPatient
			)
			--------------------------------------
			--Insert statement
			Insert into silver.DimPatient
			(
			Patient_ID,
			Patient_Prefix,
			FullName,
			Gender,
			[Birth Date],
			Height,
			Weight,
			[Marital Status],
			Nationality,
			Year_age,
			Patient_Generation
			)
			--------------------------------------
			SELECT
			Patient_ID,
			Patient_Prefix,
			TRIM(fullname) AS fullname,
			Gender,
			[Birth Date],
			Height,
			weight,
			[Marital Status],
			Nationality,
			age,
			--------------------------------------
			CASE
			WHEN YEAR([Birth Date]) BETWEEN 2013 AND GETDATE() THEN 'Gen Alpha'
			WHEN YEAR([Birth Date]) BETWEEN 1997 AND 2012 THEN 'Gen Z'
			WHEN YEAR([Birth Date]) BETWEEN 1981 AND 1996 THEN 'Millennials'
			WHEN YEAR([Birth Date]) BETWEEN 1965 AND 1980 THEN 'Gen X'
			WHEN YEAR([Birth Date]) BETWEEN 1946 AND 1964 THEN 'Baby Boomers'
			WHEN YEAR([Birth Date]) BETWEEN 1928 AND 1945 THEN 'Silent'
			WHEN YEAR([Birth Date]) BETWEEN 1901 AND 1927 THEN 'Greatest'
			WHEN YEAR([Birth Date]) BETWEEN 1883 AND 1900 THEN 'Lost'
			WHEN YEAR([Birth Date]) <= 1883 THEN 'Missionary'
			ELSE 'Unknown'
			END AS Patient_Generation
			--------------------------------------
			/*CASE
			 WHEN DATEADD(YEAR,DATEDIFF(YEAR,[Birth Date],GETDATE()),[Birth Date])>
					CAST(GETDATE() AS DATE)
					THEN 1 ELSE 0
			END AS age*/
			--------------------------------------
			/*
			DATEDIFF(MONTH,CAST([Birth Date] AS DATE),GETDATE()) AS month_age,
			DATEDIFF(DAY,CAST([Birth Date] AS DATE),GETDATE()) AS days_age*/
			FROM cte;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncating Table silver.DimPatient: ' + ERROR_MESSAGE();
		END CATCH



			/*
			=================================================
							silver.DimSpecialTest
			=================================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
			PRINT 'Truncating Table silver.DimSpecialTest';
			Truncate Table silver.DimSpecialTest ; 
			PRINT 'Inserting data into silver.DimSpecialTest';
			--------------------------------------------
			INSERT INTO silver.DimSpecialTest
			(
			Encounter_ID,
			Test_ID,
			Test_Phase,
			Test_Name,
			Test_Result
			)
			SELECT
			CAST(TRIM(Encounter_ID) AS INT) AS Encounter_ID,
			CAST(TRIM(Test_ID) AS INT) AS Test_ID,
			TRIM(Test_Phase) AS Test_Phase,
			TRIM(Test_Name) AS Test_Name,
			Test_Result,
			TRY_CONVERT(
			NUMERIC(7,2),
			TRIM(
			CASE
				WHEN CHARINDEX(',', Test_Result) > 0
				THEN SUBSTRING(
					Test_Result,
					CHARINDEX(',', Test_Result) + 1,
					LEN(Test_Result)
				)
				ELSE Test_Result
			END
			)
			) AS Test_Result_change
			FROM bronze.DimSpecialTest order by Test_Result desc;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncating Table silver.DimSpecialTest: ' + ERROR_MESSAGE();
		END CATCH


			/*
			==================================================
						silver.DimTreatment
			==================================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
			PRINT 'Truncating Table siver.DimTreatment';
			Truncate Table silver.DimTreatment;
			PRINT 'Inserting data into silver.DimTreatment';
			-------------------------------------------------
			Insert into silver.DimTreatment      
			(
			Encounter_ID,
			Treatment_ID,
			Treatment_Type,
			Treatment_Name,
			Follow_Up,
			Complications,
			Drug_Boxes_Used,
			Therapy_Sessions
			)
			SELECT 
				TRY_CAST(
					NULLIF(
						TRIM(REPLACE(REPLACE(Encounter_ID, CHAR(13), ''), CHAR(10), '')),
						'None'
					) AS INT
				) AS Encounter_ID,
				TRY_CAST(
					NULLIF(
						TRIM(REPLACE(REPLACE(Treatment_ID, CHAR(13), ''), CHAR(10), '')),
						'None'
					) AS INT
				) AS Treatment_ID,
				TRIM(Treatment_Type) AS Treatment_Type,
				TRIM(Treatment_Name) AS Treatment_Name,
				TRIM(Follow_Up) AS Follow_Up,
				TRIM(Complications) AS Complications,
				TRY_CAST(
					NULLIF(
						TRIM(REPLACE(REPLACE(Drug_Boxes_Used, CHAR(13), ''), CHAR(10), '')),
						'None'
					) AS INT
				) AS Drug_Boxes_Used,
				TRY_CAST(
					NULLIF(
						TRIM(
							REPLACE(
								REPLACE(
									REPLACE(
										REPLACE(Therapy_Sessions, '"', ''),
										'''', ''
									),
									CHAR(13), ''
								),
								CHAR(10), ''
							)
						),
						'None'
					) AS INT
				) AS Therapy_Sessions
			FROM bronze.DimTreatment;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncating Table siver.DimTreatment: ' + ERROR_MESSAGE();
		END CATCH



			/*
			================================================
							silver.FactCost
			================================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
			PRINT 'Truncating Table silver.FactCost';
			Truncate Table silver.FactCost;
			PRINT 'Inserting data into silver.FactCost'
			------------------------------------------------
			INSERT INTO	silver.FactCost
			(
			Encounter_ID,
			CostType,
			CostAmount
			)
			Select 
			CAST(Encounter_ID AS INT) AS Encounter_ID,
			TRIM(CostType) AS CostType,
			CAST(
				TRIM(REPLACE(CostAmount, CHAR(13), ''))
				AS DECIMAL(18,2)
			) AS CostAmount
			from bronze.FactCost
		where CAST(Encounter_ID AS INT) IS NOT NULL;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncating Table silver.FactCost: ' + ERROR_MESSAGE();
		END CATCH


			/*
			=====================================================
							silver.FactEncounter
			=====================================================
			*/
		BEGIN TRY
			BEGIN TRANSACTION;
			PRINT 'Truncate table silver.FactEncounter';
			Truncate Table silver.FactEncounter;
			PRINT 'Insert data into silver.FactEncounter';
			-----------------------------------------------------
			WITH FactEncounter_Cleandata AS
			(
				SELECT
					CAST(Encounter_ID AS INT) AS Encounter_ID,
					TRIM(Patient_ID) AS Patient_ID,
					CAST(Disease_ID AS INT) AS Disease_ID,
					CAST(ResponsibleDoctorID AS INT) AS ResponsibleDoctorID,
					CAST(InsuranceKey AS INT) AS Insurance_Key,
					CAST(RoomKey AS INT) AS RoomKey,
					TRY_CAST(CheckinDate AS DATE) AS CheckinDate,
					TRY_CAST(CheckoutDate AS DATE) AS CheckoutDate,
					CAST(Patient_Severity_Score AS DECIMAL(10,3)) AS Patient_Severity_Score,
					TRIM(RadiologyType) AS RadiologyType,
					CAST(RadiologyProcedureCount AS INT) AS RadiologyProcedureCount,
					TRIM(EndoscopyType) AS EndoscopyType,
					CAST(EndoscopyProcedureCount AS INT) AS EndoscopyProcedureCount,
					TRIM(CompanionPresent) AS CompanionPresent
				FROM bronze.FactEncounter
			)

			INSERT INTO silver.FactEncounter
			(
				Encounter_ID,
				Patient_ID,
				Disease_ID,
				ResponsibleDoctorID,
				Insurance_Key,
				RoomKey,
				CheckinDate,
				CheckoutDate,
				TotalDays,
				LengthOfStayMonth,
				Patient_Severity_Score,
				RadiologyType,
				RadiologyProcedureCount,
				EndoscopyType,
				EndoscopyProcedureCount,
				CompanionPresent,
				PatientStayTime,
				Month_Day_Stay
			)

			SELECT
				Encounter_ID,
				Patient_ID,
				Disease_ID,
				ResponsibleDoctorID,
				Insurance_Key,
				RoomKey,
				CheckinDate,
				CheckoutDate,

				--------------------------------------------------------------
				-- Calculate total stay in days
				--------------------------------------------------------------
				DATEDIFF(DAY, CheckinDate, CheckoutDate) AS TotalDays,

				--------------------------------------------------------------
				-- Calculate month boundaries crossed
				--------------------------------------------------------------
				DATEDIFF(MONTH, CheckinDate, CheckoutDate) AS LengthOfStayMonth,

				Patient_Severity_Score,
				RadiologyType,
				RadiologyProcedureCount,
				EndoscopyType,
				EndoscopyProcedureCount,
				CompanionPresent,

				--------------------------------------------------------------
				-- Calculate patient stay duration in hours, minutes, seconds
				--------------------------------------------------------------
				CONCAT
				(
					DATEDIFF(SECOND, CheckinDate, CheckoutDate) / 3600,
					'h ',
					(DATEDIFF(SECOND, CheckinDate, CheckoutDate) % 3600) / 60,
					'm ',
					DATEDIFF(SECOND, CheckinDate, CheckoutDate) % 60,
					's'
				) AS PatientStayTime,

				--------------------------------------------------------------
				-- Convert total days into months and remaining days
				--------------------------------------------------------------
				CASE
					WHEN DATEDIFF(DAY, CheckinDate, CheckoutDate) >= 0
					THEN CONCAT
					(
						DATEDIFF(DAY, CheckinDate, CheckoutDate) / 30,
						' Months ',
						DATEDIFF(DAY, CheckinDate, CheckoutDate) % 30,
						' Days'
					)
					ELSE 'Invalid Stay'
				END AS Month_Day_Stay

			FROM FactEncounter_Cleandata;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncate table silver.FactEncounter: ' + ERROR_MESSAGE();
		END CATCH

		/*
		====================================================================
							silver.FactLabTests
		====================================================================
		*/
		BEGIN TRY
			BEGIN TRANSACTION;
		PRINT 'Truncate Table silver.FacLabTests';
		Truncate Table silver.FactLabTests;
		PRINT 'Insert data into silver.FactLabTests';
		--------------------------------------------------------------------
		WITH CleanedFactLabTests AS
		(
			SELECT 
			TRY_CAST(LTRIM(RTRIM(Encounter_ID)) AS INT) AS Encounter_ID,
			TRIM(Patient_ID) AS Patient_ID,
			TRIM(Phase) AS Phase,
			TRIM(LabType) AS LabType,
			TRIM(TestName) AS TestName,
			TRY_CAST(
				REPLACE(
					REPLACE(TRIM(TestValue), CHAR(13), ''),
					CHAR(10), ''
				) AS DECIMAL(18,4)
			) AS TestValue
			FROM bronze.FactLabTests
		)
		INSERT INTO silver.FactLabTests
		(
			Encounter_ID,
			Patient_ID,
			Phase,
			LabType,
			TestName,
			TestValue
		)
		SELECT
		Encounter_ID,
		Patient_ID,
		Phase,
		CASE
		WHEN UPPER(TRIM(LabType)) = 'CHEM' THEN 'Clinical Chemistry'
		WHEN UPPER(TRIM(LabType)) = 'LIPIDS' THEN 'Lipid Profile'
		WHEN UPPER(TRIM(LabType)) = 'CBC' THEN 'Complete Blood Count'
		WHEN UPPER(TRIM(LabType)) = 'CRP' THEN 'C-Reactive Protein'
		ELSE UPPER(TRIM(LabType))
		END AS LabType,
		TestName,
		TestValue
		FROM CleanedFactLabTests;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncate Table silver.FacLabTests: ' + ERROR_MESSAGE();
		END CATCH


		/*
		==========================================================
					silver.FactTreatment
		==========================================================
		*/
		BEGIN TRY
			BEGIN TRANSACTION;
		PRINT 'Truncate Table silver.FactTreatment';
		Truncate table silver.factTreatment;
		PRINT 'Inserting table into silver.FactTreatment';
		WITH Cleaned_Fact_Treatment AS
		(
			SELECT
				-- Identifiers
				NULLIF(TRIM(REPLACE(REPLACE(REPLACE(Encounter_ID,
					CHAR(13), ''), CHAR(10), ''), CHAR(9), '')), '') AS Encounter_ID,

				NULLIF(TRIM(REPLACE(REPLACE(REPLACE(Treatment_ID,
					CHAR(13), ''), CHAR(10), ''), CHAR(9), '')), '') AS Treatment_ID,

				-- Text standardization
				NULLIF(TRIM(REPLACE(REPLACE(REPLACE(Treatment_Type,
					CHAR(13), ' '), CHAR(10), ' '), CHAR(9), ' ')), '') AS Treatment_Type,

				NULLIF(TRIM(REPLACE(REPLACE(REPLACE(Treatment_Name,
					CHAR(13), ' '), CHAR(10), ' '), CHAR(9), ' ')), '') AS Treatment_Name,
				NULLIF(TRIM(REPLACE(REPLACE(REPLACE(Follow_Up,
					CHAR(13), ' '), CHAR(10), ' '), CHAR(9), ' ')), '') AS Follow_Up,
				NULLIF(TRIM(REPLACE(REPLACE(REPLACE(Complications,
					CHAR(13), ' '), CHAR(10), ' '), CHAR(9), ' ')), '') AS Complication,
				-- Integer conversion
				TRY_CONVERT(INT, NULLIF(TRIM(Drug_Boxes_Used), '')) AS Drug_Boxes_Used,
				TRY_CONVERT(INT, NULLIF(TRIM(Therapy_Sessions), '')) AS Therapy_Sessions,
				-- Cost conversion
				TRY_CONVERT(DECIMAL(18,2), NULLIF(TRIM(Drug_Cost), '')) AS Drug_Cost,
				TRY_CONVERT(DECIMAL(18,2), NULLIF(TRIM(Surgery_Cost), '')) AS Surgery_Cost,
				TRY_CONVERT(DECIMAL(18,2), NULLIF(TRIM(Post_Surgery_Care_Cost), '')) AS Post_Surgery_Care_Cost,
				TRY_CONVERT(DECIMAL(18,2), NULLIF(TRIM(Education_Rehab_Cost), '')) AS Education_Rehab_Cost,
				-- Quantity conversion
				TRY_CONVERT(DECIMAL(18,3), NULLIF(TRIM(Hospital_Drug_Quantity), '')) AS Hospital_Drug_Quantity,
				TRY_CONVERT(DECIMAL(18,3), NULLIF(TRIM(Discharge_Drug_Quantity), '')) AS Discharge_Drug_Quantity,
				TRY_CONVERT(DECIMAL(18,3), NULLIF(
							TRIM(REPLACE(REPLACE(Total_Drug_Quantity, CHAR(13), ''), CHAR(10), '')),
							''
						)) AS Total_Drug_Quantity
				  FROM bronze.FactTreatment
				)
				INSERT INTO silver.FactTreatment
				(
					Encounter_ID,
					Treatment_ID,
					Treatment_Type,
					Treatment_Name,
					Follow_Up,
					Complications,
					Drug_Boxes_Used,
					Therapy_Sessions,
					Drug_Cost,
					Surgery_Cost,
					Post_Surgery_Care_Cost,
					Education_Rehab_Cost,
					Hospital_Drug_Quantity,
					Discharge_Drug_Quantity,
					Total_Drug_Quantity
				)
				SELECT
					Encounter_ID,
					Treatment_ID,
					Treatment_Type,
					Treatment_Name,
					Follow_Up,
					Complication,
					Drug_Boxes_Used,
					Therapy_Sessions,
					Drug_Cost,
					Surgery_Cost,
					Post_Surgery_Care_Cost,
					Education_Rehab_Cost,
					Hospital_Drug_Quantity,
					Discharge_Drug_Quantity,
					Total_Drug_Quantity

					-- Future calculated columns can be added here
				FROM Cleaned_Fact_Treatment;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncate Table silver.FactTreatment: ' + ERROR_MESSAGE();
		END CATCH


		/*
		=================================================================
						silver.FactTreatmentCost
		=================================================================
		*/
		BEGIN TRY
			BEGIN TRANSACTION;
		PRINT 'Truncate Table silver.FactTreatmentCost';
		TRUNCATE TABLE silver.FactTreatmentCost;

		PRINT 'Inserting data into silver.FactTreatmentCost';

		WITH Cleaned_Fact_Treatment_Cost AS
		(
			SELECT
				NULLIF(TRIM(Encounter_ID), '') AS Encounter_ID,
				NULLIF(TRIM(Treatment_ID), '') AS Treatment_ID,
				TRY_CONVERT(DECIMAL(18,2), NULLIF(TRIM(Drug_Cost), '')) AS Drug_Cost,
				TRY_CONVERT(DECIMAL(18,2), NULLIF(TRIM(Surgery_Cost), '')) AS Surgery_Cost,
				TRY_CONVERT(DECIMAL(18,2), NULLIF(TRIM(Post_Surgery_Care_Cost), '')) AS Post_Surgery_Care_Cost,
				TRY_CONVERT(DECIMAL(18,2), NULLIF(TRIM(Education_Rehab_Cost), '')) AS Education_Rehab_Cost,
				TRY_CONVERT(DECIMAL(18,3), NULLIF(TRIM(Hospital_Drug_Quantity), '')) AS Hospital_Drug_Quantity,
				TRY_CONVERT(DECIMAL(18,3), NULLIF(
					TRIM(REPLACE(REPLACE(Discharge_Drug_Quantity, CHAR(13), ''), CHAR(10), '')),
					''
				)) AS Discharge_Drug_Quantity,
				TRY_CONVERT(DECIMAL(18,3), NULLIF(
					TRIM(REPLACE(REPLACE(Total_Drug_Quantity, CHAR(13), ''), CHAR(10), '')),
					''
				)) AS Total_Drug_Quantity
			FROM bronze.FactTreatmentCost
		)
		INSERT INTO silver.FactTreatmentCost
		(
			Encounter_ID,
			Treatment_ID,
			Drug_Cost,
			Surgery_Cost,
			Post_Surgery_Care_Cost,
			Education_Rehab_Cost,
			Hospital_Drug_Quantity,
			Discharge_Drug_Quantity,
			Total_Drug_Quantity
		)
		SELECT *
		FROM Cleaned_Fact_Treatment_Cost;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncate Table silver.FactTreatmentCost: ' + ERROR_MESSAGE();
		END CATCH


		/*
		===========================================================
							silver.FactVitals
		===========================================================
		*/
		BEGIN TRY
			BEGIN TRANSACTION;
		PRINT 'Truncate Table silver.FactVitals';
		Truncate Table silver.FactVitals;
		PRINT 'Inserting data into the silver.FactVitals';
		WITH Cleaned_Fact_Vitals AS
		(
			SELECT
			Encounter_ID,
				HeartRate,
				CASE
					WHEN HeartRate IS NULL
					  OR TRIM(
							REPLACE(
								REPLACE(HeartRate, CHAR(13), ''),
								CHAR(10), ''
							)
						 ) = ''
						THEN 0
					ELSE TRY_CONVERT(
						DECIMAL(18,2),
						TRIM(
							REPLACE(
								REPLACE(HeartRate, CHAR(13), ''),
								CHAR(10), ''
							)
						)
					)
				END AS Clean_HeartRate
			FROM bronze.FactVitals
		)
		Insert into silver.FactVitals
		(
			Encounter_ID,
			HeartRate
		)
		SELECT
			Encounter_ID,
			Clean_HeartRate
		FROM Cleaned_Fact_Vitals;
			COMMIT TRANSACTION;
		END TRY
		BEGIN CATCH
			IF @@TRANCOUNT > 0
				ROLLBACK TRANSACTION;
			PRINT 'Error loading Truncate Table silver.FactVitals: ' + ERROR_MESSAGE();
		END CATCH


END; 
