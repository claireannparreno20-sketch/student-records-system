
-- =========================================
-- STUDENT RECORDS VIEW
-- =========================================

CREATE OR REPLACE VIEW public.student_records_view AS
SELECT
    s.student_id,
    s.student_number,
    s.full_name,
    s.email,
    s.program,
    s.year_level,
    c.course_code,
    c.course_name,
    s.created_at
FROM public.students s
LEFT JOIN public.course c
ON s.course_id = c.course_id;
