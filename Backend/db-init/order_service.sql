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
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    id_item integer NOT NULL,
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    quantity integer NOT NULL,
    sale_price numeric(12,2) NOT NULL
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- Name: order_items_id_item_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_items_id_item_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.order_items_id_item_seq OWNER TO postgres;

--
-- Name: order_items_id_item_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_items_id_item_seq OWNED BY public.order_items.id_item;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id_order integer NOT NULL,
    store_id integer NOT NULL,
    id_cus integer NOT NULL,
    total_amount numeric(12,2) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: orders_id_order_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_id_order_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.orders_id_order_seq OWNER TO postgres;

--
-- Name: orders_id_order_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_id_order_seq OWNED BY public.orders.id_order;


--
-- Name: order_items id_item; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items ALTER COLUMN id_item SET DEFAULT nextval('public.order_items_id_item_seq'::regclass);


--
-- Name: orders id_order; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN id_order SET DEFAULT nextval('public.orders_id_order_seq'::regclass);


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (id_item, order_id, product_id, quantity, sale_price) FROM stdin;
1	1	10	2	100000.00
2	2	3	2	100000.00
3	3	3	2	100000.00
4	4	3	2	100000.00
5	5	3	2	100000.00
6	5	4	1	500000.00
7	6	3	2	100000.00
8	6	4	1	500000.00
9	7	3	2	100000.00
10	7	4	1	500000.00
11	8	3	2	100000.00
12	8	4	1	500000.00
13	9	3	2	100000.00
14	9	4	1	500000.00
15	10	3	2	100000.00
16	10	4	1	500000.00
17	11	3	2	100000.00
18	11	4	1	500000.00
19	12	3	2	100000.00
20	12	4	1	500000.00
21	13	3	2	100000.00
22	13	4	1	500000.00
23	14	3	2	100000.00
24	14	4	1	500000.00
25	15	3	2	100000.00
26	15	4	1	500000.00
27	16	3	2	100000.00
28	16	4	1	500000.00
29	17	3	2	100000.00
30	17	4	1	500000.00
31	18	3	2	100000.00
32	18	4	1	500000.00
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (id_order, store_id, id_cus, total_amount, created_at) FROM stdin;
1	1	1	700000.00	2025-12-28 16:24:31.620767
2	1	1	700000.00	2025-12-28 16:24:58.382609
3	1	1	700000.00	2025-12-28 16:28:19.294558
4	1	1	700000.00	2025-12-28 16:32:28.475928
5	1	1	700000.00	2025-12-28 16:35:13.631433
6	1	1	700000.00	2025-12-28 16:42:17.087739
7	1	1	700000.00	2025-12-28 16:42:19.740665
8	1	1	700000.00	2025-12-28 16:42:40.182569
9	1	1	700000.00	2025-12-28 17:15:23.632687
10	1	1	700000.00	2025-12-28 17:15:34.918432
11	1	1	700000.00	2025-12-28 17:16:59.206205
12	1	1	700000.00	2025-12-28 17:53:18.271358
13	1	1	700000.00	2025-12-28 17:53:19.858751
14	1	1	700000.00	2025-12-28 17:53:20.886502
15	1	1	700000.00	2025-12-28 17:53:21.693049
16	1	1	700000.00	2025-12-28 18:16:30.424718
17	1	1	700000.00	2025-12-28 18:16:44.111995
18	1	1	700000.00	2025-12-28 18:16:53.09021
\.


--
-- Name: order_items_id_item_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_items_id_item_seq', 32, true);


--
-- Name: orders_id_order_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_id_order_seq', 18, true);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id_item);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id_order);


--
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id_order) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

