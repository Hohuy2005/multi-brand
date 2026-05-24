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
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id_cat integer NOT NULL,
    name character varying(100) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    store_id integer NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- Name: categories_id_cat_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_id_cat_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.categories_id_cat_seq OWNER TO postgres;

--
-- Name: categories_id_cat_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_cat_seq OWNED BY public.categories.id_cat;


--
-- Name: inventory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory (
    id_inv integer NOT NULL,
    product_id integer NOT NULL,
    store_id integer NOT NULL,
    stock integer DEFAULT 0 NOT NULL,
    reserved integer DEFAULT 0 NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.inventory OWNER TO postgres;

--
-- Name: inventory_id_inv_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inventory_id_inv_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.inventory_id_inv_seq OWNER TO postgres;

--
-- Name: inventory_id_inv_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inventory_id_inv_seq OWNED BY public.inventory.id_inv;


--
-- Name: inventory_import_summary; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory_import_summary (
    product_id integer NOT NULL,
    store_id integer NOT NULL,
    total_import_quantity integer DEFAULT 0,
    total_import_value numeric(18,2) DEFAULT 0
);


ALTER TABLE public.inventory_import_summary OWNER TO postgres;

--
-- Name: inventory_transactions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory_transactions (
    id_tx integer NOT NULL,
    product_id integer NOT NULL,
    store_id integer NOT NULL,
    quantity integer NOT NULL,
    purchase_price numeric(12,2) NOT NULL,
    type character varying(20) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.inventory_transactions OWNER TO postgres;

--
-- Name: inventory_transactions_id_tx_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.inventory_transactions_id_tx_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.inventory_transactions_id_tx_seq OWNER TO postgres;

--
-- Name: inventory_transactions_id_tx_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.inventory_transactions_id_tx_seq OWNED BY public.inventory_transactions.id_tx;


--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id_prod integer NOT NULL,
    store_id integer NOT NULL,
    id_cat integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    price numeric(12,2) NOT NULL,
    image text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: products_id_prod_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_prod_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.products_id_prod_seq OWNER TO postgres;

--
-- Name: products_id_prod_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_prod_seq OWNED BY public.products.id_prod;


--
-- Name: categories id_cat; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id_cat SET DEFAULT nextval('public.categories_id_cat_seq'::regclass);


--
-- Name: inventory id_inv; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory ALTER COLUMN id_inv SET DEFAULT nextval('public.inventory_id_inv_seq'::regclass);


--
-- Name: inventory_transactions id_tx; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory_transactions ALTER COLUMN id_tx SET DEFAULT nextval('public.inventory_transactions_id_tx_seq'::regclass);


--
-- Name: products id_prod; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id_prod SET DEFAULT nextval('public.products_id_prod_seq'::regclass);


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (id_cat, name, created_at, store_id, updated_at) FROM stdin;
2	Giày	2025-12-25 13:03:49.946388	1	2025-12-25 13:03:49.946388
3	Áo	2025-12-27 08:45:23.259283	1	2025-12-27 08:45:23.259283
\.


--
-- Data for Name: inventory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory (id_inv, product_id, store_id, stock, reserved, updated_at) FROM stdin;
2	3	1	1604	0	2025-12-28 18:16:53.107879
3	4	1	76	0	2025-12-28 18:16:53.126709
4	5	1	0	0	2025-12-29 05:42:26.785215
\.


--
-- Data for Name: inventory_import_summary; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory_import_summary (product_id, store_id, total_import_quantity, total_import_value) FROM stdin;
4	1	50	13400000.00
3	1	120	25000000.00
\.


--
-- Data for Name: inventory_transactions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory_transactions (id_tx, product_id, store_id, quantity, purchase_price, type, created_at) FROM stdin;
10	4	1	20	120000.00	import	2025-12-27 13:43:55.625596
11	3	1	50	120000.00	import	2025-12-27 14:31:20.161846
12	3	1	20	0.00	import	2025-12-27 14:31:31.871603
13	3	1	20	300000.00	import	2025-12-27 14:51:55.341005
14	3	1	10	300000.00	import	2025-12-27 14:52:07.169269
15	3	1	0	0.00	export	2025-12-27 15:02:23.931695
16	3	1	0	0.00	import	2025-12-27 15:17:01.461355
17	3	1	50	150000.00	import	2025-12-27 15:19:57.411769
18	3	1	1212	122.00	import	2025-12-27 15:22:07.615769
19	3	1	50	100000.00	import	2025-12-27 15:27:19.103256
20	3	1	0	0.00	import	2025-12-27 19:23:35.49151
21	3	1	0	0.00	import	2025-12-27 19:23:44.575849
22	3	1	0	0.00	export	2025-12-27 19:23:49.527092
23	3	1	0	50000.00	import	2025-12-27 19:24:02.912335
24	3	1	2	100000.00	export	2025-12-28 16:35:13.72029
25	4	1	1	500000.00	export	2025-12-28 16:35:13.751522
26	3	1	2	100000.00	export	2025-12-28 16:42:17.102479
27	4	1	1	500000.00	export	2025-12-28 16:42:17.118715
28	3	1	2	100000.00	export	2025-12-28 16:42:19.754704
29	4	1	1	500000.00	export	2025-12-28 16:42:19.772017
30	3	1	2	100000.00	export	2025-12-28 16:42:40.204857
31	4	1	1	500000.00	export	2025-12-28 16:42:40.215862
32	3	1	2	50000.00	export	2025-12-28 17:15:23.750134
33	4	1	1	120000.00	export	2025-12-28 17:15:23.783212
34	3	1	2	50000.00	export	2025-12-28 17:15:34.933742
35	4	1	1	120000.00	export	2025-12-28 17:15:34.949396
36	3	1	2	50000.00	export	2025-12-28 17:16:59.216905
37	4	1	1	120000.00	export	2025-12-28 17:16:59.232086
38	3	1	50	500000.00	import	2025-12-28 17:40:28.299686
39	3	1	50	500000.00	import	2025-12-28 17:40:33.866009
40	4	1	20	120000.00	import	2025-12-28 17:42:05.376785
41	4	1	20	120000.00	import	2025-12-28 17:46:05.707283
42	3	1	50	500000.00	import	2025-12-28 17:46:33.720679
43	4	1	10	500000.00	import	2025-12-28 17:47:13.520981
44	4	1	20	300000.00	import	2025-12-28 17:47:38.368681
45	3	1	2	500000.00	export	2025-12-28 17:53:18.331864
46	4	1	1	300000.00	export	2025-12-28 17:53:18.359678
47	3	1	2	500000.00	export	2025-12-28 17:53:19.873374
48	4	1	1	300000.00	export	2025-12-28 17:53:19.892132
49	3	1	2	500000.00	export	2025-12-28 17:53:20.902974
50	4	1	1	300000.00	export	2025-12-28 17:53:20.924082
51	3	1	2	500000.00	export	2025-12-28 17:53:21.704089
52	4	1	1	300000.00	export	2025-12-28 17:53:21.720147
53	3	1	50	0.00	import	2025-12-28 18:07:28.848846
54	3	1	20	0.00	import	2025-12-28 18:07:45.271879
55	3	1	2	0.00	export	2025-12-28 18:16:30.463353
56	4	1	1	300000.00	export	2025-12-28 18:16:30.487736
57	3	1	2	0.00	export	2025-12-28 18:16:44.127053
58	4	1	1	300000.00	export	2025-12-28 18:16:44.14549
59	3	1	2	0.00	export	2025-12-28 18:16:53.105083
60	4	1	1	300000.00	export	2025-12-28 18:16:53.12432
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id_prod, store_id, id_cat, name, description, price, image, created_at, updated_at) FROM stdin;
4	1	3	Áo Nike 2	Mặc thoáng mát	150000.00	1766826932126.png	2025-12-27 09:15:32.146381	2025-12-27 09:15:32.146381
5	1	2	hhh	aa	123.00	1766986946752.jpg	2025-12-29 05:42:26.776543	2025-12-29 05:42:26.776543
3	1	3	Áo Nike 1	Mặc êm mát dịu	200000.00	1767578082070.jpg	2025-12-27 09:14:46.831965	2025-12-27 09:14:46.831965
\.


--
-- Name: categories_id_cat_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_cat_seq', 3, true);


--
-- Name: inventory_id_inv_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inventory_id_inv_seq', 4, true);


--
-- Name: inventory_transactions_id_tx_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.inventory_transactions_id_tx_seq', 60, true);


--
-- Name: products_id_prod_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_prod_seq', 5, true);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id_cat);


--
-- Name: inventory_import_summary inventory_import_summary_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory_import_summary
    ADD CONSTRAINT inventory_import_summary_pkey PRIMARY KEY (product_id, store_id);


--
-- Name: inventory inventory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_pkey PRIMARY KEY (id_inv);


--
-- Name: inventory_transactions inventory_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory_transactions
    ADD CONSTRAINT inventory_transactions_pkey PRIMARY KEY (id_tx);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id_prod);


--
-- Name: inventory inventory_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id_prod) ON DELETE CASCADE;


--
-- Name: inventory_transactions inventory_transactions_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory_transactions
    ADD CONSTRAINT inventory_transactions_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id_prod) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

