# QualiMatch - Job Recruitment & Assessment Platform

## Overview

QualiMatch is a web-based recruitment and assessment platform developed using JSP, Servlets, Java, JDBC, HTML, CSS, JavaScript, and MySQL. The platform helps organizations streamline candidate screening by conducting online assessments and automatically evaluating candidate performance.

The system enables candidates to apply for jobs, attend assessments, and receive qualification status based on their scores. HR administrators can manage job postings, assessments, and candidate results efficiently.

---

## Features

### Candidate Module
- User Registration and Login
- View Available Job Openings
- Apply for Jobs
- Read Exam Instructions
- Attend Online Assessment
- Submit Answers Online
- View Qualification Status

### HR/Admin Module
- HR Login
- Manage Job Postings
- Create and Manage Quiz Questions
- View Candidate Responses
- Evaluate Candidate Scores
- View Qualified and Disqualified Candidates

### Assessment System
- Multiple Choice Questions (MCQs)
- Dynamic Question Loading from Database
- Automatic Score Calculation
- Option-wise Marks Allocation
- Result Generation
- Qualification Status Determination

---

## Technology Stack

### Frontend
- HTML
- CSS
- JavaScript
- JSP

### Backend
- Java
- Servlets
- JDBC

### Database
- MySQL

### Server
- Apache Tomcat

---

## Project Workflow

```text
Candidate Login
       │
       ▼
View Available Jobs
       │
       ▼
Apply for Job
       │
       ▼
Instruction Page
       │
       ▼
Quiz Page
       │
       ▼
Submit Answers
       │
       ▼
Score Calculation
       │
       ▼
Qualified / Disqualified
```

---

## Database Structure

### exam_question

Stores assessment questions and marks for each option.

| Field |
|---------|
| question_id |
| question |
| option1 |
| option2 |
| option3 |
| option4 |
| op1_marks |
| op2_marks |
| op3_marks |
| op4_marks |

### user_exam_resp

Stores candidate responses.

| Field |
|---------|
| response_id |
| user_id |
| job_id |
| hr_id |
| q1 - q20 |
| submitted_at |

---

## Scoring Logic

Each option carries different marks.

Example:

| Option | Marks |
|----------|--------|
| Option 1 | 10 |
| Option 2 | 5 |
| Option 3 | 0 |
| Option 4 | -5 |

Total score is calculated based on the selected options.

### Qualification Criteria

```text
Score >= 150  → Qualified
Score < 150   → Disqualified
```

---

## Installation & Setup

### Clone Repository

git clone https://github.com/SwaraliVarghade/qualimatch.git

### Database Setup

1. Create a MySQL database.
2. Import the provided SQL file.
3. Update database credentials in the JDBC configuration.

### Configure Apache Tomcat

1. Import project into Eclipse/NetBeans.
2. Add Apache Tomcat Server.
3. Deploy the project.
4. Run the application.

---

## Future Enhancements

- Resume Upload Feature
- AI-Based Candidate Matching
- Email Notifications
- Advanced Analytics Dashboard
- Online Interview Scheduling
- Role-Based Access Control
- Password Encryption
- JWT Authentication

---

## Learning Outcomes

Through this project, I gained hands-on experience in:

- Java Web Development
- JSP & Servlets
- JDBC Database Connectivity
- Session Management
- CRUD Operations
- Form Handling
- MVC Architecture
- Database Design
- Software Development Lifecycle

---
