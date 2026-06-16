--
-- PostgreSQL database dump
--

\restrict SxQlrd9PKjJ6xgWfoTjbKWDOdvHmRUOozgZVTFSH85fyBggubOMNsJiFEMjfew7

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: address_type; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.address_type AS (
	street character varying(100),
	city character varying(50),
	district character varying(50),
	country character varying(50)
);


ALTER TYPE public.address_type OWNER TO postgres;

--
-- Name: attendance_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.attendance_status AS ENUM (
    'Present',
    'Absent',
    'Late'
);


ALTER TYPE public.attendance_status OWNER TO postgres;

--
-- Name: contact_information; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.contact_information AS (
	email character varying(100),
	emergency_contact character varying(20)
);


ALTER TYPE public.contact_information OWNER TO postgres;

--
-- Name: gender_type; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.gender_type AS ENUM (
    'Male',
    'Female'
);


ALTER TYPE public.gender_type OWNER TO postgres;

--
-- Name: resource_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.resource_status AS ENUM (
    'Available',
    'Allocated',
    'Maintenance'
);


ALTER TYPE public.resource_status OWNER TO postgres;

--
-- Name: count_students(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.count_students() RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    total INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO total
    FROM students;

    RETURN total;
END;
$$;


ALTER FUNCTION public.count_students() OWNER TO postgres;

--
-- Name: total_students(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.total_students() RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    total INTEGER;
BEGIN
    SELECT COUNT(*) INTO total
    FROM students;

    RETURN total;
END;
$$;


ALTER FUNCTION public.total_students() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: academic_event; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.academic_event (
    event_id integer NOT NULL,
    event_name character varying(100),
    event_date date,
    venue character varying(100)
);


ALTER TABLE public.academic_event OWNER TO postgres;

--
-- Name: academic_event_event_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.academic_event_event_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.academic_event_event_id_seq OWNER TO postgres;

--
-- Name: academic_event_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.academic_event_event_id_seq OWNED BY public.academic_event.event_id;


--
-- Name: academic_events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.academic_events (
    event_id integer NOT NULL,
    event_name character varying(100),
    event_date date,
    venue character varying(100),
    description text
);


ALTER TABLE public.academic_events OWNER TO postgres;

--
-- Name: academic_events_event_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.academic_events_event_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.academic_events_event_id_seq OWNER TO postgres;

--
-- Name: academic_events_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.academic_events_event_id_seq OWNED BY public.academic_events.event_id;


--
-- Name: academic_mentorship; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.academic_mentorship (
    mentorship_id integer NOT NULL,
    lecturer_id integer,
    student_id integer,
    project_id integer,
    mentorship_start date
);


ALTER TABLE public.academic_mentorship OWNER TO postgres;

--
-- Name: academic_mentorship_mentorship_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.academic_mentorship_mentorship_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.academic_mentorship_mentorship_id_seq OWNER TO postgres;

--
-- Name: academic_mentorship_mentorship_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.academic_mentorship_mentorship_id_seq OWNED BY public.academic_mentorship.mentorship_id;


--
-- Name: academic_space; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.academic_space (
    space_id integer NOT NULL,
    space_name character varying(100),
    capacity integer,
    location character varying(100),
    CONSTRAINT academic_space_capacity_check CHECK ((capacity > 0))
);


ALTER TABLE public.academic_space OWNER TO postgres;

--
-- Name: academic_space_space_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.academic_space_space_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.academic_space_space_id_seq OWNER TO postgres;

--
-- Name: academic_space_space_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.academic_space_space_id_seq OWNED BY public.academic_space.space_id;


--
-- Name: attendance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attendance (
    attendance_id integer NOT NULL,
    student_id integer,
    course_id integer,
    attendance_date date,
    status public.attendance_status
);


ALTER TABLE public.attendance OWNER TO postgres;

--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attendance_attendance_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.attendance_attendance_id_seq OWNER TO postgres;

--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attendance_attendance_id_seq OWNED BY public.attendance.attendance_id;


--
-- Name: classroom; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.classroom (
    classroom_id integer NOT NULL,
    room_number character varying(20),
    capacity integer
);


ALTER TABLE public.classroom OWNER TO postgres;

--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.classroom_classroom_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.classroom_classroom_id_seq OWNER TO postgres;

--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.classroom_classroom_id_seq OWNED BY public.classroom.classroom_id;


--
-- Name: classroom_schedule; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.classroom_schedule (
    schedule_id integer NOT NULL,
    course_id integer,
    classroom_id integer,
    day_of_week character varying(20)
);


ALTER TABLE public.classroom_schedule OWNER TO postgres;

--
-- Name: classroom_schedule_schedule_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.classroom_schedule_schedule_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.classroom_schedule_schedule_id_seq OWNER TO postgres;

--
-- Name: classroom_schedule_schedule_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.classroom_schedule_schedule_id_seq OWNED BY public.classroom_schedule.schedule_id;


--
-- Name: classrooms; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.classrooms (
    classroom_id integer NOT NULL,
    room_number character varying(20),
    capacity integer,
    building_name character varying(100)
);


ALTER TABLE public.classrooms OWNER TO postgres;

--
-- Name: classrooms_classroom_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.classrooms_classroom_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.classrooms_classroom_id_seq OWNER TO postgres;

--
-- Name: classrooms_classroom_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.classrooms_classroom_id_seq OWNED BY public.classrooms.classroom_id;


--
-- Name: course; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.course (
    course_id integer NOT NULL,
    course_code character varying(20) NOT NULL,
    course_name character varying(100),
    department_id integer NOT NULL
);


ALTER TABLE public.course OWNER TO postgres;

--
-- Name: course_assignments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.course_assignments (
    assignment_id integer NOT NULL,
    lecturer_id integer,
    course_id integer,
    semester character varying(20),
    academic_year character varying(20)
);


ALTER TABLE public.course_assignments OWNER TO postgres;

--
-- Name: course_assignments_assignment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.course_assignments_assignment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.course_assignments_assignment_id_seq OWNER TO postgres;

--
-- Name: course_assignments_assignment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.course_assignments_assignment_id_seq OWNED BY public.course_assignments.assignment_id;


--
-- Name: course_course_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.course_course_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.course_course_id_seq OWNER TO postgres;

--
-- Name: course_course_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.course_course_id_seq OWNED BY public.course.course_id;


--
-- Name: course_schedule; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.course_schedule (
    schedule_id integer NOT NULL,
    course_id integer,
    lecturer_id integer,
    classroom_id integer,
    day_of_week character varying(20),
    start_time time without time zone,
    end_time time without time zone
);


ALTER TABLE public.course_schedule OWNER TO postgres;

--
-- Name: course_schedule_schedule_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.course_schedule_schedule_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.course_schedule_schedule_id_seq OWNER TO postgres;

--
-- Name: course_schedule_schedule_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.course_schedule_schedule_id_seq OWNED BY public.course_schedule.schedule_id;


--
-- Name: courses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.courses (
    course_id integer NOT NULL,
    course_code character varying(20) NOT NULL,
    course_name character varying(100) NOT NULL,
    credits integer,
    department_id integer
);


ALTER TABLE public.courses OWNER TO postgres;

--
-- Name: courses_course_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.courses_course_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.courses_course_id_seq OWNER TO postgres;

--
-- Name: courses_course_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.courses_course_id_seq OWNED BY public.courses.course_id;


--
-- Name: department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.department (
    department_id integer NOT NULL,
    department_name character varying(100) NOT NULL,
    faculty_id integer NOT NULL
);


ALTER TABLE public.department OWNER TO postgres;

--
-- Name: department_department_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.department_department_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.department_department_id_seq OWNER TO postgres;

--
-- Name: department_department_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.department_department_id_seq OWNED BY public.department.department_id;


--
-- Name: departments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.departments (
    department_id integer NOT NULL,
    department_name character varying(100) NOT NULL,
    faculty_id integer
);


ALTER TABLE public.departments OWNER TO postgres;

--
-- Name: departments_department_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.departments_department_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.departments_department_id_seq OWNER TO postgres;

--
-- Name: departments_department_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.departments_department_id_seq OWNED BY public.departments.department_id;


--
-- Name: enrollment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enrollment (
    enrollment_id integer NOT NULL,
    student_id integer NOT NULL,
    course_id integer NOT NULL,
    semester character varying(20),
    academic_year character varying(20)
);


ALTER TABLE public.enrollment OWNER TO postgres;

--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.enrollment_enrollment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enrollment_enrollment_id_seq OWNER TO postgres;

--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.enrollment_enrollment_id_seq OWNED BY public.enrollment.enrollment_id;


--
-- Name: enrollments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enrollments (
    enrollment_id integer NOT NULL,
    student_id integer,
    course_id integer,
    semester character varying(20),
    academic_year character varying(20)
);


ALTER TABLE public.enrollments OWNER TO postgres;

--
-- Name: enrollments_enrollment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.enrollments_enrollment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enrollments_enrollment_id_seq OWNER TO postgres;

--
-- Name: enrollments_enrollment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.enrollments_enrollment_id_seq OWNED BY public.enrollments.enrollment_id;


--
-- Name: event_organizer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.event_organizer (
    lecturer_id integer NOT NULL,
    event_id integer NOT NULL
);


ALTER TABLE public.event_organizer OWNER TO postgres;

--
-- Name: event_participant; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.event_participant (
    participant_id integer NOT NULL,
    participant_type character varying(20),
    person_id integer NOT NULL,
    event_id integer NOT NULL,
    CONSTRAINT event_participant_participant_type_check CHECK (((participant_type)::text = ANY ((ARRAY['Student'::character varying, 'Lecturer'::character varying])::text[])))
);


ALTER TABLE public.event_participant OWNER TO postgres;

--
-- Name: event_participant_participant_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.event_participant_participant_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.event_participant_participant_id_seq OWNER TO postgres;

--
-- Name: event_participant_participant_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.event_participant_participant_id_seq OWNED BY public.event_participant.participant_id;


--
-- Name: event_participants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.event_participants (
    participant_id integer NOT NULL,
    event_id integer,
    student_id integer,
    lecturer_id integer
);


ALTER TABLE public.event_participants OWNER TO postgres;

--
-- Name: event_participants_participant_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.event_participants_participant_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.event_participants_participant_id_seq OWNER TO postgres;

--
-- Name: event_participants_participant_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.event_participants_participant_id_seq OWNED BY public.event_participants.participant_id;


--
-- Name: event_participation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.event_participation (
    student_id integer NOT NULL,
    event_id integer NOT NULL
);


ALTER TABLE public.event_participation OWNER TO postgres;

--
-- Name: events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.events (
    event_id integer NOT NULL,
    event_name character varying(100) NOT NULL,
    event_date date,
    venue character varying(100),
    description text
);


ALTER TABLE public.events OWNER TO postgres;

--
-- Name: events_event_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.events_event_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.events_event_id_seq OWNER TO postgres;

--
-- Name: events_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.events_event_id_seq OWNED BY public.events.event_id;


--
-- Name: faculties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.faculties (
    faculty_id integer NOT NULL,
    faculty_name character varying(100) NOT NULL,
    dean_name character varying(100)
);


ALTER TABLE public.faculties OWNER TO postgres;

--
-- Name: faculties_faculty_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.faculties_faculty_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.faculties_faculty_id_seq OWNER TO postgres;

--
-- Name: faculties_faculty_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.faculties_faculty_id_seq OWNED BY public.faculties.faculty_id;


--
-- Name: faculty; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.faculty (
    faculty_id integer NOT NULL,
    faculty_name character varying(100) NOT NULL
);


ALTER TABLE public.faculty OWNER TO postgres;

--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.faculty_faculty_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.faculty_faculty_id_seq OWNER TO postgres;

--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.faculty_faculty_id_seq OWNED BY public.faculty.faculty_id;


--
-- Name: laboratories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.laboratories (
    lab_id integer NOT NULL,
    lab_name character varying(100),
    capacity integer,
    location character varying(100)
);


ALTER TABLE public.laboratories OWNER TO postgres;

--
-- Name: laboratories_lab_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.laboratories_lab_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.laboratories_lab_id_seq OWNER TO postgres;

--
-- Name: laboratories_lab_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.laboratories_lab_id_seq OWNED BY public.laboratories.lab_id;


--
-- Name: laboratory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.laboratory (
    lab_id integer NOT NULL,
    lab_name character varying(100),
    capacity integer
);


ALTER TABLE public.laboratory OWNER TO postgres;

--
-- Name: laboratory_allocation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.laboratory_allocation (
    allocation_id integer NOT NULL,
    course_id integer,
    lab_id integer,
    allocation_date date
);


ALTER TABLE public.laboratory_allocation OWNER TO postgres;

--
-- Name: laboratory_allocation_allocation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.laboratory_allocation_allocation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.laboratory_allocation_allocation_id_seq OWNER TO postgres;

--
-- Name: laboratory_allocation_allocation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.laboratory_allocation_allocation_id_seq OWNED BY public.laboratory_allocation.allocation_id;


--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.laboratory_lab_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.laboratory_lab_id_seq OWNER TO postgres;

--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.laboratory_lab_id_seq OWNED BY public.laboratory.lab_id;


--
-- Name: laboratory_usage; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.laboratory_usage (
    usage_id integer NOT NULL,
    course_id integer,
    lab_id integer
);


ALTER TABLE public.laboratory_usage OWNER TO postgres;

--
-- Name: laboratory_usage_usage_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.laboratory_usage_usage_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.laboratory_usage_usage_id_seq OWNER TO postgres;

--
-- Name: laboratory_usage_usage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.laboratory_usage_usage_id_seq OWNED BY public.laboratory_usage.usage_id;


--
-- Name: lecturer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lecturer (
    lecturer_id integer NOT NULL,
    employee_no character varying(20) NOT NULL,
    first_name character varying(50),
    last_name character varying(50),
    department_id integer NOT NULL
);


ALTER TABLE public.lecturer OWNER TO postgres;

--
-- Name: lecturer_lecturer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.lecturer_lecturer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.lecturer_lecturer_id_seq OWNER TO postgres;

--
-- Name: lecturer_lecturer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.lecturer_lecturer_id_seq OWNED BY public.lecturer.lecturer_id;


--
-- Name: lecturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lecturers (
    lecturer_id integer NOT NULL,
    first_name character varying(50),
    last_name character varying(50),
    email character varying(100),
    phone character varying(20),
    specialization character varying(100),
    department_id integer
);


ALTER TABLE public.lecturers OWNER TO postgres;

--
-- Name: lecturers_lecturer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.lecturers_lecturer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.lecturers_lecturer_id_seq OWNER TO postgres;

--
-- Name: lecturers_lecturer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.lecturers_lecturer_id_seq OWNED BY public.lecturers.lecturer_id;


--
-- Name: person; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.person (
    person_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    gender character varying(10),
    email character varying(100),
    phone character varying(20)
);


ALTER TABLE public.person OWNER TO postgres;

--
-- Name: person_person_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.person_person_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.person_person_id_seq OWNER TO postgres;

--
-- Name: person_person_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.person_person_id_seq OWNED BY public.person.person_id;


--
-- Name: persons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.persons (
    person_id integer NOT NULL,
    first_name character varying(50),
    last_name character varying(50),
    gender public.gender_type,
    email character varying(100),
    phone character varying(20)
);


ALTER TABLE public.persons OWNER TO postgres;

--
-- Name: persons_person_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.persons_person_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.persons_person_id_seq OWNER TO postgres;

--
-- Name: persons_person_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.persons_person_id_seq OWNED BY public.persons.person_id;


--
-- Name: project_participation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project_participation (
    student_id integer NOT NULL,
    project_id integer NOT NULL
);


ALTER TABLE public.project_participation OWNER TO postgres;

--
-- Name: project_supervision; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project_supervision (
    lecturer_id integer NOT NULL,
    project_id integer NOT NULL
);


ALTER TABLE public.project_supervision OWNER TO postgres;

--
-- Name: research_members; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.research_members (
    member_id integer NOT NULL,
    project_id integer,
    lecturer_id integer
);


ALTER TABLE public.research_members OWNER TO postgres;

--
-- Name: research_members_member_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.research_members_member_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.research_members_member_id_seq OWNER TO postgres;

--
-- Name: research_members_member_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.research_members_member_id_seq OWNED BY public.research_members.member_id;


--
-- Name: research_participants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.research_participants (
    participant_id integer NOT NULL,
    project_id integer,
    lecturer_id integer
);


ALTER TABLE public.research_participants OWNER TO postgres;

--
-- Name: research_participants_participant_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.research_participants_participant_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.research_participants_participant_id_seq OWNER TO postgres;

--
-- Name: research_participants_participant_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.research_participants_participant_id_seq OWNED BY public.research_participants.participant_id;


--
-- Name: research_project; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.research_project (
    project_id integer NOT NULL,
    project_title character varying(200),
    start_date date,
    end_date date
);


ALTER TABLE public.research_project OWNER TO postgres;

--
-- Name: research_project_project_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.research_project_project_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.research_project_project_id_seq OWNER TO postgres;

--
-- Name: research_project_project_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.research_project_project_id_seq OWNED BY public.research_project.project_id;


--
-- Name: research_projects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.research_projects (
    project_id integer NOT NULL,
    project_title character varying(200) NOT NULL,
    start_date date,
    end_date date,
    budget numeric(12,2),
    lead_lecturer_id integer
);


ALTER TABLE public.research_projects OWNER TO postgres;

--
-- Name: research_projects_project_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.research_projects_project_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.research_projects_project_id_seq OWNER TO postgres;

--
-- Name: research_projects_project_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.research_projects_project_id_seq OWNED BY public.research_projects.project_id;


--
-- Name: resource_allocation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.resource_allocation (
    allocation_id integer NOT NULL,
    resource_id integer,
    lecturer_id integer,
    student_id integer,
    allocation_date date,
    return_date date
);


ALTER TABLE public.resource_allocation OWNER TO postgres;

--
-- Name: resource_allocation_allocation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.resource_allocation_allocation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.resource_allocation_allocation_id_seq OWNER TO postgres;

--
-- Name: resource_allocation_allocation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.resource_allocation_allocation_id_seq OWNED BY public.resource_allocation.allocation_id;


--
-- Name: resource_allocations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.resource_allocations (
    allocation_id integer NOT NULL,
    resource_id integer,
    allocation_date date,
    return_date date
);


ALTER TABLE public.resource_allocations OWNER TO postgres;

--
-- Name: resource_allocations_allocation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.resource_allocations_allocation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.resource_allocations_allocation_id_seq OWNER TO postgres;

--
-- Name: resource_allocations_allocation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.resource_allocations_allocation_id_seq OWNED BY public.resource_allocations.allocation_id;


--
-- Name: resources; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.resources (
    resource_id integer NOT NULL,
    resource_name character varying(100),
    resource_type character varying(50),
    quantity integer,
    status character varying(30)
);


ALTER TABLE public.resources OWNER TO postgres;

--
-- Name: resources_resource_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.resources_resource_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.resources_resource_id_seq OWNER TO postgres;

--
-- Name: resources_resource_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.resources_resource_id_seq OWNED BY public.resources.resource_id;


--
-- Name: schedules; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.schedules (
    schedule_id integer NOT NULL,
    course_id integer,
    lecturer_id integer,
    classroom_id integer,
    lab_id integer,
    day_of_week character varying(15),
    start_time time without time zone,
    end_time time without time zone,
    CONSTRAINT schedules_check CHECK ((end_time > start_time))
);


ALTER TABLE public.schedules OWNER TO postgres;

--
-- Name: schedules_schedule_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.schedules_schedule_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.schedules_schedule_id_seq OWNER TO postgres;

--
-- Name: schedules_schedule_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.schedules_schedule_id_seq OWNED BY public.schedules.schedule_id;


--
-- Name: student; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student (
    student_id integer NOT NULL,
    reg_no character varying(20) NOT NULL,
    first_name character varying(50),
    last_name character varying(50),
    email character varying(100),
    department_id integer NOT NULL
);


ALTER TABLE public.student OWNER TO postgres;

--
-- Name: students; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.students (
    student_id integer NOT NULL,
    reg_no character varying(20) NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    gender character varying(10),
    email character varying(100),
    phone character varying(20),
    department_id integer,
    enrollment_date date
);


ALTER TABLE public.students OWNER TO postgres;

--
-- Name: student_course_view; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.student_course_view AS
 SELECT s.reg_no,
    s.first_name,
    s.last_name,
    c.course_code,
    c.course_name
   FROM ((public.students s
     JOIN public.enrollments e ON ((s.student_id = e.student_id)))
     JOIN public.courses c ON ((e.course_id = c.course_id)));


ALTER VIEW public.student_course_view OWNER TO postgres;

--
-- Name: student_student_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.student_student_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.student_student_id_seq OWNER TO postgres;

--
-- Name: student_student_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.student_student_id_seq OWNED BY public.student.student_id;


--
-- Name: students_student_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.students_student_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.students_student_id_seq OWNER TO postgres;

--
-- Name: students_student_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.students_student_id_seq OWNED BY public.students.student_id;


--
-- Name: supervision; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.supervision (
    supervision_id integer NOT NULL,
    student_id integer,
    lecturer_id integer,
    project_title character varying(200),
    start_date date,
    end_date date
);


ALTER TABLE public.supervision OWNER TO postgres;

--
-- Name: supervision_supervision_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.supervision_supervision_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.supervision_supervision_id_seq OWNER TO postgres;

--
-- Name: supervision_supervision_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.supervision_supervision_id_seq OWNED BY public.supervision.supervision_id;


--
-- Name: teaches; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teaches (
    lecturer_id integer NOT NULL,
    course_id integer NOT NULL
);


ALTER TABLE public.teaches OWNER TO postgres;

--
-- Name: academic_event event_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_event ALTER COLUMN event_id SET DEFAULT nextval('public.academic_event_event_id_seq'::regclass);


--
-- Name: academic_events event_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_events ALTER COLUMN event_id SET DEFAULT nextval('public.academic_events_event_id_seq'::regclass);


--
-- Name: academic_mentorship mentorship_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_mentorship ALTER COLUMN mentorship_id SET DEFAULT nextval('public.academic_mentorship_mentorship_id_seq'::regclass);


--
-- Name: academic_space space_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_space ALTER COLUMN space_id SET DEFAULT nextval('public.academic_space_space_id_seq'::regclass);


--
-- Name: attendance attendance_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance ALTER COLUMN attendance_id SET DEFAULT nextval('public.attendance_attendance_id_seq'::regclass);


--
-- Name: classroom classroom_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom ALTER COLUMN classroom_id SET DEFAULT nextval('public.classroom_classroom_id_seq'::regclass);


--
-- Name: classroom_schedule schedule_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom_schedule ALTER COLUMN schedule_id SET DEFAULT nextval('public.classroom_schedule_schedule_id_seq'::regclass);


--
-- Name: classrooms classroom_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classrooms ALTER COLUMN classroom_id SET DEFAULT nextval('public.classrooms_classroom_id_seq'::regclass);


--
-- Name: course course_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course ALTER COLUMN course_id SET DEFAULT nextval('public.course_course_id_seq'::regclass);


--
-- Name: course_assignments assignment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('public.course_assignments_assignment_id_seq'::regclass);


--
-- Name: course_schedule schedule_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_schedule ALTER COLUMN schedule_id SET DEFAULT nextval('public.course_schedule_schedule_id_seq'::regclass);


--
-- Name: courses course_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courses ALTER COLUMN course_id SET DEFAULT nextval('public.courses_course_id_seq'::regclass);


--
-- Name: department department_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department ALTER COLUMN department_id SET DEFAULT nextval('public.department_department_id_seq'::regclass);


--
-- Name: departments department_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments ALTER COLUMN department_id SET DEFAULT nextval('public.departments_department_id_seq'::regclass);


--
-- Name: enrollment enrollment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment ALTER COLUMN enrollment_id SET DEFAULT nextval('public.enrollment_enrollment_id_seq'::regclass);


--
-- Name: enrollments enrollment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments ALTER COLUMN enrollment_id SET DEFAULT nextval('public.enrollments_enrollment_id_seq'::regclass);


--
-- Name: event_participant participant_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_participant ALTER COLUMN participant_id SET DEFAULT nextval('public.event_participant_participant_id_seq'::regclass);


--
-- Name: event_participants participant_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_participants ALTER COLUMN participant_id SET DEFAULT nextval('public.event_participants_participant_id_seq'::regclass);


--
-- Name: events event_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events ALTER COLUMN event_id SET DEFAULT nextval('public.events_event_id_seq'::regclass);


--
-- Name: faculties faculty_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculties ALTER COLUMN faculty_id SET DEFAULT nextval('public.faculties_faculty_id_seq'::regclass);


--
-- Name: faculty faculty_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty ALTER COLUMN faculty_id SET DEFAULT nextval('public.faculty_faculty_id_seq'::regclass);


--
-- Name: laboratories lab_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratories ALTER COLUMN lab_id SET DEFAULT nextval('public.laboratories_lab_id_seq'::regclass);


--
-- Name: laboratory lab_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory ALTER COLUMN lab_id SET DEFAULT nextval('public.laboratory_lab_id_seq'::regclass);


--
-- Name: laboratory_allocation allocation_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory_allocation ALTER COLUMN allocation_id SET DEFAULT nextval('public.laboratory_allocation_allocation_id_seq'::regclass);


--
-- Name: laboratory_usage usage_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory_usage ALTER COLUMN usage_id SET DEFAULT nextval('public.laboratory_usage_usage_id_seq'::regclass);


--
-- Name: lecturer lecturer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturer ALTER COLUMN lecturer_id SET DEFAULT nextval('public.lecturer_lecturer_id_seq'::regclass);


--
-- Name: lecturers lecturer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturers ALTER COLUMN lecturer_id SET DEFAULT nextval('public.lecturers_lecturer_id_seq'::regclass);


--
-- Name: person person_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.person ALTER COLUMN person_id SET DEFAULT nextval('public.person_person_id_seq'::regclass);


--
-- Name: persons person_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.persons ALTER COLUMN person_id SET DEFAULT nextval('public.persons_person_id_seq'::regclass);


--
-- Name: research_members member_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_members ALTER COLUMN member_id SET DEFAULT nextval('public.research_members_member_id_seq'::regclass);


--
-- Name: research_participants participant_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_participants ALTER COLUMN participant_id SET DEFAULT nextval('public.research_participants_participant_id_seq'::regclass);


--
-- Name: research_project project_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_project ALTER COLUMN project_id SET DEFAULT nextval('public.research_project_project_id_seq'::regclass);


--
-- Name: research_projects project_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_projects ALTER COLUMN project_id SET DEFAULT nextval('public.research_projects_project_id_seq'::regclass);


--
-- Name: resource_allocation allocation_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource_allocation ALTER COLUMN allocation_id SET DEFAULT nextval('public.resource_allocation_allocation_id_seq'::regclass);


--
-- Name: resource_allocations allocation_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource_allocations ALTER COLUMN allocation_id SET DEFAULT nextval('public.resource_allocations_allocation_id_seq'::regclass);


--
-- Name: resources resource_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resources ALTER COLUMN resource_id SET DEFAULT nextval('public.resources_resource_id_seq'::regclass);


--
-- Name: schedules schedule_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.schedules ALTER COLUMN schedule_id SET DEFAULT nextval('public.schedules_schedule_id_seq'::regclass);


--
-- Name: student student_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student ALTER COLUMN student_id SET DEFAULT nextval('public.student_student_id_seq'::regclass);


--
-- Name: students student_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students ALTER COLUMN student_id SET DEFAULT nextval('public.students_student_id_seq'::regclass);


--
-- Name: supervision supervision_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supervision ALTER COLUMN supervision_id SET DEFAULT nextval('public.supervision_supervision_id_seq'::regclass);


--
-- Data for Name: academic_event; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.academic_event (event_id, event_name, event_date, venue) FROM stdin;
1	Academic Event 1	2026-06-17	Main Hall
2	Academic Event 2	2026-06-18	Main Hall
3	Academic Event 3	2026-06-19	Main Hall
4	Academic Event 4	2026-06-20	Main Hall
5	Academic Event 5	2026-06-21	Main Hall
6	Academic Event 6	2026-06-22	Main Hall
7	Academic Event 7	2026-06-23	Main Hall
8	Academic Event 8	2026-06-24	Main Hall
9	Academic Event 9	2026-06-25	Main Hall
10	Academic Event 10	2026-06-26	Main Hall
11	Academic Event 11	2026-06-27	Main Hall
12	Academic Event 12	2026-06-28	Main Hall
13	Academic Event 13	2026-06-29	Main Hall
14	Academic Event 14	2026-06-30	Main Hall
15	Academic Event 15	2026-07-01	Main Hall
16	Academic Event 16	2026-07-02	Main Hall
17	Academic Event 17	2026-07-03	Main Hall
18	Academic Event 18	2026-07-04	Main Hall
19	Academic Event 19	2026-07-05	Main Hall
20	Academic Event 20	2026-07-06	Main Hall
21	Academic Event 21	2026-07-07	Main Hall
22	Academic Event 22	2026-07-08	Main Hall
23	Academic Event 23	2026-07-09	Main Hall
24	Academic Event 24	2026-07-10	Main Hall
25	Academic Event 25	2026-07-11	Main Hall
26	Academic Event 26	2026-07-12	Main Hall
27	Academic Event 27	2026-07-13	Main Hall
28	Academic Event 28	2026-07-14	Main Hall
29	Academic Event 29	2026-07-15	Main Hall
30	Academic Event 30	2026-07-16	Main Hall
\.


--
-- Data for Name: academic_events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.academic_events (event_id, event_name, event_date, venue, description) FROM stdin;
1	Research Conference	2026-06-15	Main Hall	Annual Academic Research Conference
\.


--
-- Data for Name: academic_mentorship; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.academic_mentorship (mentorship_id, lecturer_id, student_id, project_id, mentorship_start) FROM stdin;
\.


--
-- Data for Name: academic_space; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.academic_space (space_id, space_name, capacity, location) FROM stdin;
\.


--
-- Data for Name: attendance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attendance (attendance_id, student_id, course_id, attendance_date, status) FROM stdin;
\.


--
-- Data for Name: classroom; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.classroom (classroom_id, room_number, capacity) FROM stdin;
1	A1	51
2	A2	52
3	A3	53
4	A4	54
5	A5	55
6	A6	56
7	A7	57
8	A8	58
9	A9	59
10	A10	60
\.


--
-- Data for Name: classroom_schedule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.classroom_schedule (schedule_id, course_id, classroom_id, day_of_week) FROM stdin;
\.


--
-- Data for Name: classrooms; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.classrooms (classroom_id, room_number, capacity, building_name) FROM stdin;
1	A101	100	Main Block
2	B201	80	Science Block
\.


--
-- Data for Name: course; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.course (course_id, course_code, course_name, department_id) FROM stdin;
\.


--
-- Data for Name: course_assignments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.course_assignments (assignment_id, lecturer_id, course_id, semester, academic_year) FROM stdin;
\.


--
-- Data for Name: course_schedule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.course_schedule (schedule_id, course_id, lecturer_id, classroom_id, day_of_week, start_time, end_time) FROM stdin;
\.


--
-- Data for Name: courses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.courses (course_id, course_code, course_name, credits, department_id) FROM stdin;
1	CSC301	Database Systems	3	1
2	CSC302	Computer Networks	3	2
\.


--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.department (department_id, department_name, faculty_id) FROM stdin;
2	Department 1	1
3	Department 2	2
4	Department 3	3
5	Department 4	4
6	Department 5	5
7	Department 6	6
8	Department 7	7
9	Department 8	8
10	Department 9	9
11	Department 10	10
12	Department 11	1
13	Department 12	2
14	Department 13	3
15	Department 14	4
16	Department 15	5
17	Department 16	6
18	Department 17	7
19	Department 18	8
20	Department 19	9
21	Department 20	10
\.


--
-- Data for Name: departments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.departments (department_id, department_name, faculty_id) FROM stdin;
1	Computer Science	1
2	Information Technology	1
3	Accounting	2
4	Computer Science	1
5	Information Technology	1
6	Accounting	2
7	Computer Science	1
\.


--
-- Data for Name: enrollment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enrollment (enrollment_id, student_id, course_id, semester, academic_year) FROM stdin;
\.


--
-- Data for Name: enrollments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enrollments (enrollment_id, student_id, course_id, semester, academic_year) FROM stdin;
1	1	1	Semester I	2025/2026
2	2	2	Semester I	2025/2026
\.


--
-- Data for Name: event_organizer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.event_organizer (lecturer_id, event_id) FROM stdin;
\.


--
-- Data for Name: event_participant; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.event_participant (participant_id, participant_type, person_id, event_id) FROM stdin;
\.


--
-- Data for Name: event_participants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.event_participants (participant_id, event_id, student_id, lecturer_id) FROM stdin;
\.


--
-- Data for Name: event_participation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.event_participation (student_id, event_id) FROM stdin;
\.


--
-- Data for Name: events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.events (event_id, event_name, event_date, venue, description) FROM stdin;
\.


--
-- Data for Name: faculties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.faculties (faculty_id, faculty_name, dean_name) FROM stdin;
1	Faculty of Science	Dr. Jean Bosco
2	Faculty of Business	Dr. Alice Uwase
\.


--
-- Data for Name: faculty; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.faculty (faculty_id, faculty_name) FROM stdin;
1	Faculty 1
2	Faculty 2
3	Faculty 3
4	Faculty 4
5	Faculty 5
6	Faculty 6
7	Faculty 7
8	Faculty 8
9	Faculty 9
10	Faculty 10
\.


--
-- Data for Name: laboratories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.laboratories (lab_id, lab_name, capacity, location) FROM stdin;
1	Networking Lab	40	Science Block
2	Programming Lab	50	ICT Block
\.


--
-- Data for Name: laboratory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.laboratory (lab_id, lab_name, capacity) FROM stdin;
1	Laboratory 1	31
2	Laboratory 2	32
3	Laboratory 3	33
4	Laboratory 4	34
5	Laboratory 5	35
6	Laboratory 6	36
7	Laboratory 7	37
8	Laboratory 8	38
9	Laboratory 9	39
10	Laboratory 10	40
\.


--
-- Data for Name: laboratory_allocation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.laboratory_allocation (allocation_id, course_id, lab_id, allocation_date) FROM stdin;
\.


--
-- Data for Name: laboratory_usage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.laboratory_usage (usage_id, course_id, lab_id) FROM stdin;
\.


--
-- Data for Name: lecturer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lecturer (lecturer_id, employee_no, first_name, last_name, department_id) FROM stdin;
\.


--
-- Data for Name: lecturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lecturers (lecturer_id, first_name, last_name, email, phone, specialization, department_id) FROM stdin;
1	Samuel	Uwimana	samuel@kiu.ac.rw	0788111111	Database Systems	1
2	Alice	Mukeshimana	alice@kiu.ac.rw	0788222222	Networking	2
3	Samuel	Uwimana	samuel@gmail.com	0788111111	Database Systems	1
4	Alice	Mukeshimana	alice@gmail.com	0788222222	Networking	2
\.


--
-- Data for Name: person; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.person (person_id, first_name, last_name, gender, email, phone) FROM stdin;
\.


--
-- Data for Name: persons; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.persons (person_id, first_name, last_name, gender, email, phone) FROM stdin;
\.


--
-- Data for Name: project_participation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project_participation (student_id, project_id) FROM stdin;
\.


--
-- Data for Name: project_supervision; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project_supervision (lecturer_id, project_id) FROM stdin;
\.


--
-- Data for Name: research_members; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.research_members (member_id, project_id, lecturer_id) FROM stdin;
\.


--
-- Data for Name: research_participants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.research_participants (participant_id, project_id, lecturer_id) FROM stdin;
\.


--
-- Data for Name: research_project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.research_project (project_id, project_title, start_date, end_date) FROM stdin;
1	Research Project 1	2026-06-16	2026-12-13
2	Research Project 2	2026-06-16	2026-12-13
3	Research Project 3	2026-06-16	2026-12-13
4	Research Project 4	2026-06-16	2026-12-13
5	Research Project 5	2026-06-16	2026-12-13
6	Research Project 6	2026-06-16	2026-12-13
7	Research Project 7	2026-06-16	2026-12-13
8	Research Project 8	2026-06-16	2026-12-13
9	Research Project 9	2026-06-16	2026-12-13
10	Research Project 10	2026-06-16	2026-12-13
11	Research Project 11	2026-06-16	2026-12-13
12	Research Project 12	2026-06-16	2026-12-13
13	Research Project 13	2026-06-16	2026-12-13
14	Research Project 14	2026-06-16	2026-12-13
15	Research Project 15	2026-06-16	2026-12-13
16	Research Project 16	2026-06-16	2026-12-13
17	Research Project 17	2026-06-16	2026-12-13
18	Research Project 18	2026-06-16	2026-12-13
19	Research Project 19	2026-06-16	2026-12-13
20	Research Project 20	2026-06-16	2026-12-13
\.


--
-- Data for Name: research_projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.research_projects (project_id, project_title, start_date, end_date, budget, lead_lecturer_id) FROM stdin;
\.


--
-- Data for Name: resource_allocation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.resource_allocation (allocation_id, resource_id, lecturer_id, student_id, allocation_date, return_date) FROM stdin;
\.


--
-- Data for Name: resource_allocations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.resource_allocations (allocation_id, resource_id, allocation_date, return_date) FROM stdin;
\.


--
-- Data for Name: resources; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.resources (resource_id, resource_name, resource_type, quantity, status) FROM stdin;
\.


--
-- Data for Name: schedules; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.schedules (schedule_id, course_id, lecturer_id, classroom_id, lab_id, day_of_week, start_time, end_time) FROM stdin;
\.


--
-- Data for Name: student; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student (student_id, reg_no, first_name, last_name, email, department_id) FROM stdin;
\.


--
-- Data for Name: students; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.students (student_id, reg_no, first_name, last_name, gender, email, phone, department_id, enrollment_date) FROM stdin;
1	KIU001	John	Niyonzima	Male	john@kiu.ac.rw	0788000001	1	2025-09-01
2	KIU002	Grace	Mukamana	Female	grace@kiu.ac.rw	0788000002	2	2025-09-01
\.


--
-- Data for Name: supervision; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.supervision (supervision_id, student_id, lecturer_id, project_title, start_date, end_date) FROM stdin;
\.


--
-- Data for Name: teaches; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teaches (lecturer_id, course_id) FROM stdin;
\.


--
-- Name: academic_event_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.academic_event_event_id_seq', 30, true);


--
-- Name: academic_events_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.academic_events_event_id_seq', 1, true);


--
-- Name: academic_mentorship_mentorship_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.academic_mentorship_mentorship_id_seq', 1, false);


--
-- Name: academic_space_space_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.academic_space_space_id_seq', 1, false);


--
-- Name: attendance_attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attendance_attendance_id_seq', 1, false);


--
-- Name: classroom_classroom_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.classroom_classroom_id_seq', 10, true);


--
-- Name: classroom_schedule_schedule_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.classroom_schedule_schedule_id_seq', 1, false);


--
-- Name: classrooms_classroom_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.classrooms_classroom_id_seq', 2, true);


--
-- Name: course_assignments_assignment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_assignments_assignment_id_seq', 1, false);


--
-- Name: course_course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_course_id_seq', 1, false);


--
-- Name: course_schedule_schedule_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_schedule_schedule_id_seq', 1, false);


--
-- Name: courses_course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.courses_course_id_seq', 3, true);


--
-- Name: department_department_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.department_department_id_seq', 21, true);


--
-- Name: departments_department_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.departments_department_id_seq', 7, true);


--
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enrollment_enrollment_id_seq', 100, true);


--
-- Name: enrollments_enrollment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enrollments_enrollment_id_seq', 2, true);


--
-- Name: event_participant_participant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.event_participant_participant_id_seq', 1, false);


--
-- Name: event_participants_participant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.event_participants_participant_id_seq', 1, false);


--
-- Name: events_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.events_event_id_seq', 1, false);


--
-- Name: faculties_faculty_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.faculties_faculty_id_seq', 4, true);


--
-- Name: faculty_faculty_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.faculty_faculty_id_seq', 10, true);


--
-- Name: laboratories_lab_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.laboratories_lab_id_seq', 2, true);


--
-- Name: laboratory_allocation_allocation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.laboratory_allocation_allocation_id_seq', 1, false);


--
-- Name: laboratory_lab_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.laboratory_lab_id_seq', 10, true);


--
-- Name: laboratory_usage_usage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.laboratory_usage_usage_id_seq', 1, false);


--
-- Name: lecturer_lecturer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.lecturer_lecturer_id_seq', 1, false);


--
-- Name: lecturers_lecturer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.lecturers_lecturer_id_seq', 4, true);


--
-- Name: person_person_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.person_person_id_seq', 1, false);


--
-- Name: persons_person_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.persons_person_id_seq', 1, false);


--
-- Name: research_members_member_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.research_members_member_id_seq', 1, false);


--
-- Name: research_participants_participant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.research_participants_participant_id_seq', 1, false);


--
-- Name: research_project_project_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.research_project_project_id_seq', 20, true);


--
-- Name: research_projects_project_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.research_projects_project_id_seq', 1, false);


--
-- Name: resource_allocation_allocation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.resource_allocation_allocation_id_seq', 1, false);


--
-- Name: resource_allocations_allocation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.resource_allocations_allocation_id_seq', 1, false);


--
-- Name: resources_resource_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.resources_resource_id_seq', 1, false);


--
-- Name: schedules_schedule_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.schedules_schedule_id_seq', 1, false);


--
-- Name: student_student_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_student_id_seq', 100, true);


--
-- Name: students_student_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.students_student_id_seq', 4, true);


--
-- Name: supervision_supervision_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.supervision_supervision_id_seq', 1, false);


--
-- Name: academic_event academic_event_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_event
    ADD CONSTRAINT academic_event_pkey PRIMARY KEY (event_id);


--
-- Name: academic_events academic_events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_events
    ADD CONSTRAINT academic_events_pkey PRIMARY KEY (event_id);


--
-- Name: academic_mentorship academic_mentorship_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_mentorship
    ADD CONSTRAINT academic_mentorship_pkey PRIMARY KEY (mentorship_id);


--
-- Name: academic_space academic_space_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_space
    ADD CONSTRAINT academic_space_pkey PRIMARY KEY (space_id);


--
-- Name: attendance attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_pkey PRIMARY KEY (attendance_id);


--
-- Name: classroom classroom_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom
    ADD CONSTRAINT classroom_pkey PRIMARY KEY (classroom_id);


--
-- Name: classroom_schedule classroom_schedule_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom_schedule
    ADD CONSTRAINT classroom_schedule_pkey PRIMARY KEY (schedule_id);


--
-- Name: classrooms classrooms_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classrooms
    ADD CONSTRAINT classrooms_pkey PRIMARY KEY (classroom_id);


--
-- Name: classrooms classrooms_room_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classrooms
    ADD CONSTRAINT classrooms_room_number_key UNIQUE (room_number);


--
-- Name: course_assignments course_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_assignments
    ADD CONSTRAINT course_assignments_pkey PRIMARY KEY (assignment_id);


--
-- Name: course course_course_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_course_code_key UNIQUE (course_code);


--
-- Name: course course_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_pkey PRIMARY KEY (course_id);


--
-- Name: course_schedule course_schedule_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_schedule
    ADD CONSTRAINT course_schedule_pkey PRIMARY KEY (schedule_id);


--
-- Name: courses courses_course_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_course_code_key UNIQUE (course_code);


--
-- Name: courses courses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_pkey PRIMARY KEY (course_id);


--
-- Name: department department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_pkey PRIMARY KEY (department_id);


--
-- Name: departments departments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_pkey PRIMARY KEY (department_id);


--
-- Name: enrollment enrollment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment
    ADD CONSTRAINT enrollment_pkey PRIMARY KEY (enrollment_id);


--
-- Name: enrollments enrollments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_pkey PRIMARY KEY (enrollment_id);


--
-- Name: enrollments enrollments_student_id_course_id_semester_academic_year_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_student_id_course_id_semester_academic_year_key UNIQUE (student_id, course_id, semester, academic_year);


--
-- Name: event_organizer event_organizer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_organizer
    ADD CONSTRAINT event_organizer_pkey PRIMARY KEY (lecturer_id, event_id);


--
-- Name: event_participant event_participant_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_participant
    ADD CONSTRAINT event_participant_pkey PRIMARY KEY (participant_id);


--
-- Name: event_participants event_participants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_participants
    ADD CONSTRAINT event_participants_pkey PRIMARY KEY (participant_id);


--
-- Name: event_participation event_participation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_participation
    ADD CONSTRAINT event_participation_pkey PRIMARY KEY (student_id, event_id);


--
-- Name: events events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_pkey PRIMARY KEY (event_id);


--
-- Name: faculties faculties_faculty_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculties
    ADD CONSTRAINT faculties_faculty_name_key UNIQUE (faculty_name);


--
-- Name: faculties faculties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculties
    ADD CONSTRAINT faculties_pkey PRIMARY KEY (faculty_id);


--
-- Name: faculty faculty_faculty_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty
    ADD CONSTRAINT faculty_faculty_name_key UNIQUE (faculty_name);


--
-- Name: faculty faculty_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faculty
    ADD CONSTRAINT faculty_pkey PRIMARY KEY (faculty_id);


--
-- Name: laboratories laboratories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratories
    ADD CONSTRAINT laboratories_pkey PRIMARY KEY (lab_id);


--
-- Name: laboratory_allocation laboratory_allocation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory_allocation
    ADD CONSTRAINT laboratory_allocation_pkey PRIMARY KEY (allocation_id);


--
-- Name: laboratory laboratory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory
    ADD CONSTRAINT laboratory_pkey PRIMARY KEY (lab_id);


--
-- Name: laboratory_usage laboratory_usage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory_usage
    ADD CONSTRAINT laboratory_usage_pkey PRIMARY KEY (usage_id);


--
-- Name: lecturer lecturer_employee_no_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturer
    ADD CONSTRAINT lecturer_employee_no_key UNIQUE (employee_no);


--
-- Name: lecturer lecturer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturer
    ADD CONSTRAINT lecturer_pkey PRIMARY KEY (lecturer_id);


--
-- Name: lecturers lecturers_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturers
    ADD CONSTRAINT lecturers_email_key UNIQUE (email);


--
-- Name: lecturers lecturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturers
    ADD CONSTRAINT lecturers_pkey PRIMARY KEY (lecturer_id);


--
-- Name: person person_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.person
    ADD CONSTRAINT person_email_key UNIQUE (email);


--
-- Name: person person_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.person
    ADD CONSTRAINT person_pkey PRIMARY KEY (person_id);


--
-- Name: persons persons_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.persons
    ADD CONSTRAINT persons_email_key UNIQUE (email);


--
-- Name: persons persons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.persons
    ADD CONSTRAINT persons_pkey PRIMARY KEY (person_id);


--
-- Name: project_participation project_participation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_participation
    ADD CONSTRAINT project_participation_pkey PRIMARY KEY (student_id, project_id);


--
-- Name: project_supervision project_supervision_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_supervision
    ADD CONSTRAINT project_supervision_pkey PRIMARY KEY (lecturer_id, project_id);


--
-- Name: research_members research_members_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_members
    ADD CONSTRAINT research_members_pkey PRIMARY KEY (member_id);


--
-- Name: research_participants research_participants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_participants
    ADD CONSTRAINT research_participants_pkey PRIMARY KEY (participant_id);


--
-- Name: research_project research_project_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_project
    ADD CONSTRAINT research_project_pkey PRIMARY KEY (project_id);


--
-- Name: research_projects research_projects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_projects
    ADD CONSTRAINT research_projects_pkey PRIMARY KEY (project_id);


--
-- Name: resource_allocation resource_allocation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource_allocation
    ADD CONSTRAINT resource_allocation_pkey PRIMARY KEY (allocation_id);


--
-- Name: resource_allocations resource_allocations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource_allocations
    ADD CONSTRAINT resource_allocations_pkey PRIMARY KEY (allocation_id);


--
-- Name: resources resources_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resources
    ADD CONSTRAINT resources_pkey PRIMARY KEY (resource_id);


--
-- Name: schedules schedules_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.schedules
    ADD CONSTRAINT schedules_pkey PRIMARY KEY (schedule_id);


--
-- Name: student student_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student
    ADD CONSTRAINT student_pkey PRIMARY KEY (student_id);


--
-- Name: student student_reg_no_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student
    ADD CONSTRAINT student_reg_no_key UNIQUE (reg_no);


--
-- Name: students students_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_email_key UNIQUE (email);


--
-- Name: students students_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_pkey PRIMARY KEY (student_id);


--
-- Name: students students_reg_no_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_reg_no_key UNIQUE (reg_no);


--
-- Name: supervision supervision_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supervision
    ADD CONSTRAINT supervision_pkey PRIMARY KEY (supervision_id);


--
-- Name: teaches teaches_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teaches
    ADD CONSTRAINT teaches_pkey PRIMARY KEY (lecturer_id, course_id);


--
-- Name: idx_course_department; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_course_department ON public.courses USING btree (department_id);


--
-- Name: idx_enrollment_course; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_enrollment_course ON public.enrollments USING btree (course_id);


--
-- Name: idx_enrollment_student; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_enrollment_student ON public.enrollments USING btree (student_id);


--
-- Name: idx_student_department; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_student_department ON public.students USING btree (department_id);


--
-- Name: academic_mentorship academic_mentorship_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.academic_mentorship
    ADD CONSTRAINT academic_mentorship_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.research_project(project_id);


--
-- Name: attendance attendance_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.courses(course_id);


--
-- Name: attendance attendance_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id);


--
-- Name: classroom_schedule classroom_schedule_classroom_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom_schedule
    ADD CONSTRAINT classroom_schedule_classroom_id_fkey FOREIGN KEY (classroom_id) REFERENCES public.classroom(classroom_id);


--
-- Name: classroom_schedule classroom_schedule_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom_schedule
    ADD CONSTRAINT classroom_schedule_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.course(course_id);


--
-- Name: course_assignments course_assignments_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_assignments
    ADD CONSTRAINT course_assignments_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.courses(course_id);


--
-- Name: course_assignments course_assignments_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_assignments
    ADD CONSTRAINT course_assignments_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES public.lecturers(lecturer_id);


--
-- Name: course course_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.department(department_id);


--
-- Name: course_schedule course_schedule_classroom_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_schedule
    ADD CONSTRAINT course_schedule_classroom_id_fkey FOREIGN KEY (classroom_id) REFERENCES public.classrooms(classroom_id);


--
-- Name: course_schedule course_schedule_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_schedule
    ADD CONSTRAINT course_schedule_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.courses(course_id);


--
-- Name: course_schedule course_schedule_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_schedule
    ADD CONSTRAINT course_schedule_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES public.lecturers(lecturer_id);


--
-- Name: courses courses_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(department_id);


--
-- Name: department department_faculty_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_faculty_id_fkey FOREIGN KEY (faculty_id) REFERENCES public.faculty(faculty_id);


--
-- Name: departments departments_faculty_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_faculty_id_fkey FOREIGN KEY (faculty_id) REFERENCES public.faculties(faculty_id);


--
-- Name: enrollment enrollment_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment
    ADD CONSTRAINT enrollment_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.course(course_id);


--
-- Name: enrollment enrollment_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment
    ADD CONSTRAINT enrollment_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.student(student_id);


--
-- Name: enrollments enrollments_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.courses(course_id);


--
-- Name: enrollments enrollments_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id);


--
-- Name: event_organizer event_organizer_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_organizer
    ADD CONSTRAINT event_organizer_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.academic_event(event_id);


--
-- Name: event_organizer event_organizer_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_organizer
    ADD CONSTRAINT event_organizer_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES public.lecturer(lecturer_id);


--
-- Name: event_participant event_participant_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_participant
    ADD CONSTRAINT event_participant_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.academic_event(event_id);


--
-- Name: event_participants event_participants_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_participants
    ADD CONSTRAINT event_participants_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.academic_events(event_id);


--
-- Name: event_participants event_participants_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_participants
    ADD CONSTRAINT event_participants_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES public.lecturers(lecturer_id);


--
-- Name: event_participants event_participants_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_participants
    ADD CONSTRAINT event_participants_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id);


--
-- Name: event_participation event_participation_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_participation
    ADD CONSTRAINT event_participation_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.academic_event(event_id);


--
-- Name: event_participation event_participation_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event_participation
    ADD CONSTRAINT event_participation_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.student(student_id);


--
-- Name: laboratory_allocation laboratory_allocation_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory_allocation
    ADD CONSTRAINT laboratory_allocation_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.courses(course_id);


--
-- Name: laboratory_allocation laboratory_allocation_lab_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory_allocation
    ADD CONSTRAINT laboratory_allocation_lab_id_fkey FOREIGN KEY (lab_id) REFERENCES public.laboratories(lab_id);


--
-- Name: laboratory_usage laboratory_usage_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory_usage
    ADD CONSTRAINT laboratory_usage_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.course(course_id);


--
-- Name: laboratory_usage laboratory_usage_lab_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.laboratory_usage
    ADD CONSTRAINT laboratory_usage_lab_id_fkey FOREIGN KEY (lab_id) REFERENCES public.laboratory(lab_id);


--
-- Name: lecturer lecturer_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturer
    ADD CONSTRAINT lecturer_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.department(department_id);


--
-- Name: lecturers lecturers_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturers
    ADD CONSTRAINT lecturers_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(department_id);


--
-- Name: project_participation project_participation_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_participation
    ADD CONSTRAINT project_participation_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.research_project(project_id);


--
-- Name: project_participation project_participation_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_participation
    ADD CONSTRAINT project_participation_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.student(student_id);


--
-- Name: project_supervision project_supervision_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_supervision
    ADD CONSTRAINT project_supervision_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES public.lecturer(lecturer_id);


--
-- Name: project_supervision project_supervision_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project_supervision
    ADD CONSTRAINT project_supervision_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.research_project(project_id);


--
-- Name: research_members research_members_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_members
    ADD CONSTRAINT research_members_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES public.lecturers(lecturer_id);


--
-- Name: research_members research_members_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_members
    ADD CONSTRAINT research_members_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.research_projects(project_id);


--
-- Name: research_participants research_participants_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_participants
    ADD CONSTRAINT research_participants_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES public.lecturers(lecturer_id);


--
-- Name: research_participants research_participants_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_participants
    ADD CONSTRAINT research_participants_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.research_projects(project_id);


--
-- Name: research_projects research_projects_lead_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.research_projects
    ADD CONSTRAINT research_projects_lead_lecturer_id_fkey FOREIGN KEY (lead_lecturer_id) REFERENCES public.lecturers(lecturer_id);


--
-- Name: resource_allocation resource_allocation_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource_allocation
    ADD CONSTRAINT resource_allocation_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES public.lecturers(lecturer_id);


--
-- Name: resource_allocation resource_allocation_resource_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource_allocation
    ADD CONSTRAINT resource_allocation_resource_id_fkey FOREIGN KEY (resource_id) REFERENCES public.resources(resource_id);


--
-- Name: resource_allocation resource_allocation_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource_allocation
    ADD CONSTRAINT resource_allocation_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id);


--
-- Name: resource_allocations resource_allocations_resource_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.resource_allocations
    ADD CONSTRAINT resource_allocations_resource_id_fkey FOREIGN KEY (resource_id) REFERENCES public.resources(resource_id);


--
-- Name: schedules schedules_classroom_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.schedules
    ADD CONSTRAINT schedules_classroom_id_fkey FOREIGN KEY (classroom_id) REFERENCES public.classrooms(classroom_id);


--
-- Name: schedules schedules_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.schedules
    ADD CONSTRAINT schedules_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.courses(course_id);


--
-- Name: schedules schedules_lab_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.schedules
    ADD CONSTRAINT schedules_lab_id_fkey FOREIGN KEY (lab_id) REFERENCES public.laboratories(lab_id);


--
-- Name: schedules schedules_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.schedules
    ADD CONSTRAINT schedules_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES public.lecturers(lecturer_id);


--
-- Name: student student_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student
    ADD CONSTRAINT student_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.department(department_id);


--
-- Name: students students_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(department_id);


--
-- Name: supervision supervision_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supervision
    ADD CONSTRAINT supervision_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES public.lecturers(lecturer_id);


--
-- Name: supervision supervision_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supervision
    ADD CONSTRAINT supervision_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id);


--
-- Name: teaches teaches_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teaches
    ADD CONSTRAINT teaches_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.course(course_id);


--
-- Name: teaches teaches_lecturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teaches
    ADD CONSTRAINT teaches_lecturer_id_fkey FOREIGN KEY (lecturer_id) REFERENCES public.lecturer(lecturer_id);


--
-- Name: TABLE academic_events; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.academic_events TO academic_admin;


--
-- Name: TABLE attendance; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE public.attendance TO lecturer_user;
GRANT ALL ON TABLE public.attendance TO academic_admin;


--
-- Name: TABLE classrooms; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.classrooms TO academic_admin;


--
-- Name: TABLE course_assignments; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.course_assignments TO academic_admin;


--
-- Name: TABLE course_schedule; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.course_schedule TO academic_admin;


--
-- Name: TABLE courses; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.courses TO academic_admin;


--
-- Name: TABLE departments; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.departments TO academic_admin;


--
-- Name: TABLE enrollments; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE public.enrollments TO student_user;
GRANT ALL ON TABLE public.enrollments TO academic_admin;


--
-- Name: TABLE event_participants; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.event_participants TO academic_admin;


--
-- Name: TABLE events; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.events TO academic_admin;


--
-- Name: TABLE faculties; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.faculties TO academic_admin;


--
-- Name: TABLE laboratories; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.laboratories TO academic_admin;


--
-- Name: TABLE laboratory_allocation; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.laboratory_allocation TO academic_admin;


--
-- Name: TABLE lecturers; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.lecturers TO academic_admin;


--
-- Name: TABLE persons; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.persons TO academic_admin;


--
-- Name: TABLE research_members; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.research_members TO academic_admin;


--
-- Name: TABLE research_participants; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.research_participants TO academic_admin;


--
-- Name: TABLE research_projects; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE public.research_projects TO lecturer_user;
GRANT ALL ON TABLE public.research_projects TO academic_admin;


--
-- Name: TABLE resource_allocation; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.resource_allocation TO academic_admin;


--
-- Name: TABLE resource_allocations; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.resource_allocations TO academic_admin;


--
-- Name: TABLE resources; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.resources TO academic_admin;


--
-- Name: TABLE schedules; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.schedules TO academic_admin;


--
-- Name: TABLE students; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE public.students TO student_user;
GRANT ALL ON TABLE public.students TO academic_admin;


--
-- Name: TABLE student_course_view; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.student_course_view TO academic_admin;


--
-- Name: TABLE supervision; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.supervision TO academic_admin;


--
-- PostgreSQL database dump complete
--

\unrestrict SxQlrd9PKjJ6xgWfoTjbKWDOdvHmRUOozgZVTFSH85fyBggubOMNsJiFEMjfew7

