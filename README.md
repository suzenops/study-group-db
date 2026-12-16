# study-group-db
# Study Group Tracker

Study Group Tracker is a database backend for managing university study groups. It tracks students, the courses they're enrolled in, the study groups formed for each course, and the sessions and attendance records for each group. The schema uses three junction tables to handle many-to-many relationships and is normalized to third normal form.

## Project Structure

- `study_group_tracker.sql`: the complete script with table creation (DDL), sample data (DML), and analytical queries
- `study_group_tracker.dbml`: the database schema in DBML format
- `erd.pdf`: a PDF export of the ERD canvas

## Schema Overview

| Table | Purpose |
|---|---|
| `students` | Student contact information |
| `courses` | Course codes, names, and semesters |
| `enrollments` | Junction table linking students to courses |
| `study_groups` | Groups formed for a specific course |
| `group_members` | Junction table linking students to study groups |
| `sessions` | Meetings held by a study group |
| `attendance` | Junction table recording each student's status at each session |

## How to Run

1. Create a new database:

   ```sql
   CREATE DATABASE study_group_tracker;
   ```

2. Connect to the new database.

3. Run the full script:

   ```bash
   psql -U your_username -d study_group_tracker -f study_group_tracker.sql
   ```

   Or open `study_group_tracker.sql` in pgAdmin or DBeaver and execute it.

4. Check that the tables were created:

   ```sql
   \dt
   ```

   You should see seven tables.

5. Run any of the three analytical queries at the bottom of the script
