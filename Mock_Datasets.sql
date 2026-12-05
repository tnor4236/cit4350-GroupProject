Mock Datasets
USE `create_tables.sql`;

-- 1. Student
INSERT INTO `Student` (`StudentID`, `CollegeYear`, `WellBeingRating`) VALUES
  ('S001', 'Freshman', 'High'),
  ('S002', 'Sophomore', 'Moderate'),
  ('S003', 'Junior', 'High'),
  ('S004', 'Senior', 'Low'),
  ('S005', 'Freshman', 'Moderate'),
  ('S006', 'Junior', 'High'),
  ('S007', 'Senior', 'Moderate'),
  ('S008', 'Sophomore', 'High'),
  ('S009', 'Freshman', 'Low'),
  ('S010', 'Graduate', 'High');

-- 2. ExerciseTypes
INSERT INTO `ExerciseTypes` (`ExerciseID`, `ExerciseName`) VALUES
  ('EX01', 'Running'),
  ('EX02', 'Cycling'),
  ('EX03', 'Swimming'),
  ('EX04', 'Weightlifting'),
  ('EX05', 'Yoga'),
  ('EX06', 'Pilates'),
  ('EX07', 'Jogging'),
  ('EX08', 'Rowing'),
  ('EX09', 'Walking'),
  ('EX10', 'Hiking');

-- 3. StudentExerciseRecords
INSERT INTO `StudentExerciseRecords` (`StudentID`, `ExerciseID`, `DaysPerWeek`, `MinutesPerSession`) VALUES
  ('S001', 'EX01', 4, 35),
  ('S001', 'EX05', 2, 45),
  ('S002', 'EX02', 3, 45),
  ('S002', 'EX04', 2, 50),
  ('S003', 'EX03', 5, 40),
  ('S003', 'EX06', 2, 35),
  ('S004', 'EX04', 3, 60),
  ('S005', 'EX05', 4, 50),
  ('S006', 'EX06', 3, 40),
  ('S007', 'EX07', 4, 30),
  ('S008', 'EX08', 5, 45),
  ('S009', 'EX09', 2, 25),
  ('S010', 'EX10', 4, 90);

-- 4. SelfCareTypes
INSERT INTO `SelfCareTypes` (`SelfCareID`, `ActivityName`) VALUES
  (1, 'Meditation'),
  (2, 'Journaling'),
  (3, 'Stretching'),
  (4, 'Breathwork'),
  (5, 'Walk Outdoors'),
  (6, 'Reading'),
  (7, 'Gratitude Log'),
  (8, 'Digital Detox'),
  (9, 'Tea & Rest'),
  (10, 'Mindfulness');

-- 5. SelfCareLog
INSERT INTO `SelfCareLog` (`StudentID`, `SelfCareID`, `Frequency`) VALUES
  ('S001', 1, 'Daily'),
  ('S002', 2, '4x per week'),
  ('S003', 3, 'Daily'),
  ('S004', 4, '2x per week'),
  ('S005', 5, '5x per week'),
  ('S006', 6, 'Daily'),
  ('S007', 7, '3x per week'),
  ('S008', 8, '4x per week'),
  ('S009', 9, '2x per week'),
  ('S010', 10, 'Daily');

-- 6. SleepLog
INSERT INTO `SleepLog` (`SleepID`, `StudentID`, `SleepPeriod`, `AverageHours`) VALUES
  (1, 'S001', 'Night', 7.5),
  (2, 'S002', 'Night', 6.8),
  (3, 'S003', 'Night', 8.0),
  (4, 'S004', 'Late Night', 5.5),
  (5, 'S005', 'Night', 7.2),
  (6, 'S006', 'Night', 7.8),
  (7, 'S007', 'Night', 6.5),
  (8, 'S008', 'Night', 8.2),
  (9, 'S009', 'Irregular', 5.8),
  (10, 'S010', 'Night', 7.6);

-- Question: What types of exercise are most common among college students?
-- This query gets the ExerciseID, name and count of exercises so that the most common exercises among students can be determined
SELECT et.`ExerciseID`, `ExerciseName`, COUNT(ser.`StudentID`) AS StudentExerciseCount
FROM `ExerciseTypes` AS et
LEFT JOIN `StudentExerciseRecords` AS ser
  ON et.`ExerciseID` = ser.`ExerciseID`
GROUP BY et.`ExerciseID`, `ExerciseName`
ORDER BY `StudentExerciseCount` DESC, `ExerciseName` ASC;

-- Question: How often do students practice selfcare activities?
-- This query gets the StudentID, name and frequency of selfcare activities so that the frequency of activities that students 
-- particpate in can be determined
SELECT scl.`StudentID`, sct.`ActivityName`, scl.`Frequency`
FROM `SelfCareLog` AS scl
INNER JOIN `SelfCareTypes` AS sct
  ON scl.`SelfCareID` = sct.`SelfCareID`
ORDER BY
  CASE scl.`Frequency`
    WHEN 'Daily' THEN 1
    WHEN '5x per week' THEN 2
    WHEN '4x per week' THEN 3
    WHEN '3x per week' THEN 4
    WHEN '2x per week' THEN 5
    ELSE 99
  END ASC,
  scl.`StudentID` ASC;

-- Question: Do students who get more sleep report better overall well-being?
-- This query gets the well-being rating, an average of the sleep hours, and the count of sleep ID to determine the amount 
-- of students with each well-being rating and their average hours of sleep. This will show any correlation between average sleep
-- and a student's well-being
SELECT s.`WellBeingRating`, ROUND(AVG(sl.`AverageHours`), 1) AS AvgSleepHours, COUNT(sl.`SleepID`) AS LogCount
FROM `Student` AS s
INNER JOIN `SleepLog` AS sl
  ON s.`StudentID` = sl.`StudentID`
GROUP BY s.`WellBeingRating`
ORDER BY
  CASE s.`WellBeingRating`
    WHEN 'High' THEN 1
    WHEN 'Moderate' THEN 2
    WHEN 'Low' THEN 3
    ELSE 99
  END ASC;
