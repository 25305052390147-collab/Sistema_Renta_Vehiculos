--
-- PostgreSQL database dump
--

\restrict MnMMPeHdtMKQn2Xasx1cePGuJwH12tTakBPg3lfbrfUr5FXeD6yIae6BwfOEbQK

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-11-30 20:11:00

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 222 (class 1259 OID 32958)
-- Name: categorias; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categorias (
    id_categoria integer NOT NULL,
    nombre_categoria character varying(60),
    descripcion character varying(200)
);


ALTER TABLE public.categorias OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 32957)
-- Name: categorias_id_categoria_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.categorias ALTER COLUMN id_categoria ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.categorias_id_categoria_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 220 (class 1259 OID 32951)
-- Name: clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clientes (
    id_cliente integer NOT NULL,
    nombre character varying(100) NOT NULL,
    correo character varying(120) NOT NULL,
    telefono character varying(20)
);


ALTER TABLE public.clientes OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 32950)
-- Name: clientes_id_cliente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.clientes ALTER COLUMN id_cliente ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.clientes_id_cliente_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 228 (class 1259 OID 32989)
-- Name: detalle_reservacion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.detalle_reservacion (
    id_detalle integer NOT NULL,
    id_reservacion integer NOT NULL,
    id_vehiculo integer NOT NULL,
    precio_acordado numeric(10,2)
);


ALTER TABLE public.detalle_reservacion OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 32988)
-- Name: detalle_reservacion_id_detalle_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.detalle_reservacion ALTER COLUMN id_detalle ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.detalle_reservacion_id_detalle_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 230 (class 1259 OID 33006)
-- Name: pagos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pagos (
    id_pago integer NOT NULL,
    id_reservacion integer,
    fecha_pago date,
    importe numeric(10,2) NOT NULL,
    metodo_pago character varying(40) NOT NULL,
    CONSTRAINT chk_pagos_importe CHECK ((importe > (0)::numeric))
);


ALTER TABLE public.pagos OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 33005)
-- Name: pagos_id_pago_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.pagos ALTER COLUMN id_pago ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pagos_id_pago_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 226 (class 1259 OID 32977)
-- Name: reservaciones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reservaciones (
    id_reservacion integer NOT NULL,
    id_cliente integer NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_devolucion date NOT NULL,
    estado character varying(20) DEFAULT 'Pendiente'::character varying,
    fecha_registro date,
    CONSTRAINT chk_reservaciones_estado CHECK (((estado)::text = ANY ((ARRAY['Pendiente'::character varying, 'Confirmada'::character varying, 'En curso'::character varying, 'Finalizada'::character varying, 'Cancelada'::character varying])::text[]))),
    CONSTRAINT chk_reservaciones_fechas CHECK ((fecha_devolucion >= fecha_inicio))
);


ALTER TABLE public.reservaciones OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 32976)
-- Name: reservaciones_id_reservacion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.reservaciones ALTER COLUMN id_reservacion ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.reservaciones_id_reservacion_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 224 (class 1259 OID 32965)
-- Name: vehiculos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vehiculos (
    id_vehiculo integer NOT NULL,
    id_categoria integer,
    marca character varying(60),
    modelo character varying(60),
    anio integer,
    placas character varying(15) NOT NULL,
    precio_diario numeric(10,2) NOT NULL,
    disponibilidad character varying(30),
    CONSTRAINT chk_vehiculos_anio CHECK (((anio >= 1980) AND (anio <= 2030))),
    CONSTRAINT chk_vehiculos_precio CHECK ((precio_diario > (0)::numeric))
);


ALTER TABLE public.vehiculos OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 32964)
-- Name: vehiculos_id_vehiculo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.vehiculos ALTER COLUMN id_vehiculo ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.vehiculos_id_vehiculo_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 4957 (class 0 OID 32958)
-- Dependencies: 222
-- Data for Name: categorias; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categorias (id_categoria, nombre_categoria, descripcion) FROM stdin;
1	Economico	Vehiculos compactos para recorridos urbanos
2	Compacto	Vehiculos pequeños de bajo consumo
3	Sedan	Vehiculos de cuatro puertas para uso diario
4	SUV	Vehiculos utilitarios deportivos
5	Camioneta	Vehiculos para carga ligera y pasajeros
6	Lujo	Vehiculos de gama alta y equipamiento premium
7	Deportivo	Vehiculos con enfoque en rendimiento
8	Hibrido	Vehiculos que combinan motor electrico y gasolina
9	Electrico	Vehiculos impulsados por energia electrica
10	Minivan	Vehiculos amplios para familias o grupos
11	Pickup	Vehiculos con caja de carga
12	Convertible	Vehiculos con techo descapotable
13	Van	Vehiculos para transporte de pasajeros
14	Todoterreno	Vehiculos preparados para caminos dificiles
15	Familiar	Vehiculos espaciosos para viajes familiares
\.


--
-- TOC entry 4955 (class 0 OID 32951)
-- Dependencies: 220
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clientes (id_cliente, nombre, correo, telefono) FROM stdin;
1	Ana Lopez Garcia	ana.lopez@email.com	8671000001
2	Carlos Martinez Ruiz	carlos.martinez@email.com	8671000002
3	Sofia Hernandez Cruz	sofia.hernandez@email.com	8671000003
4	Diego Ramirez Torres	diego.ramirez@email.com	8671000004
5	Valeria Gonzalez Perez	valeria.gonzalez@email.com	8671000005
6	Jorge Sanchez Flores	jorge.sanchez@email.com	8671000006
7	Fernanda Diaz Morales	fernanda.diaz@email.com	8671000007
8	Miguel Torres Castillo	miguel.torres@email.com	8671000008
9	Daniela Flores Reyes	daniela.flores@email.com	8671000009
10	Ricardo Cruz Mendoza	ricardo.cruz@email.com	8671000010
11	Mariana Perez Silva	mariana.perez@email.com	8671000011
12	Alejandro Ruiz Navarro	alejandro.ruiz@email.com	8671000012
13	Paola Mendoza Rios	paola.mendoza@email.com	8671000013
14	Andres Castillo Vega	andres.castillo@email.com	8671000014
15	Lucia Reyes Ortiz	lucia.reyes@email.com	8671000015
\.


--
-- TOC entry 4963 (class 0 OID 32989)
-- Dependencies: 228
-- Data for Name: detalle_reservacion; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.detalle_reservacion (id_detalle, id_reservacion, id_vehiculo, precio_acordado) FROM stdin;
\.


--
-- TOC entry 4965 (class 0 OID 33006)
-- Dependencies: 230
-- Data for Name: pagos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pagos (id_pago, id_reservacion, fecha_pago, importe, metodo_pago) FROM stdin;
\.


--
-- TOC entry 4961 (class 0 OID 32977)
-- Dependencies: 226
-- Data for Name: reservaciones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reservaciones (id_reservacion, id_cliente, fecha_inicio, fecha_devolucion, estado, fecha_registro) FROM stdin;
\.


--
-- TOC entry 4959 (class 0 OID 32965)
-- Dependencies: 224
-- Data for Name: vehiculos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vehiculos (id_vehiculo, id_categoria, marca, modelo, anio, placas, precio_diario, disponibilidad) FROM stdin;
1	1	Nissan	March	2022	NLD-101-A	650.00	Disponible
2	2	Chevrolet	Aveo	2023	NLD-102-A	720.00	Disponible
3	3	Toyota	Corolla	2024	NLD-103-A	950.00	Disponible
4	4	Kia	Sportage	2023	NLD-104-A	1350.00	Disponible
5	5	Ford	Ranger	2022	NLD-105-A	1600.00	Disponible
6	6	BMW	Serie 3	2024	NLD-106-A	2800.00	Disponible
7	7	Ford	Mustang	2023	NLD-107-A	3200.00	Disponible
8	8	Toyota	Prius	2024	NLD-108-A	1450.00	Disponible
9	9	BYD	Dolphin	2024	NLD-109-A	1550.00	Disponible
10	10	Honda	Odyssey	2022	NLD-110-A	1900.00	Disponible
11	11	Toyota	Hilux	2023	NLD-111-A	1750.00	Disponible
12	12	Mazda	MX-5	2021	NLD-112-A	2300.00	Disponible
13	13	Mercedes-Benz	Sprinter	2022	NLD-113-A	2100.00	Disponible
14	14	Jeep	Wrangler	2023	NLD-114-A	2500.00	Disponible
15	15	Volkswagen	Tiguan	2024	NLD-115-A	1650.00	Disponible
\.


--
-- TOC entry 4971 (class 0 OID 0)
-- Dependencies: 221
-- Name: categorias_id_categoria_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categorias_id_categoria_seq', 15, true);


--
-- TOC entry 4972 (class 0 OID 0)
-- Dependencies: 219
-- Name: clientes_id_cliente_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clientes_id_cliente_seq', 15, true);


--
-- TOC entry 4973 (class 0 OID 0)
-- Dependencies: 227
-- Name: detalle_reservacion_id_detalle_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.detalle_reservacion_id_detalle_seq', 1, false);


--
-- TOC entry 4974 (class 0 OID 0)
-- Dependencies: 229
-- Name: pagos_id_pago_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pagos_id_pago_seq', 1, false);


--
-- TOC entry 4975 (class 0 OID 0)
-- Dependencies: 225
-- Name: reservaciones_id_reservacion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reservaciones_id_reservacion_seq', 1, false);


--
-- TOC entry 4976 (class 0 OID 0)
-- Dependencies: 223
-- Name: vehiculos_id_vehiculo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vehiculos_id_vehiculo_seq', 15, true);


--
-- TOC entry 4791 (class 2606 OID 32963)
-- Name: categorias pk_categorias; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categorias
    ADD CONSTRAINT pk_categorias PRIMARY KEY (id_categoria);


--
-- TOC entry 4787 (class 2606 OID 32956)
-- Name: clientes pk_clientes; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT pk_clientes PRIMARY KEY (id_cliente);


--
-- TOC entry 4799 (class 2606 OID 32994)
-- Name: detalle_reservacion pk_detalle_reservacion; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detalle_reservacion
    ADD CONSTRAINT pk_detalle_reservacion PRIMARY KEY (id_detalle);


--
-- TOC entry 4801 (class 2606 OID 33011)
-- Name: pagos pk_pagos; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT pk_pagos PRIMARY KEY (id_pago);


--
-- TOC entry 4797 (class 2606 OID 32982)
-- Name: reservaciones pk_reservaciones; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reservaciones
    ADD CONSTRAINT pk_reservaciones PRIMARY KEY (id_reservacion);


--
-- TOC entry 4793 (class 2606 OID 32970)
-- Name: vehiculos pk_vehiculos; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehiculos
    ADD CONSTRAINT pk_vehiculos PRIMARY KEY (id_vehiculo);


--
-- TOC entry 4789 (class 2606 OID 33020)
-- Name: clientes uq_clientes_correo; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT uq_clientes_correo UNIQUE (correo);


--
-- TOC entry 4795 (class 2606 OID 33023)
-- Name: vehiculos uq_vehiculos_placas; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehiculos
    ADD CONSTRAINT uq_vehiculos_placas UNIQUE (placas);


--
-- TOC entry 4804 (class 2606 OID 32995)
-- Name: detalle_reservacion fk_detalle_reservacion_reservaciones; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detalle_reservacion
    ADD CONSTRAINT fk_detalle_reservacion_reservaciones FOREIGN KEY (id_reservacion) REFERENCES public.reservaciones(id_reservacion);


--
-- TOC entry 4805 (class 2606 OID 33000)
-- Name: detalle_reservacion fk_detalle_reservacion_vehiculos; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.detalle_reservacion
    ADD CONSTRAINT fk_detalle_reservacion_vehiculos FOREIGN KEY (id_vehiculo) REFERENCES public.vehiculos(id_vehiculo);


--
-- TOC entry 4806 (class 2606 OID 33012)
-- Name: pagos fk_pagos_reservaciones; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagos
    ADD CONSTRAINT fk_pagos_reservaciones FOREIGN KEY (id_reservacion) REFERENCES public.reservaciones(id_reservacion);


--
-- TOC entry 4803 (class 2606 OID 32983)
-- Name: reservaciones fk_reservaciones_clientes; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reservaciones
    ADD CONSTRAINT fk_reservaciones_clientes FOREIGN KEY (id_cliente) REFERENCES public.clientes(id_cliente);


--
-- TOC entry 4802 (class 2606 OID 32971)
-- Name: vehiculos fk_vehiculos_categorias; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehiculos
    ADD CONSTRAINT fk_vehiculos_categorias FOREIGN KEY (id_categoria) REFERENCES public.categorias(id_categoria);


-- Completed on 2026-11-30 20:11:00

--
-- PostgreSQL database dump complete
--

\unrestrict MnMMPeHdtMKQn2Xasx1cePGuJwH12tTakBPg3lfbrfUr5FXeD6yIae6BwfOEbQK

