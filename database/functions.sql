
-- =========================================
-- DATABASE FUNCTIONS
-- =========================================

CREATE OR REPLACE FUNCTION public.get_total_students()
RETURNS BIGINT
LANGUAGE SQL
STABLE
AS $$
    SELECT COUNT(*)
    FROM public.students;
$$;
