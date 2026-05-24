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
-- Name: package_features; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.package_features (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    package_id uuid,
    feature_text text NOT NULL
);


ALTER TABLE public.package_features OWNER TO postgres;

--
-- Name: packages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.packages (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name character varying(50) NOT NULL,
    price integer DEFAULT 0,
    price_text character varying(100),
    description text,
    is_highlight boolean DEFAULT false,
    is_active boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.packages OWNER TO postgres;

--
-- Name: user_packages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_packages (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    package_id uuid,
    status character varying(20) DEFAULT 'active'::character varying,
    start_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    end_date timestamp without time zone,
    contract_id uuid,
    payment_id uuid,
    blockchain_tx character varying(255),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.user_packages OWNER TO postgres;

--
-- Data for Name: package_features; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.package_features (id, package_id, feature_text) FROM stdin;
cd104d9c-8960-459f-a98e-9790e8067b40	547652f1-662c-49a5-90be-ca07d2effb3a	Tạo hợp đồng cơ bản
4e20b68e-0981-4fe5-9bc6-30a35e892dd4	547652f1-662c-49a5-90be-ca07d2effb3a	Ký điện tử
76ce286a-89f9-4539-bb6e-6e9ac53e7be1	547652f1-662c-49a5-90be-ca07d2effb3a	Lưu trữ hợp đồng
43b3946c-6287-4f98-8017-6c57cb37f610	bdfb010e-5917-46f5-8843-a07ce3c18b6f	Không giới hạn hợp đồng
81aaa402-a3c5-45e9-9e13-cbada7d76441	bdfb010e-5917-46f5-8843-a07ce3c18b6f	Ký hợp đồng blockchain
32715b69-eb3f-4a4a-ac14-d0789429d4b4	bdfb010e-5917-46f5-8843-a07ce3c18b6f	Xác thực người ký
29e565bc-a641-4a76-9a6b-249190fb8fee	bdfb010e-5917-46f5-8843-a07ce3c18b6f	Hỗ trợ email
\.


--
-- Data for Name: packages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.packages (id, name, price, price_text, description, is_highlight, is_active, created_at, updated_at) FROM stdin;
547652f1-662c-49a5-90be-ca07d2effb3a	Basic	0	Miễn phí	Dành cho cá nhân trải nghiệm hệ thống	f	t	2026-02-07 14:32:20.146246	2026-02-07 14:32:20.146246
bdfb010e-5917-46f5-8843-a07ce3c18b6f	Pro	199000	199.000đ / tháng	Dành cho startup & freelancer	t	t	2026-02-07 14:32:20.146246	2026-02-07 14:32:20.146246
7053c963-35d8-466c-851f-aebd740ab1c8	Enterprise	\N	Liên hệ	Dành cho doanh nghiệp lớn	f	t	2026-02-07 14:32:20.146246	2026-02-07 14:32:20.146246
\.


--
-- Data for Name: user_packages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_packages (id, user_id, package_id, status, start_date, end_date, contract_id, payment_id, blockchain_tx, created_at) FROM stdin;
9432b8fa-1910-4061-aba1-926c905fe354	335106c7-9bb7-4d9d-b391-da2a047bc516	bdfb010e-5917-46f5-8843-a07ce3c18b6f	pending	2026-02-28 06:36:32.857174	\N	028943b2-2c9f-46f2-9f37-8345b53e518d	\N	0x3db8068f64d935a66abcf9459a1527f021a725988810d2366392fb03da820acf	2026-02-28 06:36:32.857174
a4ebbad0-0e26-40ae-866c-267fddc437e9	b08a6875-1cc5-4820-be90-97a311a42cb5	bdfb010e-5917-46f5-8843-a07ce3c18b6f	pending	2026-02-28 16:46:36.005806	\N	7426a1b4-068f-4e81-8b2b-611d5c7053d3	\N	0x05d090e23a7141afb0ee93636a540eabf438a007c228cbb636b468d49d114061	2026-02-28 16:46:36.005806
e367e5fe-c370-45e9-86eb-13f9d8e2b903	4657e3e4-08db-4fc3-866c-99b2f9ac9381	bdfb010e-5917-46f5-8843-a07ce3c18b6f	pending	2026-02-28 17:27:34.044747	\N	cb3cc8c1-5a94-4022-9618-318e0b93de4d	\N	0x3d1a179c81826dfcc818f61f9a1adb7c66420e79cd63d05ae6862c28b9fe8d7c	2026-02-28 17:27:34.044747
\.


--
-- Name: package_features package_features_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.package_features
    ADD CONSTRAINT package_features_pkey PRIMARY KEY (id);


--
-- Name: packages packages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.packages
    ADD CONSTRAINT packages_pkey PRIMARY KEY (id);


--
-- Name: user_packages user_packages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_packages
    ADD CONSTRAINT user_packages_pkey PRIMARY KEY (id);


--
-- Name: package_features package_features_package_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.package_features
    ADD CONSTRAINT package_features_package_id_fkey FOREIGN KEY (package_id) REFERENCES public.packages(id) ON DELETE CASCADE;


--
-- Name: user_packages user_packages_package_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_packages
    ADD CONSTRAINT user_packages_package_id_fkey FOREIGN KEY (package_id) REFERENCES public.packages(id);


--
-- PostgreSQL database dump complete
--

