
-- =========================================
-- STUDENT RECORDS SYSTEM QUERIES
-- =========================================

-- DISPLAY ALL STUDENTS
SELECT * FROM public.students;

-- DISPLAY ALL COURSES
SELECT * FROM public.course;

-- SEARCH STUDENT BY NAME
SELECT *
FROM public.students
WHERE full_name ILIKE '%Claire%';

-- DISPLAY STUDENTS WITH THEIR COURSES
SELECT
    students.student_id,
    students.student_number,
    students.full_name,
    students.program,
    course.course_name
FROM public.students
LEFT JOIN public.course
ON students.course_id = course.course_id;

-- COUNT TOTAL STUDENTS
SELECT COUNT(*) AS total_students
FROM public.students;

-- COUNT TOTAL COURSES
SELECT COUNT(*) AS total_courses
FROM public.course;
