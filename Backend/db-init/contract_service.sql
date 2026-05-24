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
-- Name: contract_signers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.contract_signers (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    contract_id uuid,
    user_id uuid,
    signed_at timestamp without time zone,
    status character varying(20) DEFAULT 'PENDING'::character varying
);


ALTER TABLE public.contract_signers OWNER TO postgres;

--
-- Name: contracts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.contracts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title text,
    content text,
    content_hash text,
    created_by uuid,
    status character varying(20) DEFAULT 'PENDING'::character varying,
    tx_hash text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    blockchain_id integer
);


ALTER TABLE public.contracts OWNER TO postgres;

--
-- Name: payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payments (
    id integer NOT NULL,
    order_id character varying(100) NOT NULL,
    contract_id uuid NOT NULL,
    amount numeric(12,2) NOT NULL,
    status character varying(20) DEFAULT 'PENDING'::character varying,
    method character varying(20) DEFAULT 'MOMO'::character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.payments OWNER TO postgres;

--
-- Name: payments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.payments_id_seq OWNER TO postgres;

--
-- Name: payments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payments_id_seq OWNED BY public.payments.id;


--
-- Name: payments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments ALTER COLUMN id SET DEFAULT nextval('public.payments_id_seq'::regclass);


--
-- Data for Name: contract_signers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.contract_signers (id, contract_id, user_id, signed_at, status) FROM stdin;
\.


--
-- Data for Name: contracts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.contracts (id, title, content, content_hash, created_by, status, tx_hash, created_at, blockchain_id) FROM stdin;
cb3cc8c1-5a94-4022-9618-318e0b93de4d	Service Contract	\nHỢP ĐỒNG SỬ DỤNG DỊCH VỤ\n\nGói: Pro\nGiá: 199.000đ / tháng\n\nBên A: Blockchain Contract System\nBên B: Người dùng hệ thống\nNgày ký: 2026-02-28\n	be6b36e08a22dc9bee40c5cd2d582baf693b67c37db1f2cbce13ef900046eff6	4657e3e4-08db-4fc3-866c-99b2f9ac9381	ACTIVE	0x3d1a179c81826dfcc818f61f9a1adb7c66420e79cd63d05ae6862c28b9fe8d7c	2026-02-28 17:28:04.664474	37
028943b2-2c9f-46f2-9f37-8345b53e518d	Service Contract	\nHỢP ĐỒNG SỬ DỤNG DỊCH VỤ\n\nGói: Pro\nGiá: 199.000đ / tháng\n\nBên A: Blockchain Contract System\nBên B: Người dùng hệ thống\nNgày ký: 2026-02-28\n	be6b36e08a22dc9bee40c5cd2d582baf693b67c37db1f2cbce13ef900046eff6	335106c7-9bb7-4d9d-b391-da2a047bc516	ACTIVE	0x3db8068f64d935a66abcf9459a1527f021a725988810d2366392fb03da820acf	2026-02-28 06:36:56.242603	35
7426a1b4-068f-4e81-8b2b-611d5c7053d3	Service Contract	\nHỢP ĐỒNG SỬ DỤNG DỊCH VỤ\n\nGói: Pro\nGiá: 199.000đ / tháng\n\nBên A: Blockchain Contract System\nBên B: Người dùng hệ thống\nNgày ký: 2026-02-28\n	be6b36e08a22dc9bee40c5cd2d582baf693b67c37db1f2cbce13ef900046eff6	b08a6875-1cc5-4820-be90-97a311a42cb5	ACTIVE	0x05d090e23a7141afb0ee93636a540eabf438a007c228cbb636b468d49d114061	2026-02-28 16:46:48.416943	36
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payments (id, order_id, contract_id, amount, status, method, created_at) FROM stdin;
6	MOMO1772260596489	028943b2-2c9f-46f2-9f37-8345b53e518d	199000.00	SUCCESS	MOMO	2026-02-28 06:36:56.250187
7	MOMO1772297199062	7426a1b4-068f-4e81-8b2b-611d5c7053d3	199000.00	SUCCESS	MOMO	2026-02-28 16:46:48.425146
8	MOMO1772299663625	cb3cc8c1-5a94-4022-9618-318e0b93de4d	199000.00	SUCCESS	MOMO	2026-02-28 17:28:04.668633
\.


--
-- Name: payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payments_id_seq', 8, true);


--
-- Name: contract_signers contract_signers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contract_signers
    ADD CONSTRAINT contract_signers_pkey PRIMARY KEY (id);


--
-- Name: contracts contracts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contracts
    ADD CONSTRAINT contracts_pkey PRIMARY KEY (id);


--
-- Name: payments payments_order_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_order_id_key UNIQUE (order_id);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- Name: contract_signers contract_signers_contract_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contract_signers
    ADD CONSTRAINT contract_signers_contract_id_fkey FOREIGN KEY (contract_id) REFERENCES public.contracts(id);


--
-- PostgreSQL database dump complete
--

