# Phase 2: DDL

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
