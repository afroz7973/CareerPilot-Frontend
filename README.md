# CareerPilot AI

An AI-powered campus recruitment platform built with **Flutter**, **Node.js**, **Express**, and **MongoDB** that connects students with recruiters while integrating AI features such as Resume Analysis and Interview Question Generation.

---

# Overview

CareerPilot AI is a full-stack recruitment platform designed to simplify campus hiring. Students can explore jobs, apply for positions, analyze resumes using AI, and generate personalized interview questions. Recruiters can create job postings, manage listings, and review applications from candidates.

The application follows a clean architecture with Flutter Bloc for state management and a secure JWT-based authentication system on the backend.

---

# Features

## Authentication

* JWT Authentication
* Role-based Login (Student & Recruiter)
* Secure token storage
* Logout functionality

## Student Features

* Browse available jobs
* View complete job details
* Apply for jobs
* Track submitted applications
* AI Resume Analyzer
* AI Interview Question Generator

## Recruiter Features

* Recruiter Dashboard
* Post new jobs
* View all posted jobs
* Manage student applications

## AI Features

* Resume analysis using AI
* Technical interview question generation
* HR interview question generation
* Behavioral interview question generation

---

# Tech Stack

### Frontend

* Flutter
* Dart
* Flutter Bloc
* Dio
* Go Router
* Flutter Secure Storage

### Backend

* Node.js
* Express.js
* MongoDB Atlas
* Mongoose
* JWT Authentication
* Multer
* PDF Parser

### AI

* Groq LLM (Llama)
* Resume Analysis
* Interview Question Generation

### Deployment

* Backend: Render
* Database: MongoDB Atlas

---

# Architecture

```
                Flutter App
                      │
          Flutter Bloc + Dio
                      │
           REST API (Express.js)
                      │
      ┌───────────────┼───────────────┐
      │               │               │
 Authentication     AI APIs       Job APIs
      │               │               │
      └───────────────┼───────────────┘
                      │
                 MongoDB Atlas
```

---

# Screenshots

## Screenshots

### Login Screen
![Login Screen](careerpilot_frontend/login.png)

### Register Screen
![Register Screen](careerpilot_frontend/regsiter.png)

### Student Dashboard
![Student Dashboard](careerpilot_frontend/student_dashboard.png)

### Browse Jobs
![Browse Jobs](careerpilot_frontend/browse_job.png)

### AI Interview Questions
![Interview Questions](careerpilot_frontend/Interview_question.png)

### Recruiter Dashboard
![Recruiter Dashboard](C:\CareerPilot AI\careerpilot_frontend\recruiter_dashboard.png)

### Post Job
![Post Job](careerpilot_frontend/job_post.png)

---

# Demo Video

Record a 3–5 minute walkthrough covering:

### Student

* Register/Login
* Browse Jobs
* Apply to a Job
* View My Applications
* Upload Resume
* Generate Interview Questions

### Recruiter

* Login
* Post a Job
* View Posted Jobs
* Manage Applications

Upload the video as **Unlisted** on YouTube and place the link here.

Example:

```
https://youtu.be/your-demo-link
```

---

# Installation

## Clone Repository

```bash
git clone https://github.com/afroz7973/CareerPilot-Backend.git
```

Frontend

```bash
git clone https://github.com/afroz7973/CareerPilot-Frontend.git
```

---

## Backend Setup

```bash
cd backend

npm install

npm start
```

Create a `.env` file:

```env
PORT=5000

MONGODB_URI=your_mongodb_uri

ACCESS_TOKEN_SECRET=your_access_secret

REFRESH_TOKEN_SECRET=your_refresh_secret

GROQ_API_KEY=your_groq_api_key
```

---

## Frontend Setup

```bash
flutter pub get

flutter run
```

Update the backend URL inside:

```
lib/core/api/api_client.dart
```

---

# Backend

### Authentication

* Register
* Login
* Refresh Token
* Logout

### Student

* Update Profile
* View Profile

### Recruiter

* Post Jobs
* View Recruiter Jobs
* Manage Applications

### Jobs

* Browse Jobs
* Create Job
* Update Job
* Delete Job

### Applications

* Apply to Job
* View My Applications
* View Applications for Recruiter

### AI

* Resume Analysis
* Interview Question Generation

---

# API

| Method | Endpoint                         | Description                  |
| ------ | -------------------------------- | ---------------------------- |
| POST   | /auth/register                   | Register User                |
| POST   | /auth/login                      | Login                        |
| POST   | /auth/logout                     | Logout                       |
| GET    | /jobs                            | Browse Jobs                  |
| GET    | /jobs/my                         | Recruiter Jobs               |
| POST   | /jobs                            | Create Job                   |
| POST   | /applications/:jobId             | Apply for Job                |
| GET    | /applications/my                 | Student Applications         |
| GET    | /applications/job/:jobId         | Recruiter Applications       |
| POST   | /ai/analyze-resume               | Resume Analysis              |
| POST   | /ai/generate-interview-questions | Generate Interview Questions |

---

# Folder Structure

```
CareerPilot AI

backend/
│
├── config/
├── controllers/
├── middleware/
├── models/
├── routes/
├── services/
├── uploads/
└── server.js

frontend/
│
├── core/
├── features/
│   ├── auth/
│   ├── jobs/
│   ├── recruiter/
│   ├── applications/
│   ├── ai/
│   └── student/
├── main.dart
└── pubspec.yaml
```

---

# Future Improvements

* Company profile pages
* Resume scoring with detailed feedback
* AI job recommendations
* Email notifications
* Saved jobs
* Interview scheduling
* Admin dashboard
* Chat between recruiter and student
* Real-time notifications
* Dark mode
* Cloud resume storage
* Docker deployment
* CI/CD pipeline
* Unit and integration testing

---

# Author

**Afroj Alam**

B.Tech Computer Science Engineering

Flutter Developer | Full Stack Developer | AI/ML Enthusiast

GitHub: https://github.com/afroz7973
