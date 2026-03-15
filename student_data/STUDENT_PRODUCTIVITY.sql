use studuent_data;

ALTER TABLE student_productivity_distraction_dataset_20000 
RENAME student_productivity;

SELECT * 
FROM student_productivity
WHERE SLEEP_HOURS > 8;

SELECT age, study_hours_per_day, final_grade
FROM student_productivity;

SELECT attendance_percentage,exercise_minutes,student_id, final_grade,age, study_hours_per_day,social_media_hours
FROM student_productivity
ORDER BY final_grade DESC
LIMIT 10;

SELECT AVG(final_grade) AS avg_grade
FROM student_productivity;

SELECT gender, AVG(final_grade) AS avg_grade
FROM student_productivity
GROUP BY gender;

SELECT age, AVG(final_grade) AS avg_grade
FROM student_productivity
GROUP BY age
ORDER BY avg_grade DESC;


SELECT 
    study_hours_per_day,
    AVG(final_grade) AS avg_grade
FROM student_productivity
GROUP BY study_hours_per_day
ORDER BY study_hours_per_day DESC;


SELECT AVG(final_grade)
FROM student_productivity
WHERE stress_level >= 8;

SELECT 
    student_id,
    productivity_score,
    RANK() OVER (ORDER BY productivity_score DESC) AS productivity_rank
FROM student_productivity;

SELECT *
FROM student_productivity
WHERE study_hours_per_day > (
    SELECT AVG(study_hours_per_day)
    FROM student_productivity
);
SELECT AVG(study_hours_per_day) AS AVG
FROM student_productivity;