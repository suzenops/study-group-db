# Study Group Tracker

A PostgreSQL database for managing university study groups: students, courses, study groups, sessions, and attendance.

## Files

- `study_group_tracker.sql`: table creation, sample data, and queries
- `study_group_tracker.dbml`: schema in DBML format
- `erd.pdf`: ERD diagram

## How to Run

1. Go to https://dbfiddle.uk
2. Choose Postgres and version 16
3. Click clear
4. Paste the contents of `study_group_tracker.sql`
5. Click run

## Queries

1. Attendance rate per student per group
2. Enrolled students without a study group
3. Course summary of groups, sessions, and absences
