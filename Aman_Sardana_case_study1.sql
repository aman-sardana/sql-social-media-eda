/* Part 1. 
This is my first case study. 
SOURCE: https://www.kaggle.com/datasets/thedrzee/student-social-media-and-relationships
*/

/* Part 2: EDA queries */ 

USE case_study;

-- 1. What's in the table? 
SELECT *
FROM students_social_media_addiction
LIMIT 100;

/* There are 13 columns: 
Student_ID: Integer - Unique respondent identifier
Age: Integer - Age in years
Gender: Categorical - Male or Female
Academic_Level: Categorical - High School / Undergraduate / Graduate
Country: Categorical - Country of residence
Avg_Daily_Usage_Hours: Float - Average hours per day spent on social media
Most_Used_Platform: Categorical - Primary platform used (Instagram, Facebook, TikTok, etc.)
Affects_Academic_Performance: Boolean - Self-reported impact of social media on academics (Yes/No)
Sleep_Hours_Per_Night: Float - Average number of sleep hours per night
Mental_Health_Score: Integer - Self-rated mental health score (1 = Poor, 10 = Excellent)
Relationship_Status: Categorical - Single / In Relationship / Complicated
Conflicts_Over_Social_Media: Integer - Number of relationship conflicts caused by social media
Addicted_Score:	Integer - Social media addiction score (1 = Low, 10 = High)

There are 750 total records
*/


-- 2. What does one row represent? 

SELECT COUNT(Student_ID) AS total_studentid
FROM students_social_media_addiction; -- 705

SELECT COUNT(DISTINCT(Student_ID)) AS total_distinct_studentid
FROM students_social_media_addiction;
 -- 705 meaning that there are 0 duplicate student IDs and every row is unique.

SELECT COUNT(*) AS null_students
FROM students_social_media_addiction
WHERE Student_ID IS NULL; -- 0 null students

-- each row represents a unique student because there 
-- are no duplicates and 0 null students.

-- 3. What are table dimensions?

DESCRIBE students_social_media_addiction;

/* There are 13 columns: 
Student_ID: Integer - Unique respondent identifier
Age: Integer - Age in years
Gender: Categorical - Male or Female
Academic_Level: Categorical - High School / Undergraduate / Graduate
Country: Categorical - Country of residence
Avg_Daily_Usage_Hours: Float - Average hours per day spent on social media
Most_Used_Platform: Categorical - Primary platform used (Instagram, Facebook, TikTok, etc.)
Affects_Academic_Performance: Boolean - Self-reported impact of social media on academics (Yes/No)
Sleep_Hours_Per_Night: Float - Average number of sleep hours per night
Mental_Health_Score: Integer - Self-rated mental health score (1 = Poor, 10 = Excellent)
Relationship_Status: Categorical - Single / In Relationship / Complicated
Conflicts_Over_Social_Media: Integer - Number of relationship conflicts caused by social media
Addicted_Score:	Integer - Social media addiction score (1 = Low, 10 = High)
*/

SELECT COUNT(*)
FROM students_social_media_addiction; 
-- 705 rows where each row is representing a unqiue student

-- 4. What values can each column take? (Pick at least 3)
-- I dont know how many social media platforms are part of the dataset.
-- I also do not know which countries are a part of the dataset.

SELECT DISTINCT(Gender)
FROM students_social_media_addiction; -- Either male or female

SELECT DISTINCT(Academic_Level) 
FROM students_social_media_addiction;
-- Undergraduate, Graduate, High School

SELECT DISTINCT(Most_Used_Platform) 
FROM students_social_media_addiction
LIMIT 100; 
-- many well known social media platforms. But now it makes me wonder 
-- how many platforms are actually a part of the dataset.

SELECT COUNT(DISTINCT(Most_Used_Platform)) AS socialmediaplatform_count
FROM students_social_media_addiction; -- 12 unqiue most used paltforms

SELECT DISTINCT(Country)
FROM students_social_media_addiction; 
-- many well known countries. But now it makes me wonder 
-- how many countries are actually a part of the dataset.

SELECT COUNT(DISTINCT(Country)) AS country_count
FROM students_social_media_addiction; -- 110 different countries!
-- there are only 705 students and 110 different countries
-- that means that there are about 6-7 students per country which also means
-- there is a chance that some countries might have a very small sample size

SELECT DISTINCT(Relationship_Status)
FROM students_social_media_addiction; 
-- In Relationship, Single, Complicated

-- 5. Check min/max of dates, for understanding, and for any errors
-- in the context of my dataset there is no column containing any dates
-- so i will check for any extreme values in other columns

SELECT 
	MIN(Avg_Daily_Usage_Hours) AS min_daily_use,
    MAX(Avg_Daily_Usage_Hours) AS max_daily_use
FROM students_social_media_addiction;
-- This is between the range of 0 - 24 hours so the values look fine.

SELECT 
	MIN(Sleep_Hours_Per_Night) AS min_sleep_hours,
    MAX(Sleep_Hours_Per_Night) AS max_sleep_hours
FROM students_social_media_addiction;
-- This is between the range of 0 - 24 hours so the values look fine.

SELECT 
	MIN(Mental_Health_Score) AS min_mental_health,
    MAX(Mental_Health_Score) AS max_mental_health
FROM students_social_media_addiction;
-- Range of 0 - 10 so the values look fine.
-- Confirms that the Mental_Health_Score is out of 10.

SELECT 
	MIN(Conflicts_Over_Social_Media) AS min_conflicts,
    MAX(Conflicts_Over_Social_Media) AS max_conflicts
FROM students_social_media_addiction;
-- Number of conflicts over social media are mainly in the range of 0 - 5.
-- range of 0 - 5 so the values look fine.

SELECT 
	MIN(Addicted_Score) AS min_addicted_score,
    MAX(Addicted_Score) AS max_addicted_score
FROM students_social_media_addiction;
-- Range of 0 - 10 so the values look fine.
-- Confirms that the Addicted_Score is out of 10.

-- 6. Check for any duplicates, DISTINCT
SELECT COUNT(DISTINCT(Student_ID)) AS total_distinct_studentid
FROM students_social_media_addiction;
 -- 705 meaning that there are no duplicate student IDs and every row is unique

-- 7. Check for any missing values: NULLS
-- Check at least one column

SELECT COUNT(*) AS null_students
FROM students_social_media_addiction
WHERE Student_ID IS NULL; -- 0 null students

SELECT COUNT(*) AS null_age
FROM students_social_media_addiction
WHERE Age IS NULL; -- 0 null age

SELECT COUNT(*) AS null_gender
FROM students_social_media_addiction
WHERE Gender IS NULL; -- 0 null gender

SELECT COUNT(*) AS null_academic_level
FROM students_social_media_addiction
WHERE Academic_Level IS NULL; -- 0 null academic level

SELECT COUNT(*) AS null_country
FROM students_social_media_addiction
WHERE Country IS NULL; -- 0 null country

SELECT COUNT(*) AS null_avg_daily_usage_hours
FROM students_social_media_addiction
WHERE Avg_Daily_Usage_Hours IS NULL; -- 0 null Avg_Daily_Usage_Hours

SELECT COUNT(*) AS null_Most_Used_Platform
FROM students_social_media_addiction
WHERE Most_Used_Platform IS NULL; -- 0 null Most_Used_Platform

SELECT COUNT(*) AS null_Affects_Academic_Performance
FROM students_social_media_addiction
WHERE Affects_Academic_Performance IS NULL; 
-- 0 null Affects_Academic_Performance

SELECT COUNT(*) AS null_Sleep_Hours_Per_Night
FROM students_social_media_addiction
WHERE Sleep_Hours_Per_Night IS NULL; -- 0 null Sleep_Hours_Per_Night

SELECT COUNT(*) AS null_Mental_Health_Score
FROM students_social_media_addiction
WHERE Mental_Health_Score IS NULL; -- 0 null Mental_Health_Score

SELECT COUNT(*) AS null_Relationship_Status
FROM students_social_media_addiction
WHERE Relationship_Status IS NULL; -- 0 null Relationship_Status

SELECT COUNT(*) AS null_Conflicts_Over_Social_Media
FROM students_social_media_addiction
WHERE Conflicts_Over_Social_Media IS NULL; 
-- 0 null Conflicts_Over_Social_Media

SELECT COUNT(*) AS null_Addicted_Score
FROM students_social_media_addiction
WHERE Addicted_Score IS NULL; -- 0 null Addicted_Score

/* Part 3: Explore more: 
What questions do you have about this dataset? 
What are you curious about? 
What insights could you find? 
Write at least 3 queries to discover something new */  

-- Q1 do students that say social media negatively hurts academics use it
-- more and have a higher addiction?

SELECT
	Affects_Academic_Performance,
    AVG(Addicted_Score) AS avg_addiction,
    AVG(Avg_Daily_Usage_Hours) AS avg_usage
FROM students_social_media_addiction
GROUP BY Affects_Academic_Performance;
-- students that say that social media affects academic performance have a
-- higher avg addiction score and also use social media by about 2 hours
-- as compared to the students who said it does not affect their academic
-- performance. there is a relationship between higher social media
-- usage, addiction and negative academic performance.

-- Q2 Does more usage of social media lead to reduced sleep?

SELECT
	AVG(Sleep_Hours_Per_Night) AS avg_sleep,
	Avg_Daily_Usage_Hours
FROM students_social_media_addiction
GROUP BY Avg_Daily_Usage_Hours
ORDER BY Avg_Daily_Usage_Hours;
-- there seems to be an inverse relationship between the sleep and usage hours
-- as the usage hours increases, the sleep hours decrease.
-- this makes me wonder if theres a inverse relationship between sleep
-- and addiction score
SELECT
	Sleep_Hours_Per_Night,
    AVG(Addicted_Score) AS avg_addiction
FROM students_social_media_addiction
GROUP BY Sleep_Hours_Per_Night
ORDER BY Sleep_Hours_Per_Night;
-- this confirms that there is an inverse relationship between sleep and,
-- addiction.
-- as the addiction score increases the sleep per night reduces.

-- Q3 Is there a relationship between addiction score and relationship
-- conflicts?

SELECT
	Addicted_Score,
    AVG(Conflicts_Over_Social_Media) AS avg_conflict
FROM students_social_media_addiction
GROUP BY Addicted_Score
ORDER BY Addicted_Score DESC;
-- people with higher addiction scores tend to have more conflicts

-- Q4 Which social media platform has the highest addiction score?

SELECT
	Most_Used_Platform,
    AVG(Addicted_Score) AS avg_addiction_score
FROM students_social_media_addiction
GROUP BY Most_Used_Platform
ORDER BY avg_addiction_score DESC;
-- Whatsapp has the highest addiction score
-- this could also be because the number of whatsapp users is less which
-- affects the average

SELECT 
    Most_Used_Platform,
    COUNT(*) AS number_of_users
FROM students_social_media_addiction
GROUP BY Most_Used_Platform
ORDER BY number_of_users DESC;

-- 54 whatsapp users 
-- this is a smaller sample size compare to instagram, tiktok, and facebook.
-- so this suggests that the average is affected because the sample size 
-- of whatsapp is small 

-- this also makes me wonder which social media platforms are popular with
-- different academic levels

-- Q5 Which social media platforms are popular with different academic levels?

SELECT 
	Academic_Level,
    Most_Used_Platform,
    COUNT(*) AS student_count
FROM students_social_media_addiction
GROUP BY 
	Academic_Level,
	Most_Used_Platform
ORDER BY Academic_Level, student_count DESC;
-- among high school students, instagram is the most popular 
-- followed by tiktok and snapchat
-- among undergrad students, instagram is the most popular
-- followed by tiktok and facebook
-- among grad students, facebook is the most popular
-- followed by instagram and tiktok
-- this tells me that instagram is more popular with younger students
-- and facebook is more popular with grad students
-- I thought that linkedin would have made the top 3 platforms for grad students

-- Q6 Which academic level has the highest number of addicted students?

SELECT
	Academic_Level,
    COUNT(*) AS most_addicted_students
FROM students_social_media_addiction
WHERE Addicted_Score >= 8
GROUP BY Academic_Level
ORDER BY most_addicted_students DESC;
-- undergraduate students have the highest number of addicted students
-- as compared to graduate and high school students
-- but could the sample size difference of these academic levels be a
-- cause of this?
SELECT
	Academic_Level,
	COUNT(*) AS student_count
FROM students_social_media_addiction
GROUP BY Academic_Level
ORDER BY student_count DESC;
-- undergraduate has the highest sample size (353) as compared to graduate (325)
-- and high school (27). Therefore this could be affecting the number of
-- addicted students.