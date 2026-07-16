-- Total Patients
SELECT COUNT(Patient_ID) AS Total_Patients FROM healthcare_data;

-- Dept wise patient count
SELECT Department, COUNT(Patient_ID) AS Total_Patients_per_Dept FROM healthcare_data 
GROUP BY Department;

-- Most common disease
SELECT Disease, COUNT(Disease) AS Most_common_disease FROM healthcare_data 
GROUP BY Disease 
ORDER BY Most_common_disease DESC LIMIT 1;

-- Avg treatment cost per dept
SELECT Department, AVG(Treatment_Cost) AS Average_Treatment_Cost FROM healthcare_data 
GROUP BY Department 
ORDER BY Average_Treatment_Cost DESC;

-- Patient Load per Doctor
SELECT Doctor_Name, COUNT(*) AS Patient_Load_per_Doctor FROM healthcare_data 
GROUP BY Doctor_Name ORDER BY Patient_Load_per_Doctor DESC;

-- Month patient admission trends
SELECT MONTH(Admission_Date) AS Month, COUNT(Patient_ID) AS Count_of_patients FROM healthcare_data 
GROUP BY Month ORDER BY Month;

-- Insurance vs cash payment analysis
SELECT Payment_Type, (COUNT(*)/(SELECT COUNT(*) FROM healthcare_data)* 100) FROM healthcare_data 
GROUP BY Payment_Type;

-- Patients by Age group
SELECT Age_Group, COUNT(*) AS Patients FROM healthcare_data GROUP BY Age_Group;

-- Patients by Gender
SELECT Gender, COUNT(*) AS Patients FROM healthcare_data GROUP BY Gender;

-- Disease distributions
SELECT Disease, COUNT(*) AS Cases FROM healthcare_data GROUP BY Disease ORDER BY Disease;

-- Hospital Stay Trends
SELECT Length_of_stay, COUNT(*) AS Patients FROM healthcare_data 
GROUP BY Length_of_stay ORDER BY Length_of_stay;

-- Average Hospital stay days
SELECT AVG(Length_of_stay) AS Average_Hospital_Stay_Duration FROM healthcare_data;

-- Department Performance
SELECT Department, COUNT(Patient_ID) AS Patients, SUM(Treatment_Cost) AS Total_Revenue 
FROM healthcare_data 
GROUP BY Department 
ORDER BY Total_Revenue DESC, Patients DESC;

