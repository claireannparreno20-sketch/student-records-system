
-- =========================================
-- DATABASE TRIGGERS
-- =========================================

ALTER TABLE public.students
ADD COLUMN IF NOT EXISTS updated_at TIMESTAMPTZ
DEFAULT NOW();

CREATE OR REPLACE FUNCTION public.update_student_timestamp()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS student_updated_at
ON public.students;

CREATE TRIGGER student_updated_at
BEFORE UPDATE ON public.students
FOR EACH ROW
EXECUTE FUNCTION public.update_student_timestamp();
