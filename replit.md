# Workspace

## Overview

pnpm workspace monorepo using TypeScript. EduExam — a K-12 examination platform supporting CBSE, ICSE, SSC, IB boards with multi-role users (admin, principal, teacher, student).

## Stack

- **Monorepo tool**: pnpm workspaces
- **Node.js version**: 24
- **Package manager**: pnpm
- **TypeScript version**: 5.9
- **API framework**: Express 5
- **Database**: PostgreSQL + Drizzle ORM
- **Validation**: Zod (`zod/v4`), `drizzle-zod`
- **API codegen**: Orval (from OpenAPI spec)
- **Build**: esbuild (CJS bundle)
- **Frontend**: React + Vite + TailwindCSS + React Query + Wouter

## Key Commands

- `pnpm run typecheck` — full typecheck across all packages
- `pnpm run build` — typecheck + build all packages
- `pnpm --filter @workspace/api-spec run codegen` — regenerate API hooks and Zod schemas from OpenAPI spec
- `pnpm --filter @workspace/db run push` — push DB schema changes (dev only)
- `pnpm --filter @workspace/api-server run dev` — run API server locally

## Artifacts

- `artifacts/api-server` — Express API server on port 8080, path `/api`
- `artifacts/exam-platform` — Vite React frontend, path `/`

## Database Schema (lib/db/src/schema/)

### users
- id, name, email, passwordHash, role (admin/principal/teacher/student)
- boardId, classId — curriculum references for students
- phone (optional), rollNumber (optional)
- school (optional — null means independent/anonymous learner)
- country (optional), state (optional)
- isActive, createdAt

### curriculum
- boardsTable — exam boards (CBSE, ICSE, SSC, IB)
- classesTable — grades/classes per board
- subjectsTable, chaptersTable, conceptsTable — curriculum hierarchy

### questions
- text, type (mcq/true_false/short_answer/long_answer)
- options stored as JSON string in text column (parsed on all GET endpoints)
- correctAnswer, explanation, reason (answer rationale), imageUrl
- marks, difficulty (easy/intermediate/hard), level (1–5 numeric), timeSeconds
- questionNumber (teacher-assigned or system-generated), testType (neet/jee/jee_adv/board_exam/etc)
- boardId, classId, subjectId, chapterId, conceptId (subtopic), teacherId
- Math equations stored as LaTeX strings ($...$ inline, $$...$$ block), rendered with KaTeX on frontend
- Bulk import: POST /questions/parse-docx (multipart .docx upload via mammoth)
  - Supports horizontal format (first row = column headers) AND vertical format (each row = a field, EduExam template)
  - Vertical format field order: questionNumber, testType, board, class, subject, chapter, subtopic, level, marks, time, questionType, question, image, option1-4, answer, reason
  - "Answer: 2" → auto-resolved to option text (option number → actual option string)
  - Time parsing: "3 minutes" → 180 seconds, "30 seconds" → 30
  - Returns isDuplicate flag and previousUpload info (SHA-256 file hash checked against docx_uploads table)
- POST /questions/track-upload — records a completed import (fileHash, fileName, rowCount) for duplicate detection
- GET /questions/upload-history — list of uploads by current teacher

### tests & testQuestions
- Tests with status (draft/published/archived), mode (online/offline), durationMinutes
- testQuestionsTable links tests ↔ questions with orderIndex

### assignments, attempts
- Assignments link tests to classes/students
- Attempts track student test-taking with answers and grading

## Auth

- JWT tokens, signed with SESSION_SECRET env var
- Token stored in localStorage `eduexam_token`
- User object stored in localStorage `eduexam_user`
- Password hashing: SHA256 (crypto.createHash)
- Demo: admin@eduexam.in/admin123, teacher@eduexam.in/teacher123, student@eduexam.in/student123

## API Routes (artifacts/api-server/src/routes/)

- `POST /auth/login` — login, returns token + user
- `POST /auth/register` — public signup for student/teacher roles; validates email, checks duplicate before insert
- `GET /auth/me` — current user info
- `GET/POST/PATCH/DELETE /users` — user management (admin)
- `GET /curriculum/boards|classes|subjects|chapters|concepts` — curriculum (boards+classes are public, rest require auth)
- `GET/POST/PATCH/DELETE /questions` — question bank (teacher/admin)
- `GET/POST/PATCH/DELETE /tests` — test management; `/tests/:id/questions` for question assignment
- `GET/POST /assignments` — test assignments
- `POST /attempts/start` — start test attempt; teacher/admin can pass `studentId` for OMR capture
- `POST /attempts/:id/answer` — record answer
- `POST /attempts/:id/submit` — submit and auto-grade
- `GET /reports/student/:id` — student performance report
- `GET /reports/class` — class-level report

## Frontend Pages (artifacts/exam-platform/src/pages/)

- `/login` — login with "Create an account" link
- `/signup` — registration for student and teacher roles with profile fields
- `/` — dashboard (role-based stat cards)
- `/admin/users` — user management table
- `/admin/curriculum` — curriculum browser by board/class/subject
- `/teacher/questions` — question bank with add/edit/filter
- `/teacher/tests` — test list and creation
- `/teacher/tests/:id` — test detail with question bank panel
- `/teacher/assignments` — test assignments
- `/teacher/class-report` — class performance report
- `/teacher/tests/:id/omr` — OMR sheet print view
- `/teacher/tests/:id/omr-capture` — enter OMR results for a student
- `/student/my-tests` — assigned tests list
- `/student/take-test/:testId` — online test-taking with timer
- `/student/results` — past results and AI-style report

See the `pnpm-workspace` skill for workspace structure, TypeScript setup, and package details.
