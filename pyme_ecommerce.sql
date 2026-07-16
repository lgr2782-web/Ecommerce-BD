--
-- PostgreSQL database dump
--

-- Dumped from database version 17rc1
-- Dumped by pg_dump version 17rc1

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
-- Name: order_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.order_status AS ENUM (
    'Pendiente',
    'Pagado',
    'Despachado',
    'Cancelado'
);


ALTER TYPE public.order_status OWNER TO postgres;

--
-- Name: user_role; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.user_role AS ENUM (
    'Administrador',
    'Colaborador',
    'Cliente'
);


ALTER TYPE public.user_role OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    is_active boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_id_seq OWNER TO postgres;

--
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- Name: company_profile; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.company_profile (
    id integer NOT NULL,
    name character varying(150) NOT NULL,
    cedula_juridica character varying(20),
    email character varying(100),
    phone character varying(20),
    address text,
    currency character varying(5) DEFAULT 'CRC'::character varying,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.company_profile OWNER TO postgres;

--
-- Name: company_profile_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.company_profile_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.company_profile_id_seq OWNER TO postgres;

--
-- Name: company_profile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.company_profile_id_seq OWNED BY public.company_profile.id;


--
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    id integer NOT NULL,
    order_id integer,
    product_id integer,
    quantity integer NOT NULL,
    unit_price numeric(12,2) NOT NULL,
    discount numeric(12,2) DEFAULT 0.00,
    CONSTRAINT order_items_quantity_check CHECK ((quantity > 0))
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- Name: order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_items_id_seq OWNER TO postgres;

--
-- Name: order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_items_id_seq OWNED BY public.order_items.id;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    user_id integer,
    order_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    total_amount numeric(12,2) NOT NULL,
    status public.order_status DEFAULT 'Pendiente'::public.order_status,
    payment_gateway character varying(50),
    transaction_id character varying(100),
    invoice_prevision_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    payment_method character varying(50) DEFAULT 'SINPE'::character varying,
    transaction_reference character varying(100),
    payment_status character varying(50) DEFAULT 'Pendiente de Verificación'::character varying,
    total numeric(12,2) DEFAULT 0.00
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO postgres;

--
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    category_id integer,
    name character varying(150) NOT NULL,
    description text,
    sku character varying(50),
    cabys_code character varying(20),
    price numeric(12,2) NOT NULL,
    discount_price numeric(12,2) DEFAULT 0.00,
    stock integer DEFAULT 0 NOT NULL,
    is_published boolean DEFAULT false,
    image_url text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_check CHECK ((price >= (0)::numeric)),
    CONSTRAINT products_stock_check CHECK ((stock >= 0))
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    password_hash character varying(255) NOT NULL,
    role public.user_role DEFAULT 'Cliente'::public.user_role NOT NULL,
    is_active boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- Name: company_profile id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.company_profile ALTER COLUMN id SET DEFAULT nextval('public.company_profile_id_seq'::regclass);


--
-- Name: order_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items ALTER COLUMN id SET DEFAULT nextval('public.order_items_id_seq'::regclass);


--
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (id, name, description, is_active, created_at) FROM stdin;
2	Alimentos y Bebidas	Productos alimenticios locales, café artesanal y delicias de Costa Rica.	t	2026-07-14 13:48:44.60458
3	Textiles y Ropa	Prendas de vestir hechas por diseñadores y artesanos locales.	t	2026-07-14 13:48:44.60458
1	Tecnología	Dispositivos electrónicos, accesorios de computación y gadgets.	t	2026-07-14 13:48:44.60458
\.


--
-- Data for Name: company_profile; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.company_profile (id, name, cedula_juridica, email, phone, address, currency, updated_at) FROM stdin;
1	Mercadito Pyme S.A.	3-101-789456	soporte@mercaditopyme.cr	+506 2200-1122	Avenida Segunda, de la Catedral Metropolitana 150m Oeste, San José, Costa Rica	CRC	2026-07-14 13:48:44.60458
\.


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (id, order_id, product_id, quantity, unit_price, discount) FROM stdin;
1	1	1	2	29900.00	0.00
2	5	7	1	9900.00	0.00
3	6	4	1	5500.00	0.00
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (id, user_id, order_date, total_amount, status, payment_gateway, transaction_id, invoice_prevision_id, created_at, payment_method, transaction_reference, payment_status, total) FROM stdin;
1	4	2026-07-14 14:19:11.825994	59800.00	Pagado	PayPal	TX-918150	\N	2026-07-14 14:19:11.825994	SINPE	\N	Pendiente de Verificación	0.00
5	4	2026-07-14 16:35:04.97079	9900.00	Pendiente	SINPE Movil	2026071115283009965320070	\N	2026-07-14 16:35:04.97079	SINPE	\N	Pendiente de Verificación	0.00
6	4	2026-07-14 16:40:42.949199	5500.00	Pendiente	SINPE Movil	2026071115283009965	\N	2026-07-14 16:40:42.949199	SINPE	\N	Pendiente de Verificación	0.00
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, category_id, name, description, sku, cabys_code, price, discount_price, stock, is_published, image_url, created_at, updated_at) FROM stdin;
2	1	Mouse Ergonómico Recargable	Mouse óptico vertical para evitar el dolor de muñeca durante largas jornadas.	TEC-MOU-002	1234500000200	18500.00	0.00	25	t	https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=500&q=80	2026-07-14 13:48:44.60458	2026-07-14 13:48:44.60458
3	1	Cargador Portátil Powerbank 20k	Batería externa de carga rápida, perfecta para viajes al Volcán Poás o Manuel Antonio.	TEC-POW-003	1234500000300	22000.00	18000.00	8	t	https://images.unsplash.com/photo-1609592424083-d9d300eb0624?w=500&q=80	2026-07-14 13:48:44.60458	2026-07-14 13:48:44.60458
5	2	Miel de Abeja Organica (1 Litro)	Miel silvestre pura de la Península de Nicoya, sin aditivos ni preservantes.	ALI-MIE-002	5432100000200	8500.00	7500.00	30	t	https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=500&q=80	2026-07-14 13:48:44.60458	2026-07-14 13:48:44.60458
6	2	Salsa Picante de Chile Habanero	Salsa artesanal ultra picante elaborada en Cartago con chiles seleccionados.	ALI-PIC-003	5432100000300	3200.00	0.00	40	t	https://images.unsplash.com/photo-1595908129746-57ca1a63dd4d?w=500&q=80	2026-07-14 13:48:44.60458	2026-07-14 13:48:44.60458
8	3	Camiseta Algodón Orgánico Oso Perezoso	Camiseta fresca con diseño exclusivo de oso perezoso, ideal para climas cálidos.	TEX-CAM-002	9876500000200	15000.00	0.00	12	t	https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=500&q=80	2026-07-14 13:48:44.60458	2026-07-14 13:48:44.60458
1	1	Audífonos Inalámbricos Bluetooth	Audífonos con cancelación de ruido activa, ideales para teletrabajo en el GAM.	TEC-AUD-001	1234500000100	35000.00	29900.00	13	t	https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500&q=80	2026-07-14 13:48:44.60458	2026-07-14 13:48:44.60458
7	3	Gorra Costa Rica Pura Vida	Gorra ajustable bordada con el icónico lema nacional, excelente protección solar.	TEX-GOR-001	9876500000100	12000.00	9900.00	19	t	https://images.unsplash.com/photo-1588850561407-ed78c282e89b?w=500&q=80	2026-07-14 13:48:44.60458	2026-07-14 13:48:44.60458
4	2	Café de Altura Tarrazú (500g)	Café 100% Arábica de especialidad, tueste medio directo de las montañas de Tarrazú.	ALI-CAF-001	5432100000100	5500.00	0.00	49	t	https://images.unsplash.com/photo-1447933601403-0c6688de566e?w=500&q=80	2026-07-14 13:48:44.60458	2026-07-14 13:48:44.60458
9	3	pantalones	pantalones	011	1111111111111111	10000.00	0.00	1000	t	\N	2026-07-15 11:06:36.785868	2026-07-15 11:06:36.785868
10	2	aaaa	aaaa	010101	11111111222	10000.00	0.00	1000	t	\N	2026-07-15 11:44:05.102903	2026-07-15 11:44:05.102903
11	2	eee	22222	222	222222222222222	2222.00	0.00	222	t	\N	2026-07-15 11:59:24.157058	2026-07-15 11:59:24.157058
12	1	aaaaa	22222	2222	222222222	2222.00	0.00	222	t	\N	2026-07-15 12:03:49.725691	2026-07-15 12:03:49.725691
14	1	prueba	zzzzzz	852369	00000000002	1000.00	0.00	100	t	http://localhost:5000/uploads/1784138897951-735076643.png	2026-07-15 12:08:18.039463	2026-07-15 12:08:18.039463
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, password_hash, role, is_active, created_at, updated_at) FROM stdin;
2	Andrés Colaborador	andres@pyme.cr	$2b$10$A98wEep3XN6Yx2/vA0Hreup6fH1qYV/H4/uS3h0W8fKqQ9m19gWKi	Colaborador	t	2026-07-14 13:48:44.60458	2026-07-14 13:48:44.60458
3	Administrador Pyme	admin@pyme.cr	$2b$10$ljuOF2w9i9OfuQHqjw84suGIVdBcr3t/dhvAhzUNRmGzUngSjJZBq	Administrador	t	2026-07-14 14:09:24.460906	2026-07-14 14:09:24.460906
4	Leroy Gomez Romero	lgr2782@gmail.com	$2b$10$vDF.z6eOdooFpm7M2gpWherjrDCMi0BqdXhFYG4/B1578uD/WOxNS	Cliente	t	2026-07-14 14:19:03.478686	2026-07-14 14:19:03.478686
\.


--
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 3, true);


--
-- Name: company_profile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.company_profile_id_seq', 1, false);


--
-- Name: order_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_items_id_seq', 3, true);


--
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_id_seq', 6, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 14, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 4, true);


--
-- Name: categories categories_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_name_key UNIQUE (name);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: company_profile company_profile_cedula_juridica_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.company_profile
    ADD CONSTRAINT company_profile_cedula_juridica_key UNIQUE (cedula_juridica);


--
-- Name: company_profile company_profile_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.company_profile
    ADD CONSTRAINT company_profile_pkey PRIMARY KEY (id);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: products products_sku_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_sku_key UNIQUE (sku);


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
-- Name: idx_products_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_products_category ON public.products USING btree (category_id);


--
-- Name: idx_products_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_products_name ON public.products USING btree (name);


--
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: order_items order_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id);


--
-- Name: orders orders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: products products_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

