--
-- PostgreSQL database dump
--

-- Dumped from database version 15.4 (Debian 15.4-2.pgdg120+1)
-- Dumped by pg_dump version 15.4 (Debian 15.4-2.pgdg120+1)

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: store_owners; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store_owners (
    id_own integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    phone character varying(20),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    is_active boolean DEFAULT true
);


ALTER TABLE public.store_owners OWNER TO postgres;

--
-- Name: store_owners_id_own_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.store_owners_id_own_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.store_owners_id_own_seq OWNER TO postgres;

--
-- Name: store_owners_id_own_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.store_owners_id_own_seq OWNED BY public.store_owners.id_own;


--
-- Name: store_owners id_own; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_owners ALTER COLUMN id_own SET DEFAULT nextval('public.store_owners_id_own_seq'::regclass);


--
-- Data for Name: store_owners; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.store_owners (id_own, name, email, phone, created_at, is_active) FROM stdin;
2	Nguyễn Văn A	nguyenvanA@gmail.com	0901234567	2025-12-25 12:54:10.627682	t
42	jay	azzurojay@gmail.com	123	2026-02-28 06:36:32.356943	t
43	tuyen	doanthanhtuyen0330@gmail.com	123	2026-02-28 16:46:35.27876	t
44	huy	hohuy5439@gmail.com	123	2026-02-28 17:27:33.555479	t
\.


--
-- Name: store_owners_id_own_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.store_owners_id_own_seq', 44, true);


--
-- Name: store_owners store_owners_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_owners
    ADD CONSTRAINT store_owners_email_key UNIQUE (email);


--
-- Name: store_owners store_owners_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_owners
    ADD CONSTRAINT store_owners_pkey PRIMARY KEY (id_own);


--
-- PostgreSQL database dump complete
--

