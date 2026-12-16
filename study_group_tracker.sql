-- Phase 2: DDL

CREATE TABLE students (
  student_id INT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  created_at TIMESTAMP NOT NULL
);

CREATE TABLE courses (
  course_id INT PRIMARY KEY,
  course_code VARCHAR(10) NOT NULL UNIQUE,
  course_name VARCHAR(100) NOT NULL,
  semester VARCHAR(20) NOT NULL
);

CREATE TABLE enrollments (
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  enrolled_on DATE NOT NULL,
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE study_groups (
  group_id INT PRIMARY KEY,
  course_id INT NOT NULL,
  group_name VARCHAR(100) NOT NULL,
  created_on DATE NOT NULL,
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE group_members (
  group_id INT NOT NULL,
  student_id INT NOT NULL,
  joined_on DATE NOT NULL,
  PRIMARY KEY (group_id, student_id),
  FOREIGN KEY (group_id) REFERENCES study_groups(group_id),
  FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE TABLE sessions (
  session_id INT PRIMARY KEY,
  group_id INT NOT NULL,
  session_date DATE NOT NULL,
  start_time TIME NOT NULL,
  location VARCHAR(100) NOT NULL,
  topic VARCHAR(150) NOT NULL,
  FOREIGN KEY (group_id) REFERENCES study_groups(group_id)
);

CREATE TABLE attendance (
  session_id INT NOT NULL,
  student_id INT NOT NULL,
  status VARCHAR(10) NOT NULL CHECK (status IN ('present', 'late', 'absent')),
  PRIMARY KEY (session_id, student_id),
  FOREIGN KEY (session_id) REFERENCES sessions(session_id),
  FOREIGN KEY (student_id) REFERENCES students(student_id)
);
-- Phase 3: DML (Sample Data)

INSERT INTO students VALUES
(1, 'Amara', 'Okafor', 'amara.okafor@lagcc.edu', '2026-08-20 09:00:00'),
(2, 'Diego', 'Ruiz', 'diego.ruiz@lagcc.edu', '2026-08-20 09:05:00'),
(3, 'Priya', 'Shah', 'priya.shah@lagcc.edu', '2026-08-21 10:00:00'),
(4, 'Marcus', 'Lee', 'marcus.lee@lagcc.edu', '2026-08-22 11:30:00'),
(5, 'Lena', 'Fischer', 'lena.fischer@lagcc.edu', '2026-08-22 14:00:00');

INSERT INTO courses VALUES
(1, 'CYB101', 'Intro to Cybersecurity', 'Fall 2026'),
(2, 'CSC120', 'Programming Fundamentals', 'Fall 2026'),
(3, 'MAT201', 'Discrete Mathematics', 'Fall 2026'),
(4, 'NET110', 'Networking Basics', 'Fall 2026');

INSERT INTO enrollments VALUES
(1, 1, '2026-08-25'),
(1, 2, '2026-08-25'),
(2, 1, '2026-08-26'),
(2, 3, '2026-08-26'),
(3, 2, '2026-08-25'),
(3, 4, '2026-08-27'),
(4, 1, '2026-08-28'),
(5, 3, '2026-08-28'),
(5, 4, '2026-08-28');

INSERT INTO study_groups VALUES
(1, 1, 'Cyber Crew', '2026-09-01'),
(2, 2, 'Code Club', '2026-09-01'),
(3, 3, 'Proof Squad', '2026-09-02'),
(4, 4, 'Net Nerds', '2026-09-03');

INSERT INTO group_members VALUES
(1, 1, '2026-09-01'),
(1, 2, '2026-09-01'),
(2, 1, '2026-09-02'),
(2, 3, '2026-09-02'),
(3, 2, '2026-09-03'),
(3, 5, '2026-09-03'),
(4, 3, '2026-09-04');

INSERT INTO sessions VALUES
(1, 1, '2026-09-08', '18:00', 'Library Room 201', 'Threat modeling basics'),
(2, 1, '2026-09-15', '18:00', 'Library Room 201', 'Network protocols'),
(3, 2, '2026-09-09', '17:30', 'Lab 3B', 'Loops and arrays'),
(4, 3, '2026-09-10', '12:00', 'Study Lounge', 'Proof by induction'),
(5, 4, '2026-09-11', '14:00', 'Lab 1A', 'Subnetting'),
(6, 1, '2026-09-22', '18:00', 'Library Room 201', 'Firewall rules');

INSERT INTO attendance VALUES
(1, 1, 'present'),
(1, 2, 'late'),
(2, 1, 'present'),
(2, 2, 'absent'),
(3, 1, 'present'),
(3, 3, 'present'),
(4, 2, 'absent'),
(4, 5, 'late'),
(5, 3, 'present'),
(6, 1, 'absent'),
(6, 2, 'present');

-- Phase 3: Complex Queries

-- Query 1: Attendance rate per student per group
SELECT
  st.first_name,
  sg.group_name,
  COUNT(*) AS sessions_logged,
  SUM(CASE WHEN a.status IN ('present', 'late') THEN 1 ELSE 0 END) AS sessions_attended,
  ROUND(100.0 * SUM(CASE WHEN a.status IN ('present', 'late') THEN 1 ELSE 0 END) / COUNT(*), 1) AS attendance_pct
FROM attendance a
JOIN students st ON st.student_id = a.student_id
JOIN sessions se ON se.session_id = a.session_id
JOIN study_groups sg ON sg.group_id = se.group_id
GROUP BY st.student_id, st.first_name, sg.group_id, sg.group_name
ORDER BY attendance_pct DESC;

-- Query 2: Enrolled students not in a study group for their course
SELECT
  st.first_name,
  c.course_code
FROM enrollments e
JOIN students st ON st.student_id = e.student_id
JOIN courses c ON c.course_id = e.course_id
LEFT JOIN study_groups sg ON sg.course_id = e.course_id
LEFT JOIN group_members gm
  ON gm.group_id = sg.group_id
  AND gm.student_id = e.student_id
WHERE gm.student_id IS NULL;

-- Query 3: Course summary of groups, sessions, and absences
SELECT
  c.course_code,
  COUNT(DISTINCT sg.group_id) AS num_groups,
  COUNT(DISTINCT se.session_id) AS num_sessions,
  SUM(CASE WHEN a.status = 'absent' THEN 1 ELSE 0 END) AS total_absences
FROM courses c
LEFT JOIN study_groups sg ON sg.course_id = c.course_id
LEFT JOIN sessions se ON se.group_id = sg.group_id
LEFT JOIN attendance a ON a.session_id = se.session_id
GROUP BY c.course_id, c.course_code
ORDER BY total_absences DESC;
