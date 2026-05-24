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
-- Name: customer_store; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer_store (
    customer_id integer NOT NULL,
    store_id integer NOT NULL,
    joined_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.customer_store OWNER TO postgres;

--
-- Name: customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customers (
    id_cus integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    phone character varying(20),
    password character varying(255) NOT NULL,
    address character varying(255),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    is_active boolean DEFAULT true
);


ALTER TABLE public.customers OWNER TO postgres;

--
-- Name: customers_id_cus_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customers_id_cus_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.customers_id_cus_seq OWNER TO postgres;

--
-- Name: customers_id_cus_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customers_id_cus_seq OWNED BY public.customers.id_cus;


--
-- Name: customers id_cus; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers ALTER COLUMN id_cus SET DEFAULT nextval('public.customers_id_cus_seq'::regclass);


--
-- Data for Name: customer_store; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer_store (customer_id, store_id, joined_at) FROM stdin;
3	1	2026-01-05 08:21:25.110225
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers (id_cus, name, email, phone, password, address, created_at, is_active) FROM stdin;
3	Minh	11@gmail.com	1	1	1	2025-12-25 20:10:24.833172	t
\.


--
-- Name: customers_id_cus_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customers_id_cus_seq', 3, true);


--
-- Name: customer_store customer_store_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer_store
    ADD CONSTRAINT customer_store_pkey PRIMARY KEY (customer_id, store_id);


--
-- Name: customers customers_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_email_key UNIQUE (email);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (id_cus);


--
-- Name: customer_store customer_store_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer_store
    ADD CONSTRAINT customer_store_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id_cus) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

