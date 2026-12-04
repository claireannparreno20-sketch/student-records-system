
-- =========================================
-- ROW LEVEL SECURITY POLICIES
-- =========================================

ALTER TABLE public.students ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.course ENABLE ROW LEVEL SECURITY;

-- AUTHENTICATED USERS CAN VIEW STUDENTS
CREATE POLICY "Authenticated users can view students"
ON public.students
FOR SELECT
TO authenticated
USING (true);

-- AUTHENTICATED USERS CAN INSERT STUDENTS
CREATE POLICY "Authenticated users can insert students"
ON public.students
FOR INSERT
TO authenticated
WITH CHECK (true);

-- AUTHENTICATED USERS CAN UPDATE STUDENTS
CREATE POLICY "Authenticated users can update students"
ON public.students
FOR UPDATE
TO authenticated
USING (true)
WITH CHECK (true);

-- AUTHENTICATED USERS CAN DELETE STUDENTS
CREATE POLICY "Authenticated users can delete students"
ON public.students
FOR DELETE
TO authenticated
USING (true);

-- AUTHENTICATED USERS CAN VIEW COURSES
CREATE POLICY "Authenticated users can view courses"
ON public.course
FOR SELECT
TO authenticated
USING (true);
