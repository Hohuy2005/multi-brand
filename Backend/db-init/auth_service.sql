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

--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: super_admins; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.super_admins (
    "id_SuperAdmin" integer NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    role character varying(50) DEFAULT 'superadmin'::character varying NOT NULL,
    created_at timestamp without time zone DEFAULT now(),
    store_id integer,
    CONSTRAINT super_admins_role_check CHECK (((role)::text = ANY (ARRAY[('superadmin'::character varying)::text, ('admin'::character varying)::text])))
);


ALTER TABLE public.super_admins OWNER TO postgres;

--
-- Name: super_admins_id_SuperAdmin_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."super_admins_id_SuperAdmin_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public."super_admins_id_SuperAdmin_seq" OWNER TO postgres;

--
-- Name: super_admins_id_SuperAdmin_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."super_admins_id_SuperAdmin_seq" OWNED BY public.super_admins."id_SuperAdmin";


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    full_name character varying(100) NOT NULL,
    phone character varying(20),
    email character varying(150) NOT NULL,
    password_hash text NOT NULL,
    wallet_address character varying(100),
    is_verified boolean DEFAULT false,
    is_active boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: super_admins id_SuperAdmin; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.super_admins ALTER COLUMN "id_SuperAdmin" SET DEFAULT nextval('public."super_admins_id_SuperAdmin_seq"'::regclass);


--
-- Data for Name: super_admins; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.super_admins ("id_SuperAdmin", name, email, password, role, created_at, store_id) FROM stdin;
3	Nguyễn Văn A	nguyenvanA@gmail.com	$2b$10$9Ub/IfkvGu4Na5mczWkmreJMrSCZl8YM4xHp8ot.IFYy4/U6UlwUK	admin	2025-12-25 12:54:10.723443	1
4	Nguyễn Văn B	nguyenvanB@gmail.com	$2b$10$gXn5slSoYn4PTZXb1IetkO.xZsvFw5IEP3TQ9j8dGMG3u63WdyQE2	admin	2025-12-29 08:18:21.617917	2
5	Nguyễn Văn C	nguyenvanC@gmail.com	$2b$10$VgW02QaNKDqfr3KmJ1LMR.i7VwMOkvWP0.kVx1zf0qgTzmtpbw/Wa	admin	2025-12-29 08:19:31.77078	3
2	Hồ Huy	nguyenvanE@gmail.com	$2b$10$7JEODajTvjyt0DeKRTu5Re2vEWfaChh2a7Lwr4a4Uu/UUnj2kj87q	superadmin	2025-12-25 12:47:28.597417	\N
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, full_name, phone, email, password_hash, wallet_address, is_verified, is_active, created_at, updated_at) FROM stdin;
daadb5ce-7fa0-4b03-bd43-0d9418613171	jay	123	jay@gmail.com	$2b$10$giuMiluiBmiYI7.8iaMme.qwkh2goysIxxYHD5hXt1mucu7z.VWEK	\N	f	t	2026-02-06 17:38:03.085069	2026-02-06 17:38:03.085069
335106c7-9bb7-4d9d-b391-da2a047bc516	jay	123	azzurojay@gmail.com	$2b$10$Snw9Kf7rPYrzZuAFiXwQ.elQBUtaiQOUgxxHHW0kmC/iO0bbZ0h2q	\N	f	t	2026-02-21 18:54:37.705667	2026-02-21 18:54:37.705667
b08a6875-1cc5-4820-be90-97a311a42cb5	tuyen	123	doanthanhtuyen0330@gmail.com	$2b$10$enHvaNhroroS339.OAtEX.UShM663.6SI87IJLQYsy3HOfSLHV3hi	\N	f	t	2026-02-28 16:45:56.877881	2026-02-28 16:45:56.877881
4657e3e4-08db-4fc3-866c-99b2f9ac9381	huy	123	hohuy5439@gmail.com	$2b$10$6k6FEC38.OttF.K2YbsIFuozSLYBGyA8mTW5/QwCsA7Cy3ZFdfb/C	\N	f	t	2026-02-28 17:26:51.973502	2026-02-28 17:26:51.973502
\.


--
-- Name: super_admins_id_SuperAdmin_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."super_admins_id_SuperAdmin_seq"', 5, true);


--
-- Name: super_admins super_admins_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.super_admins
    ADD CONSTRAINT super_admins_email_key UNIQUE (email);


--
-- Name: super_admins super_admins_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.super_admins
    ADD CONSTRAINT super_admins_pkey PRIMARY KEY ("id_SuperAdmin");


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: idx_users_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_email ON public.users USING btree (email);


--
-- PostgreSQL database dump complete
--

