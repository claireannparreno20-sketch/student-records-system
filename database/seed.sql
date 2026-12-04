
-- =========================================
-- SAMPLE COURSE DATA
-- =========================================

INSERT INTO public.course
(course_code, course_name, description)
VALUES
('IT3120', 'System Integration and Architecture',
 'Study of integrated information systems.'),
('IT3121', 'Application Development and Emerging Technology',
 'Application development and modern technologies.'),
('IT3122', 'Advanced Database Management',
 'Advanced database design and management.'),
('IT3123', 'Networking Area Specialization 3',
 'Networking concepts and practical applications.'),
('IT3124', 'Quantitative Methods',
 'Mathematical and statistical methods in IT.')
ON CONFLICT (course_code) DO NOTHING;
