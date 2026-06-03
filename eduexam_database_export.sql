--
-- PostgreSQL database dump
--

\restrict pwTLqsXyKgTkW3IxrmTvDQiFcgyiec5WE1lpO5ZA3GgezPx31ETtjlzpbYBycUh

-- Dumped from database version 16.10
-- Dumped by pg_dump version 16.10

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_board_id_boards_id_fk;
ALTER TABLE IF EXISTS ONLY public.user_subjects DROP CONSTRAINT IF EXISTS user_subjects_user_id_users_id_fk;
ALTER TABLE IF EXISTS ONLY public.tests DROP CONSTRAINT IF EXISTS tests_teacher_id_users_id_fk;
ALTER TABLE IF EXISTS ONLY public.tests DROP CONSTRAINT IF EXISTS tests_subject_id_subjects_id_fk;
ALTER TABLE IF EXISTS ONLY public.tests DROP CONSTRAINT IF EXISTS tests_concept_id_concepts_id_fk;
ALTER TABLE IF EXISTS ONLY public.tests DROP CONSTRAINT IF EXISTS tests_class_id_classes_id_fk;
ALTER TABLE IF EXISTS ONLY public.tests DROP CONSTRAINT IF EXISTS tests_chapter_id_chapters_id_fk;
ALTER TABLE IF EXISTS ONLY public.tests DROP CONSTRAINT IF EXISTS tests_board_id_boards_id_fk;
ALTER TABLE IF EXISTS ONLY public.test_questions DROP CONSTRAINT IF EXISTS test_questions_test_id_tests_id_fk;
ALTER TABLE IF EXISTS ONLY public.test_questions DROP CONSTRAINT IF EXISTS test_questions_question_id_questions_id_fk;
ALTER TABLE IF EXISTS ONLY public.subjects DROP CONSTRAINT IF EXISTS subjects_class_id_classes_id_fk;
ALTER TABLE IF EXISTS ONLY public.questions DROP CONSTRAINT IF EXISTS questions_teacher_id_users_id_fk;
ALTER TABLE IF EXISTS ONLY public.questions DROP CONSTRAINT IF EXISTS questions_subject_id_subjects_id_fk;
ALTER TABLE IF EXISTS ONLY public.questions DROP CONSTRAINT IF EXISTS questions_concept_id_concepts_id_fk;
ALTER TABLE IF EXISTS ONLY public.questions DROP CONSTRAINT IF EXISTS questions_class_id_classes_id_fk;
ALTER TABLE IF EXISTS ONLY public.questions DROP CONSTRAINT IF EXISTS questions_chapter_id_chapters_id_fk;
ALTER TABLE IF EXISTS ONLY public.questions DROP CONSTRAINT IF EXISTS questions_board_id_boards_id_fk;
ALTER TABLE IF EXISTS ONLY public.concepts DROP CONSTRAINT IF EXISTS concepts_subject_id_subjects_id_fk;
ALTER TABLE IF EXISTS ONLY public.concepts DROP CONSTRAINT IF EXISTS concepts_chapter_id_chapters_id_fk;
ALTER TABLE IF EXISTS ONLY public.classes DROP CONSTRAINT IF EXISTS classes_board_id_boards_id_fk;
ALTER TABLE IF EXISTS ONLY public.chapters DROP CONSTRAINT IF EXISTS chapters_subject_id_subjects_id_fk;
ALTER TABLE IF EXISTS ONLY public.chapters DROP CONSTRAINT IF EXISTS chapters_class_id_classes_id_fk;
ALTER TABLE IF EXISTS ONLY public.attempts DROP CONSTRAINT IF EXISTS attempts_test_id_tests_id_fk;
ALTER TABLE IF EXISTS ONLY public.attempts DROP CONSTRAINT IF EXISTS attempts_student_id_users_id_fk;
ALTER TABLE IF EXISTS ONLY public.attempts DROP CONSTRAINT IF EXISTS attempts_assignment_id_assignments_id_fk;
ALTER TABLE IF EXISTS ONLY public.assignments DROP CONSTRAINT IF EXISTS assignments_test_id_tests_id_fk;
ALTER TABLE IF EXISTS ONLY public.assignments DROP CONSTRAINT IF EXISTS assignments_teacher_id_users_id_fk;
ALTER TABLE IF EXISTS ONLY public.assignments DROP CONSTRAINT IF EXISTS assignments_student_id_users_id_fk;
ALTER TABLE IF EXISTS ONLY public.answers DROP CONSTRAINT IF EXISTS answers_question_id_questions_id_fk;
ALTER TABLE IF EXISTS ONLY public.answers DROP CONSTRAINT IF EXISTS answers_attempt_id_attempts_id_fk;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_email_unique;
ALTER TABLE IF EXISTS ONLY public.user_subjects DROP CONSTRAINT IF EXISTS user_subjects_pkey;
ALTER TABLE IF EXISTS ONLY public.tests DROP CONSTRAINT IF EXISTS tests_pkey;
ALTER TABLE IF EXISTS ONLY public.test_questions DROP CONSTRAINT IF EXISTS test_questions_pkey;
ALTER TABLE IF EXISTS ONLY public.subjects DROP CONSTRAINT IF EXISTS subjects_pkey;
ALTER TABLE IF EXISTS ONLY public.questions DROP CONSTRAINT IF EXISTS questions_pkey;
ALTER TABLE IF EXISTS ONLY public.concepts DROP CONSTRAINT IF EXISTS concepts_pkey;
ALTER TABLE IF EXISTS ONLY public.classes DROP CONSTRAINT IF EXISTS classes_pkey;
ALTER TABLE IF EXISTS ONLY public.classes DROP CONSTRAINT IF EXISTS classes_board_grade_unique;
ALTER TABLE IF EXISTS ONLY public.chapters DROP CONSTRAINT IF EXISTS chapters_pkey;
ALTER TABLE IF EXISTS ONLY public.boards DROP CONSTRAINT IF EXISTS boards_pkey;
ALTER TABLE IF EXISTS ONLY public.boards DROP CONSTRAINT IF EXISTS boards_name_unique;
ALTER TABLE IF EXISTS ONLY public.attempts DROP CONSTRAINT IF EXISTS attempts_pkey;
ALTER TABLE IF EXISTS ONLY public.assignments DROP CONSTRAINT IF EXISTS assignments_pkey;
ALTER TABLE IF EXISTS ONLY public.answers DROP CONSTRAINT IF EXISTS answers_pkey;
ALTER TABLE IF EXISTS public.users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.user_subjects ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.tests ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.test_questions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.subjects ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.questions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.concepts ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.classes ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.chapters ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.boards ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attempts ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.assignments ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.answers ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.users_id_seq;
DROP TABLE IF EXISTS public.users;
DROP SEQUENCE IF EXISTS public.user_subjects_id_seq;
DROP TABLE IF EXISTS public.user_subjects;
DROP SEQUENCE IF EXISTS public.tests_id_seq;
DROP TABLE IF EXISTS public.tests;
DROP SEQUENCE IF EXISTS public.test_questions_id_seq;
DROP TABLE IF EXISTS public.test_questions;
DROP SEQUENCE IF EXISTS public.subjects_id_seq;
DROP TABLE IF EXISTS public.subjects;
DROP SEQUENCE IF EXISTS public.questions_id_seq;
DROP TABLE IF EXISTS public.questions;
DROP SEQUENCE IF EXISTS public.concepts_id_seq;
DROP TABLE IF EXISTS public.concepts;
DROP SEQUENCE IF EXISTS public.classes_id_seq;
DROP TABLE IF EXISTS public.classes;
DROP SEQUENCE IF EXISTS public.chapters_id_seq;
DROP TABLE IF EXISTS public.chapters;
DROP SEQUENCE IF EXISTS public.boards_id_seq;
DROP TABLE IF EXISTS public.boards;
DROP SEQUENCE IF EXISTS public.attempts_id_seq;
DROP TABLE IF EXISTS public.attempts;
DROP SEQUENCE IF EXISTS public.assignments_id_seq;
DROP TABLE IF EXISTS public.assignments;
DROP SEQUENCE IF EXISTS public.answers_id_seq;
DROP TABLE IF EXISTS public.answers;
DROP SCHEMA IF EXISTS public;
--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA public;


--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: answers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.answers (
    id integer NOT NULL,
    attempt_id integer NOT NULL,
    question_id integer NOT NULL,
    student_answer text NOT NULL,
    is_correct boolean DEFAULT false NOT NULL,
    marks_awarded integer DEFAULT 0 NOT NULL,
    time_taken_seconds integer
);


--
-- Name: answers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.answers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: answers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.answers_id_seq OWNED BY public.answers.id;


--
-- Name: assignments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.assignments (
    id integer NOT NULL,
    test_id integer NOT NULL,
    student_id integer NOT NULL,
    teacher_id integer NOT NULL,
    status text DEFAULT 'assigned'::text NOT NULL,
    due_date timestamp without time zone,
    assigned_at timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: assignments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.assignments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: assignments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.assignments_id_seq OWNED BY public.assignments.id;


--
-- Name: attempts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attempts (
    id integer NOT NULL,
    test_id integer NOT NULL,
    student_id integer NOT NULL,
    assignment_id integer,
    mode text DEFAULT 'online'::text NOT NULL,
    status text DEFAULT 'in_progress'::text NOT NULL,
    started_at timestamp without time zone DEFAULT now() NOT NULL,
    submitted_at timestamp without time zone,
    time_taken_seconds integer,
    score integer,
    total_marks integer
);


--
-- Name: attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attempts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attempts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attempts_id_seq OWNED BY public.attempts.id;


--
-- Name: boards; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.boards (
    id integer NOT NULL,
    name text NOT NULL,
    short_name text NOT NULL,
    description text
);


--
-- Name: boards_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.boards_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: boards_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.boards_id_seq OWNED BY public.boards.id;


--
-- Name: chapters; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chapters (
    id integer NOT NULL,
    name text NOT NULL,
    unit_number integer,
    chapter_number integer NOT NULL,
    subject_id integer NOT NULL,
    class_id integer
);


--
-- Name: chapters_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.chapters_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: chapters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.chapters_id_seq OWNED BY public.chapters.id;


--
-- Name: classes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.classes (
    id integer NOT NULL,
    name text NOT NULL,
    grade integer NOT NULL,
    board_id integer
);


--
-- Name: classes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.classes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: classes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.classes_id_seq OWNED BY public.classes.id;


--
-- Name: concepts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.concepts (
    id integer NOT NULL,
    name text NOT NULL,
    description text,
    chapter_id integer NOT NULL,
    subject_id integer
);


--
-- Name: concepts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.concepts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: concepts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.concepts_id_seq OWNED BY public.concepts.id;


--
-- Name: questions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.questions (
    id integer NOT NULL,
    text text NOT NULL,
    type text NOT NULL,
    options text,
    correct_answer text NOT NULL,
    explanation text,
    marks integer DEFAULT 1 NOT NULL,
    difficulty text DEFAULT 'intermediate'::text NOT NULL,
    board_id integer,
    class_id integer,
    subject_id integer,
    chapter_id integer,
    concept_id integer,
    teacher_id integer NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: questions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.questions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: questions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.questions_id_seq OWNED BY public.questions.id;


--
-- Name: subjects; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.subjects (
    id integer NOT NULL,
    name text NOT NULL,
    code text,
    class_id integer,
    is_language boolean DEFAULT false NOT NULL,
    medium text
);


--
-- Name: subjects_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.subjects_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: subjects_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.subjects_id_seq OWNED BY public.subjects.id;


--
-- Name: test_questions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.test_questions (
    id integer NOT NULL,
    test_id integer NOT NULL,
    question_id integer NOT NULL,
    order_index integer DEFAULT 0 NOT NULL
);


--
-- Name: test_questions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.test_questions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: test_questions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.test_questions_id_seq OWNED BY public.test_questions.id;


--
-- Name: tests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tests (
    id integer NOT NULL,
    title text NOT NULL,
    description text,
    board_id integer,
    class_id integer,
    subject_id integer,
    chapter_id integer,
    concept_id integer,
    teacher_id integer NOT NULL,
    status text DEFAULT 'draft'::text NOT NULL,
    total_marks integer DEFAULT 0 NOT NULL,
    duration_minutes integer,
    test_mode text DEFAULT 'online'::text NOT NULL,
    question_count integer DEFAULT 0 NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: tests_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.tests_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.tests_id_seq OWNED BY public.tests.id;


--
-- Name: user_subjects; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_subjects (
    id integer NOT NULL,
    user_id integer NOT NULL,
    subject_id integer NOT NULL
);


--
-- Name: user_subjects_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.user_subjects_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_subjects_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.user_subjects_id_seq OWNED BY public.user_subjects.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name text NOT NULL,
    email text NOT NULL,
    password_hash text NOT NULL,
    role text DEFAULT 'student'::text NOT NULL,
    board_id integer,
    class_id integer,
    phone text,
    roll_number text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    school text,
    country text,
    state text
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: answers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.answers ALTER COLUMN id SET DEFAULT nextval('public.answers_id_seq'::regclass);


--
-- Name: assignments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.assignments ALTER COLUMN id SET DEFAULT nextval('public.assignments_id_seq'::regclass);


--
-- Name: attempts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attempts ALTER COLUMN id SET DEFAULT nextval('public.attempts_id_seq'::regclass);


--
-- Name: boards id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.boards ALTER COLUMN id SET DEFAULT nextval('public.boards_id_seq'::regclass);


--
-- Name: chapters id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chapters ALTER COLUMN id SET DEFAULT nextval('public.chapters_id_seq'::regclass);


--
-- Name: classes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.classes ALTER COLUMN id SET DEFAULT nextval('public.classes_id_seq'::regclass);


--
-- Name: concepts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.concepts ALTER COLUMN id SET DEFAULT nextval('public.concepts_id_seq'::regclass);


--
-- Name: questions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.questions ALTER COLUMN id SET DEFAULT nextval('public.questions_id_seq'::regclass);


--
-- Name: subjects id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subjects ALTER COLUMN id SET DEFAULT nextval('public.subjects_id_seq'::regclass);


--
-- Name: test_questions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_questions ALTER COLUMN id SET DEFAULT nextval('public.test_questions_id_seq'::regclass);


--
-- Name: tests id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tests ALTER COLUMN id SET DEFAULT nextval('public.tests_id_seq'::regclass);


--
-- Name: user_subjects id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_subjects ALTER COLUMN id SET DEFAULT nextval('public.user_subjects_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: answers; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.answers (id, attempt_id, question_id, student_answer, is_correct, marks_awarded, time_taken_seconds) FROM stdin;
1	1	1	4	t	1	\N
2	2	1	8	f	0	\N
\.


--
-- Data for Name: assignments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.assignments (id, test_id, student_id, teacher_id, status, due_date, assigned_at) FROM stdin;
\.


--
-- Data for Name: attempts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attempts (id, test_id, student_id, assignment_id, mode, status, started_at, submitted_at, time_taken_seconds, score, total_marks) FROM stdin;
1	1	3	\N	online	submitted	2026-04-25 17:55:33.576735	2026-04-25 17:56:03.394	\N	1	1
2	1	11	\N	online	submitted	2026-04-25 18:01:46.93467	2026-04-25 18:01:55.581	\N	0	1
\.


--
-- Data for Name: boards; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.boards (id, name, short_name, description) FROM stdin;
1	CBSE	CBSE	Central Board of Secondary Education
2	ICSE	ICSE	Indian Certificate of Secondary Education
4	IB	IB	International Baccalaureate
8	SSC (Maharashtra)	SSC	Secondary School Certificate - Maharashtra
\.


--
-- Data for Name: chapters; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.chapters (id, name, unit_number, chapter_number, subject_id, class_id) FROM stdin;
1	Real Numbers	1	1	1	10
2	Polynomials	1	2	1	10
3	Pair of Linear Equations in Two Variables	2	3	1	10
4	Quadratic Equations	2	4	1	10
5	Arithmetic Progressions	2	5	1	10
6	Triangles	3	6	1	10
7	Coordinate Geometry	3	7	1	10
8	Introduction to Trigonometry	4	8	1	10
9	Some Applications of Trigonometry	4	9	1	10
10	Circles	3	10	1	10
11	Areas Related to Circles	5	11	1	10
12	Surface Areas and Volumes	5	12	1	10
13	Statistics	6	13	1	10
14	Probability	6	14	1	10
15	Chemical Reactions and Equations	1	1	2	10
16	Acids, Bases and Salts	1	2	2	10
17	Metals and Non-metals	1	3	2	10
18	Carbon and its Compounds	1	4	2	10
19	Life Processes	2	5	2	10
20	Control and Coordination	2	6	2	10
21	How do Organisms Reproduce?	2	7	2	10
22	Heredity and Evolution	2	8	2	10
23	Light - Reflection and Refraction	3	9	2	10
24	Human Eye and the Colourful World	3	10	2	10
25	Electricity	4	11	2	10
26	Magnetic Effects of Electric Current	4	12	2	10
27	Our Environment	5	13	2	10
28	Real Numbers	1	1	1	10
29	Polynomials	1	2	1	10
30	Pair of Linear Equations in Two Variables	2	3	1	10
31	Quadratic Equations	2	4	1	10
32	Arithmetic Progressions	2	5	1	10
33	Triangles	3	6	1	10
34	Coordinate Geometry	3	7	1	10
35	Introduction to Trigonometry	4	8	1	10
36	Some Applications of Trigonometry	4	9	1	10
37	Circles	3	10	1	10
38	Areas Related to Circles	5	11	1	10
39	Surface Areas and Volumes	5	12	1	10
40	Statistics	6	13	1	10
41	Probability	6	14	1	10
42	Chemical Reactions and Equations	1	1	2	10
43	Acids, Bases and Salts	1	2	2	10
44	Metals and Non-metals	1	3	2	10
45	Carbon and its Compounds	1	4	2	10
46	Life Processes	2	5	2	10
47	Control and Coordination	2	6	2	10
48	How do Organisms Reproduce?	2	7	2	10
49	Heredity and Evolution	2	8	2	10
50	Light - Reflection and Refraction	3	9	2	10
51	Human Eye and the Colourful World	3	10	2	10
52	Electricity	4	11	2	10
53	Magnetic Effects of Electric Current	4	12	2	10
54	Our Environment	5	13	2	10
\.


--
-- Data for Name: classes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.classes (id, name, grade, board_id) FROM stdin;
1	Class 1	1	1
2	Class 2	2	1
3	Class 3	3	1
4	Class 4	4	1
5	Class 5	5	1
6	Class 6	6	1
7	Class 7	7	1
8	Class 8	8	1
9	Class 9	9	1
10	Class 10	10	1
11	Class 11	11	1
12	Class 12	12	1
25	Class 1	1	2
26	Class 2	2	2
27	Class 3	3	2
28	Class 4	4	2
29	Class 5	5	2
30	Class 6	6	2
31	Class 7	7	2
32	Class 8	8	2
33	Class 9	9	2
34	Class 10	10	2
35	Class 11	11	2
36	Class 12	12	2
37	Standard 1	1	8
38	Standard 2	2	8
39	Standard 3	3	8
40	Standard 4	4	8
41	Standard 5	5	8
42	Standard 6	6	8
43	Standard 7	7	8
44	Standard 8	8	8
45	Standard 9	9	8
46	Standard 10	10	8
47	Standard 11	11	8
48	Standard 12	12	8
49	Grade 1	1	4
50	Grade 2	2	4
51	Grade 3	3	4
52	Grade 4	4	4
53	Grade 5	5	4
54	Grade 6	6	4
55	Grade 7	7	4
56	Grade 8	8	4
57	Grade 9	9	4
58	Grade 10	10	4
59	Grade 11	11	4
60	Grade 12	12	4
\.


--
-- Data for Name: concepts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.concepts (id, name, description, chapter_id, subject_id) FROM stdin;
1	Euclid's Division Lemma	\N	1	1
2	Fundamental Theorem of Arithmetic	\N	1	1
3	Irrational Numbers	\N	1	1
4	Decimal Expansions	\N	1	1
5	Zeroes of a Polynomial	\N	2	1
6	Geometrical Meaning of Zeroes	\N	2	1
7	Relationship Between Zeroes and Coefficients	\N	2	1
8	Division Algorithm for Polynomials	\N	2	1
9	Types of Chemical Reactions	\N	15	2
10	Exothermic and Endothermic Reactions	\N	15	2
11	Oxidation and Reduction	\N	15	2
12	Balancing Chemical Equations	\N	15	2
13	Euclid's Division Lemma	\N	1	1
14	Fundamental Theorem of Arithmetic	\N	1	1
15	Irrational Numbers	\N	1	1
16	Decimal Expansions	\N	1	1
17	Zeroes of a Polynomial	\N	2	1
18	Geometrical Meaning of Zeroes	\N	2	1
19	Relationship Between Zeroes and Coefficients	\N	2	1
20	Division Algorithm for Polynomials	\N	2	1
21	Types of Chemical Reactions	\N	15	2
22	Exothermic and Endothermic Reactions	\N	15	2
23	Oxidation and Reduction	\N	15	2
24	Balancing Chemical Equations	\N	15	2
\.


--
-- Data for Name: questions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.questions (id, text, type, options, correct_answer, explanation, marks, difficulty, board_id, class_id, subject_id, chapter_id, concept_id, teacher_id, created_at) FROM stdin;
1	What is 2+2?	mcq	["1","2","4","8"]	4	\N	1	easy	\N	\N	\N	\N	\N	2	2026-04-25 16:43:46.325286
2	What is 2+2?	mcq	["1","2","4","8"]	4	\N	1	easy	\N	\N	\N	\N	\N	2	2026-04-25 16:46:43.20186
\.


--
-- Data for Name: subjects; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.subjects (id, name, code, class_id, is_language, medium) FROM stdin;
1	Mathematics	MATH	10	f	\N
2	Science	SCI	10	f	\N
3	English	ENG	10	t	\N
4	Social Science	SST	10	f	\N
5	Mathematics	MATH	9	f	\N
6	Science	SCI	9	f	\N
7	Mathematics	MATH	1	f	\N
8	English	ENG	1	t	\N
9	Hindi	HIN	1	t	\N
10	Environmental Studies	EVS	1	f	\N
11	Mathematics	MATH	2	f	\N
12	English	ENG	2	t	\N
13	Hindi	HIN	2	t	\N
14	Environmental Studies	EVS	2	f	\N
15	Mathematics	MATH	3	f	\N
16	English	ENG	3	t	\N
17	Hindi	HIN	3	t	\N
18	Environmental Studies	EVS	3	f	\N
19	Mathematics	MATH	4	f	\N
20	English	ENG	4	t	\N
21	Hindi	HIN	4	t	\N
22	Environmental Studies	EVS	4	f	\N
23	Mathematics	MATH	5	f	\N
24	English	ENG	5	t	\N
25	Hindi	HIN	5	t	\N
26	Environmental Studies	EVS	5	f	\N
27	Mathematics	MATH	6	f	\N
28	Science	SCI	6	f	\N
29	Social Science	SST	6	f	\N
30	English	ENG	6	t	\N
31	Hindi	HIN	6	t	\N
32	Mathematics	MATH	7	f	\N
33	Science	SCI	7	f	\N
34	Social Science	SST	7	f	\N
35	English	ENG	7	t	\N
36	Hindi	HIN	7	t	\N
37	Mathematics	MATH	8	f	\N
38	Science	SCI	8	f	\N
39	Social Science	SST	8	f	\N
40	English	ENG	8	t	\N
41	Hindi	HIN	8	t	\N
42	Mathematics	MATH	9	f	\N
43	Science	SCI	9	f	\N
44	Social Science	SST	9	f	\N
45	English	ENG	9	t	\N
46	Hindi	HIN	9	t	\N
47	Mathematics	MATH	10	f	\N
48	Science	SCI	10	f	\N
49	Social Science	SST	10	f	\N
50	English	ENG	10	t	\N
51	Hindi	HIN	10	t	\N
52	Physics	PHY	11	f	\N
53	Chemistry	CHEM	11	f	\N
54	Mathematics	MATH	11	f	\N
55	Biology	BIO	11	f	\N
56	English	ENG	11	t	\N
57	Computer Science	CS	11	f	\N
58	Economics	ECO	11	f	\N
59	Accountancy	ACC	11	f	\N
60	Business Studies	BS	11	f	\N
61	Physics	PHY	12	f	\N
62	Chemistry	CHEM	12	f	\N
63	Mathematics	MATH	12	f	\N
64	Biology	BIO	12	f	\N
65	English	ENG	12	t	\N
66	Computer Science	CS	12	f	\N
67	Economics	ECO	12	f	\N
68	Accountancy	ACC	12	f	\N
69	Business Studies	BS	12	f	\N
70	Mathematics	MATH	25	f	\N
71	English	ENG	25	t	\N
72	Hindi	HIN	25	t	\N
73	Environmental Science	EVS	25	f	\N
74	Mathematics	MATH	26	f	\N
75	English	ENG	26	t	\N
76	Hindi	HIN	26	t	\N
77	Environmental Science	EVS	26	f	\N
78	Mathematics	MATH	27	f	\N
79	English	ENG	27	t	\N
80	Hindi	HIN	27	t	\N
81	Environmental Science	EVS	27	f	\N
82	Mathematics	MATH	28	f	\N
83	English	ENG	28	t	\N
84	Hindi	HIN	28	t	\N
85	Environmental Science	EVS	28	f	\N
86	Mathematics	MATH	29	f	\N
87	English	ENG	29	t	\N
88	Hindi	HIN	29	t	\N
89	Environmental Science	EVS	29	f	\N
90	Mathematics	MATH	30	f	\N
91	Science	SCI	30	f	\N
92	History & Civics	HST	30	f	\N
93	Geography	GEO	30	f	\N
94	English	ENG	30	t	\N
95	Hindi	HIN	30	t	\N
96	Mathematics	MATH	31	f	\N
97	Science	SCI	31	f	\N
98	History & Civics	HST	31	f	\N
99	Geography	GEO	31	f	\N
100	English	ENG	31	t	\N
101	Hindi	HIN	31	t	\N
102	Mathematics	MATH	32	f	\N
103	Science	SCI	32	f	\N
104	History & Civics	HST	32	f	\N
105	Geography	GEO	32	f	\N
106	English	ENG	32	t	\N
107	Hindi	HIN	32	t	\N
108	Mathematics	MATH	33	f	\N
109	Physics	PHY	33	f	\N
110	Chemistry	CHEM	33	f	\N
111	Biology	BIO	33	f	\N
112	History & Civics	HST	33	f	\N
113	Geography	GEO	33	f	\N
114	English	ENG	33	t	\N
115	Hindi	HIN	33	t	\N
116	Computer Applications	CA	33	f	\N
117	Mathematics	MATH	34	f	\N
118	Physics	PHY	34	f	\N
119	Chemistry	CHEM	34	f	\N
120	Biology	BIO	34	f	\N
121	History & Civics	HST	34	f	\N
122	Geography	GEO	34	f	\N
123	English	ENG	34	t	\N
124	Hindi	HIN	34	t	\N
125	Computer Applications	CA	34	f	\N
126	Physics	PHY	35	f	\N
127	Chemistry	CHEM	35	f	\N
128	Mathematics	MATH	35	f	\N
129	Biology	BIO	35	f	\N
130	English	ENG	35	t	\N
131	Computer Science	CS	35	f	\N
132	Economics	ECO	35	f	\N
133	Physics	PHY	36	f	\N
134	Chemistry	CHEM	36	f	\N
135	Mathematics	MATH	36	f	\N
136	Biology	BIO	36	f	\N
137	English	ENG	36	t	\N
138	Computer Science	CS	36	f	\N
139	Economics	ECO	36	f	\N
140	Mathematics	MATH	37	f	\N
141	English	ENG	37	t	\N
142	Marathi	MAR	37	t	\N
143	Environmental Studies	EVS	37	f	\N
144	Mathematics	MATH	38	f	\N
145	English	ENG	38	t	\N
146	Marathi	MAR	38	t	\N
147	Environmental Studies	EVS	38	f	\N
148	Mathematics	MATH	39	f	\N
149	English	ENG	39	t	\N
150	Marathi	MAR	39	t	\N
151	Environmental Studies	EVS	39	f	\N
152	Mathematics	MATH	40	f	\N
153	English	ENG	40	t	\N
154	Marathi	MAR	40	t	\N
155	Environmental Studies	EVS	40	f	\N
156	Mathematics	MATH	41	f	\N
157	Science	SCI	41	f	\N
158	Social Studies	SS	41	f	\N
159	English	ENG	41	t	\N
160	Marathi	MAR	41	t	\N
161	Hindi	HIN	41	t	\N
162	Mathematics	MATH	42	f	\N
163	Science	SCI	42	f	\N
164	Social Studies	SS	42	f	\N
165	English	ENG	42	t	\N
166	Marathi	MAR	42	t	\N
167	Hindi	HIN	42	t	\N
168	Mathematics	MATH	43	f	\N
169	Science	SCI	43	f	\N
170	Social Studies	SS	43	f	\N
171	English	ENG	43	t	\N
172	Marathi	MAR	43	t	\N
173	Hindi	HIN	43	t	\N
174	Mathematics	MATH	44	f	\N
175	Science & Technology	SCI	44	f	\N
176	History & Political Science	HIS	44	f	\N
177	Geography	GEO	44	f	\N
178	English	ENG	44	t	\N
179	Marathi	MAR	44	t	\N
180	Hindi	HIN	44	t	\N
181	Mathematics	MATH	45	f	\N
182	Science & Technology	SCI	45	f	\N
183	History & Political Science	HIS	45	f	\N
184	Geography	GEO	45	f	\N
185	English	ENG	45	t	\N
186	Marathi	MAR	45	t	\N
187	Hindi	HIN	45	t	\N
188	Mathematics	MATH	46	f	\N
189	Science & Technology	SCI	46	f	\N
190	History & Political Science	HIS	46	f	\N
191	Geography	GEO	46	f	\N
192	English	ENG	46	t	\N
193	Marathi	MAR	46	t	\N
194	Hindi	HIN	46	t	\N
195	Physics	PHY	47	f	\N
196	Chemistry	CHEM	47	f	\N
197	Mathematics & Statistics	MATH	47	f	\N
198	Biology	BIO	47	f	\N
199	English	ENG	47	t	\N
200	Economics	ECO	47	f	\N
201	Accountancy	ACC	47	f	\N
202	Organisation of Commerce	OCM	47	f	\N
203	Physics	PHY	48	f	\N
204	Chemistry	CHEM	48	f	\N
205	Mathematics & Statistics	MATH	48	f	\N
206	Biology	BIO	48	f	\N
207	English	ENG	48	t	\N
208	Economics	ECO	48	f	\N
209	Accountancy	ACC	48	f	\N
210	Organisation of Commerce	OCM	48	f	\N
211	Language & Literacy	LANG	49	t	\N
212	Mathematics	MATH	49	f	\N
213	Science	SCI	49	f	\N
214	Social Studies	SOC	49	f	\N
215	Arts	ARTS	49	f	\N
216	Physical Education	PE	49	f	\N
217	Language & Literacy	LANG	50	t	\N
218	Mathematics	MATH	50	f	\N
219	Science	SCI	50	f	\N
220	Social Studies	SOC	50	f	\N
221	Arts	ARTS	50	f	\N
222	Physical Education	PE	50	f	\N
223	Language & Literacy	LANG	51	t	\N
224	Mathematics	MATH	51	f	\N
225	Science	SCI	51	f	\N
226	Social Studies	SOC	51	f	\N
227	Arts	ARTS	51	f	\N
228	Physical Education	PE	51	f	\N
229	Language & Literacy	LANG	52	t	\N
230	Mathematics	MATH	52	f	\N
231	Science	SCI	52	f	\N
232	Social Studies	SOC	52	f	\N
233	Arts	ARTS	52	f	\N
234	Physical Education	PE	52	f	\N
235	Language & Literacy	LANG	53	t	\N
236	Mathematics	MATH	53	f	\N
237	Science	SCI	53	f	\N
238	Social Studies	SOC	53	f	\N
239	Arts	ARTS	53	f	\N
240	Physical Education	PE	53	f	\N
241	Language & Literacy	LANG	54	t	\N
242	Mathematics	MATH	54	f	\N
243	Science	SCI	54	f	\N
244	Social Studies	SOC	54	f	\N
245	Arts	ARTS	54	f	\N
246	Physical Education	PE	54	f	\N
247	Language & Literature	LANG	55	t	\N
248	Language Acquisition	LACQ	55	t	\N
249	Mathematics	MATH	55	f	\N
250	Sciences	SCI	55	f	\N
251	Individuals & Societies	I&S	55	f	\N
252	Arts	ARTS	55	f	\N
253	Physical & Health Education	PHE	55	f	\N
254	Design	DES	55	f	\N
255	Language & Literature	LANG	56	t	\N
256	Language Acquisition	LACQ	56	t	\N
257	Mathematics	MATH	56	f	\N
258	Sciences	SCI	56	f	\N
259	Individuals & Societies	I&S	56	f	\N
260	Arts	ARTS	56	f	\N
261	Physical & Health Education	PHE	56	f	\N
262	Design	DES	56	f	\N
263	Language & Literature	LANG	57	t	\N
264	Language Acquisition	LACQ	57	t	\N
265	Mathematics	MATH	57	f	\N
266	Sciences	SCI	57	f	\N
267	Individuals & Societies	I&S	57	f	\N
268	Arts	ARTS	57	f	\N
269	Physical & Health Education	PHE	57	f	\N
270	Design	DES	57	f	\N
271	Language & Literature	LANG	58	t	\N
272	Language Acquisition	LACQ	58	t	\N
273	Mathematics	MATH	58	f	\N
274	Sciences	SCI	58	f	\N
275	Individuals & Societies	I&S	58	f	\N
276	Arts	ARTS	58	f	\N
277	Physical & Health Education	PHE	58	f	\N
278	Design	DES	58	f	\N
279	Studies in Language & Literature	LANG	59	t	\N
280	Language Acquisition	LACQ	59	t	\N
281	Mathematics: Analysis & Approaches	MATH	59	f	\N
282	Physics	PHY	59	f	\N
283	Chemistry	CHEM	59	f	\N
284	Biology	BIO	59	f	\N
285	History	HIS	59	f	\N
286	Economics	ECO	59	f	\N
287	Computer Science	CS	59	f	\N
288	Theory of Knowledge	TOK	59	f	\N
289	Studies in Language & Literature	LANG	60	t	\N
290	Language Acquisition	LACQ	60	t	\N
291	Mathematics: Analysis & Approaches	MATH	60	f	\N
292	Physics	PHY	60	f	\N
293	Chemistry	CHEM	60	f	\N
294	Biology	BIO	60	f	\N
295	History	HIS	60	f	\N
296	Economics	ECO	60	f	\N
297	Computer Science	CS	60	f	\N
298	Theory of Knowledge	TOK	60	f	\N
\.


--
-- Data for Name: test_questions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.test_questions (id, test_id, question_id, order_index) FROM stdin;
1	1	1	0
\.


--
-- Data for Name: tests; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.tests (id, title, description, board_id, class_id, subject_id, chapter_id, concept_id, teacher_id, status, total_marks, duration_minutes, test_mode, question_count, created_at) FROM stdin;
1	Math Quiz 1	\N	\N	\N	\N	\N	\N	2	published	1	30	online	1	2026-04-25 16:47:10.774355
\.


--
-- Data for Name: user_subjects; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.user_subjects (id, user_id, subject_id) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, name, email, password_hash, role, board_id, class_id, phone, roll_number, is_active, created_at, school, country, state) FROM stdin;
1	Admin	admin@eduexam.in	240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9	admin	\N	\N	\N	\N	t	2026-04-25 16:23:54.778966	\N	\N	\N
3	Rahul Kumar	student@eduexam.in	703b0a3d6ad75b649a28adde7d83c6251da457549263bc7ff45ec709b0a8448b	student	1	10	\N	CBSE2024001	t	2026-04-25 16:23:54.785365	\N	\N	\N
4	Test Student One	teststudent1@example.com	9b8769a4a742959a2d0298c36fb70623f2dfacda8436237df08d8dfd5b37374c	student	1	10	\N	\N	t	2026-04-25 17:15:31.164161	\N	India	Maharashtra
5	Alice Patel	alice.patel.test@example.com	b5692500175fad6bb2b306aa20ff58423c79b130ef310fb3caa924e0f28bc61d	student	1	10	\N	\N	t	2026-04-25 17:19:08.03056	\N	India	Maharashtra
6	Bob Sharma	bob.sharma.test@example.com	b5692500175fad6bb2b306aa20ff58423c79b130ef310fb3caa924e0f28bc61d	teacher	\N	\N	\N	\N	t	2026-04-25 17:19:47.771313	DPS School	\N	\N
8	Alice Mehta	alice.mehta.1777137718964@example.com	bd94dcda26fccb4e68d6a31f9b5aac0b571ae266d822620e901ef7ebe3a11d4f	student	1	10	\N	\N	t	2026-04-25 17:24:55.113599	\N	India	Maharashtra
9	Rajesh Kumar	rajesh.kumar.1777137718964@example.com	bd94dcda26fccb4e68d6a31f9b5aac0b571ae266d822620e901ef7ebe3a11d4f	teacher	\N	\N	\N	\N	t	2026-04-25 17:25:49.699118	Delhi Public School	\N	\N
10	SreeT	sree22sri@gmail.com	bb7693d382d475f4e4061fa8f340cf81e1c0bbebdb8436997ef14a05405b42f6	teacher	\N	\N	\N	\N	t	2026-04-25 17:31:21.85393	Sree School	\N	\N
11	SreeS	sreesfdata@gmail.com	bb7693d382d475f4e4061fa8f340cf81e1c0bbebdb8436997ef14a05405b42f6	student	1	6	\N	\N	t	2026-04-25 17:33:06.823647	Sree School	India	Andhra Pradesh
2	Senior Teacher Demo	teacher@eduexam.in	cde383eee8ee7a4400adf7a15f716f179a2eb97646b37e089eb8d6d04e663416	teacher	1	10	+91 88776 65544	\N	t	2026-04-25 16:23:54.782455	Greenwood Academy	\N	\N
\.


--
-- Name: answers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.answers_id_seq', 2, true);


--
-- Name: assignments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.assignments_id_seq', 1, false);


--
-- Name: attempts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attempts_id_seq', 2, true);


--
-- Name: boards_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.boards_id_seq', 9, true);


--
-- Name: chapters_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.chapters_id_seq', 54, true);


--
-- Name: classes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.classes_id_seq', 60, true);


--
-- Name: concepts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.concepts_id_seq', 24, true);


--
-- Name: questions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.questions_id_seq', 2, true);


--
-- Name: subjects_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.subjects_id_seq', 298, true);


--
-- Name: test_questions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.test_questions_id_seq', 1, true);


--
-- Name: tests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.tests_id_seq', 1, true);


--
-- Name: user_subjects_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.user_subjects_id_seq', 1, false);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 11, true);


--
-- Name: answers answers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.answers
    ADD CONSTRAINT answers_pkey PRIMARY KEY (id);


--
-- Name: assignments assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT assignments_pkey PRIMARY KEY (id);


--
-- Name: attempts attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attempts
    ADD CONSTRAINT attempts_pkey PRIMARY KEY (id);


--
-- Name: boards boards_name_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.boards
    ADD CONSTRAINT boards_name_unique UNIQUE (name);


--
-- Name: boards boards_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.boards
    ADD CONSTRAINT boards_pkey PRIMARY KEY (id);


--
-- Name: chapters chapters_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chapters
    ADD CONSTRAINT chapters_pkey PRIMARY KEY (id);


--
-- Name: classes classes_board_grade_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.classes
    ADD CONSTRAINT classes_board_grade_unique UNIQUE (board_id, grade);


--
-- Name: classes classes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.classes
    ADD CONSTRAINT classes_pkey PRIMARY KEY (id);


--
-- Name: concepts concepts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.concepts
    ADD CONSTRAINT concepts_pkey PRIMARY KEY (id);


--
-- Name: questions questions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_pkey PRIMARY KEY (id);


--
-- Name: subjects subjects_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subjects
    ADD CONSTRAINT subjects_pkey PRIMARY KEY (id);


--
-- Name: test_questions test_questions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_questions
    ADD CONSTRAINT test_questions_pkey PRIMARY KEY (id);


--
-- Name: tests tests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tests
    ADD CONSTRAINT tests_pkey PRIMARY KEY (id);


--
-- Name: user_subjects user_subjects_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_subjects
    ADD CONSTRAINT user_subjects_pkey PRIMARY KEY (id);


--
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: answers answers_attempt_id_attempts_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.answers
    ADD CONSTRAINT answers_attempt_id_attempts_id_fk FOREIGN KEY (attempt_id) REFERENCES public.attempts(id) ON DELETE CASCADE;


--
-- Name: answers answers_question_id_questions_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.answers
    ADD CONSTRAINT answers_question_id_questions_id_fk FOREIGN KEY (question_id) REFERENCES public.questions(id);


--
-- Name: assignments assignments_student_id_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT assignments_student_id_users_id_fk FOREIGN KEY (student_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: assignments assignments_teacher_id_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT assignments_teacher_id_users_id_fk FOREIGN KEY (teacher_id) REFERENCES public.users(id);


--
-- Name: assignments assignments_test_id_tests_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT assignments_test_id_tests_id_fk FOREIGN KEY (test_id) REFERENCES public.tests(id) ON DELETE CASCADE;


--
-- Name: attempts attempts_assignment_id_assignments_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attempts
    ADD CONSTRAINT attempts_assignment_id_assignments_id_fk FOREIGN KEY (assignment_id) REFERENCES public.assignments(id);


--
-- Name: attempts attempts_student_id_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attempts
    ADD CONSTRAINT attempts_student_id_users_id_fk FOREIGN KEY (student_id) REFERENCES public.users(id);


--
-- Name: attempts attempts_test_id_tests_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attempts
    ADD CONSTRAINT attempts_test_id_tests_id_fk FOREIGN KEY (test_id) REFERENCES public.tests(id);


--
-- Name: chapters chapters_class_id_classes_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chapters
    ADD CONSTRAINT chapters_class_id_classes_id_fk FOREIGN KEY (class_id) REFERENCES public.classes(id);


--
-- Name: chapters chapters_subject_id_subjects_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chapters
    ADD CONSTRAINT chapters_subject_id_subjects_id_fk FOREIGN KEY (subject_id) REFERENCES public.subjects(id) ON DELETE CASCADE;


--
-- Name: classes classes_board_id_boards_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.classes
    ADD CONSTRAINT classes_board_id_boards_id_fk FOREIGN KEY (board_id) REFERENCES public.boards(id);


--
-- Name: concepts concepts_chapter_id_chapters_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.concepts
    ADD CONSTRAINT concepts_chapter_id_chapters_id_fk FOREIGN KEY (chapter_id) REFERENCES public.chapters(id) ON DELETE CASCADE;


--
-- Name: concepts concepts_subject_id_subjects_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.concepts
    ADD CONSTRAINT concepts_subject_id_subjects_id_fk FOREIGN KEY (subject_id) REFERENCES public.subjects(id);


--
-- Name: questions questions_board_id_boards_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_board_id_boards_id_fk FOREIGN KEY (board_id) REFERENCES public.boards(id);


--
-- Name: questions questions_chapter_id_chapters_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_chapter_id_chapters_id_fk FOREIGN KEY (chapter_id) REFERENCES public.chapters(id);


--
-- Name: questions questions_class_id_classes_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_class_id_classes_id_fk FOREIGN KEY (class_id) REFERENCES public.classes(id);


--
-- Name: questions questions_concept_id_concepts_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_concept_id_concepts_id_fk FOREIGN KEY (concept_id) REFERENCES public.concepts(id);


--
-- Name: questions questions_subject_id_subjects_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_subject_id_subjects_id_fk FOREIGN KEY (subject_id) REFERENCES public.subjects(id);


--
-- Name: questions questions_teacher_id_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_teacher_id_users_id_fk FOREIGN KEY (teacher_id) REFERENCES public.users(id);


--
-- Name: subjects subjects_class_id_classes_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subjects
    ADD CONSTRAINT subjects_class_id_classes_id_fk FOREIGN KEY (class_id) REFERENCES public.classes(id);


--
-- Name: test_questions test_questions_question_id_questions_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_questions
    ADD CONSTRAINT test_questions_question_id_questions_id_fk FOREIGN KEY (question_id) REFERENCES public.questions(id) ON DELETE CASCADE;


--
-- Name: test_questions test_questions_test_id_tests_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_questions
    ADD CONSTRAINT test_questions_test_id_tests_id_fk FOREIGN KEY (test_id) REFERENCES public.tests(id) ON DELETE CASCADE;


--
-- Name: tests tests_board_id_boards_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tests
    ADD CONSTRAINT tests_board_id_boards_id_fk FOREIGN KEY (board_id) REFERENCES public.boards(id);


--
-- Name: tests tests_chapter_id_chapters_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tests
    ADD CONSTRAINT tests_chapter_id_chapters_id_fk FOREIGN KEY (chapter_id) REFERENCES public.chapters(id);


--
-- Name: tests tests_class_id_classes_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tests
    ADD CONSTRAINT tests_class_id_classes_id_fk FOREIGN KEY (class_id) REFERENCES public.classes(id);


--
-- Name: tests tests_concept_id_concepts_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tests
    ADD CONSTRAINT tests_concept_id_concepts_id_fk FOREIGN KEY (concept_id) REFERENCES public.concepts(id);


--
-- Name: tests tests_subject_id_subjects_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tests
    ADD CONSTRAINT tests_subject_id_subjects_id_fk FOREIGN KEY (subject_id) REFERENCES public.subjects(id);


--
-- Name: tests tests_teacher_id_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tests
    ADD CONSTRAINT tests_teacher_id_users_id_fk FOREIGN KEY (teacher_id) REFERENCES public.users(id);


--
-- Name: user_subjects user_subjects_user_id_users_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_subjects
    ADD CONSTRAINT user_subjects_user_id_users_id_fk FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: users users_board_id_boards_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_board_id_boards_id_fk FOREIGN KEY (board_id) REFERENCES public.boards(id);


--
-- PostgreSQL database dump complete
--

\unrestrict pwTLqsXyKgTkW3IxrmTvDQiFcgyiec5WE1lpO5ZA3GgezPx31ETtjlzpbYBycUh

