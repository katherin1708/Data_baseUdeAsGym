--
-- PostgreSQL database dump
--

\restrict 16LkX78bz7YfF4cPaWFEZex8L23i3PS3oE3erzX1MJObbRezfTpud5hKeKRyy0n

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-04-16 03:31:40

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
-- TOC entry 256 (class 1259 OID 17396)
-- Name: acceso; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.acceso (
    id_acceso integer NOT NULL,
    fcha_hra_salida timestamp without time zone,
    fcha_hra_entrada timestamp without time zone,
    doc_usuario character varying(10)
);


ALTER TABLE public.acceso OWNER TO postgres;

--
-- TOC entry 255 (class 1259 OID 17395)
-- Name: acceso_id_acceso_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.acceso_id_acceso_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.acceso_id_acceso_seq OWNER TO postgres;

--
-- TOC entry 5281 (class 0 OID 0)
-- Dependencies: 255
-- Name: acceso_id_acceso_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.acceso_id_acceso_seq OWNED BY public.acceso.id_acceso;


--
-- TOC entry 248 (class 1259 OID 17309)
-- Name: actividad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.actividad (
    id_actividad integer NOT NULL,
    nombre_actividad character varying(50),
    descripcion_act character varying(100),
    id_dia integer,
    hora_ini time without time zone,
    hora_fin time without time zone,
    doc_instructor character varying(10),
    id_espacio integer
);


ALTER TABLE public.actividad OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 17308)
-- Name: actividad_id_actividad_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.actividad_id_actividad_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.actividad_id_actividad_seq OWNER TO postgres;

--
-- TOC entry 5282 (class 0 OID 0)
-- Dependencies: 247
-- Name: actividad_id_actividad_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.actividad_id_actividad_seq OWNED BY public.actividad.id_actividad;


--
-- TOC entry 257 (class 1259 OID 17408)
-- Name: actividad_usa_implemento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.actividad_usa_implemento (
    id_actividad integer NOT NULL,
    id_implemento integer NOT NULL
);


ALTER TABLE public.actividad_usa_implemento OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 17191)
-- Name: categoria_implemento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categoria_implemento (
    id_cat_implemento integer NOT NULL,
    nombre_cat_implemto character varying(45),
    descrip_implemto character varying(100),
    cant_implemto_disp integer,
    cant_implementos_uso integer,
    cant_implemto_perdidos integer,
    cant_implemto_danados integer,
    cant_implemto_total integer
);


ALTER TABLE public.categoria_implemento OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 17190)
-- Name: categoria_implemento_id_cat_implemento_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categoria_implemento_id_cat_implemento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categoria_implemento_id_cat_implemento_seq OWNER TO postgres;

--
-- TOC entry 5283 (class 0 OID 0)
-- Dependencies: 235
-- Name: categoria_implemento_id_cat_implemento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categoria_implemento_id_cat_implemento_seq OWNED BY public.categoria_implemento.id_cat_implemento;


--
-- TOC entry 244 (class 1259 OID 17278)
-- Name: categoria_maquina; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categoria_maquina (
    id_categoria_maquina integer NOT NULL,
    nombre_categoria character varying(50),
    descrip_maquina character varying(200),
    cant_maq_activa integer,
    cant_maq_inactiva integer,
    cant_maq_mantenimto integer,
    cant_total_maq integer
);


ALTER TABLE public.categoria_maquina OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 17277)
-- Name: categoria_maquina_id_categoria_maquina_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categoria_maquina_id_categoria_maquina_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categoria_maquina_id_categoria_maquina_seq OWNER TO postgres;

--
-- TOC entry 5284 (class 0 OID 0)
-- Dependencies: 243
-- Name: categoria_maquina_id_categoria_maquina_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categoria_maquina_id_categoria_maquina_seq OWNED BY public.categoria_maquina.id_categoria_maquina;


--
-- TOC entry 221 (class 1259 OID 17106)
-- Name: dia_actividad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dia_actividad (
    id_dia integer NOT NULL,
    dia_semana character varying(10) NOT NULL
);


ALTER TABLE public.dia_actividad OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 17178)
-- Name: eps; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.eps (
    id_eps integer NOT NULL,
    nombre_eps character varying(30)
);


ALTER TABLE public.eps OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 17211)
-- Name: espacio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.espacio (
    id_espacio integer NOT NULL,
    nombre_esp character varying(45) NOT NULL,
    descripcion_esp character varying(100),
    id_estado_esp character(1) DEFAULT '2'::bpchar
);


ALTER TABLE public.espacio OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 17210)
-- Name: espacio_id_espacio_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.espacio_id_espacio_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.espacio_id_espacio_seq OWNER TO postgres;

--
-- TOC entry 5285 (class 0 OID 0)
-- Dependencies: 239
-- Name: espacio_id_espacio_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.espacio_id_espacio_seq OWNED BY public.espacio.id_espacio;


--
-- TOC entry 224 (class 1259 OID 17127)
-- Name: estado_espacio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado_espacio (
    id_estado_esp character(1) NOT NULL,
    estado_esp character varying(25) NOT NULL
);


ALTER TABLE public.estado_espacio OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 17113)
-- Name: estado_implemento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado_implemento (
    id_estado_implemento character(1) NOT NULL,
    estado_implemento character varying(25) NOT NULL
);


ALTER TABLE public.estado_implemento OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17120)
-- Name: estado_instructor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado_instructor (
    id_estado_instructor character(1) NOT NULL,
    estado_instructor character varying(50) NOT NULL
);


ALTER TABLE public.estado_instructor OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17134)
-- Name: estado_maquina; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado_maquina (
    id_estado_maquina character(1) NOT NULL,
    estado_maquina character varying(25) NOT NULL
);


ALTER TABLE public.estado_maquina OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 17098)
-- Name: estado_prestamo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado_prestamo (
    id_estado_prestamo integer NOT NULL,
    estado_prestamo character varying(20) NOT NULL
);


ALTER TABLE public.estado_prestamo OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17097)
-- Name: estado_prestamo_id_estado_prestamo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.estado_prestamo_id_estado_prestamo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estado_prestamo_id_estado_prestamo_seq OWNER TO postgres;

--
-- TOC entry 5286 (class 0 OID 0)
-- Dependencies: 219
-- Name: estado_prestamo_id_estado_prestamo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.estado_prestamo_id_estado_prestamo_seq OWNED BY public.estado_prestamo.id_estado_prestamo;


--
-- TOC entry 237 (class 1259 OID 17198)
-- Name: estado_reserva; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado_reserva (
    id_estado_reserva character(2) NOT NULL,
    estado_reserva character varying(10)
);


ALTER TABLE public.estado_reserva OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 17184)
-- Name: estado_usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado_usuario (
    id_estado_usu character(1) NOT NULL,
    estado_usu character varying(10)
);


ALTER TABLE public.estado_usuario OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17166)
-- Name: genero; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genero (
    id_genero character(1) NOT NULL,
    genero character varying(10),
    abrev_gen character(2)
);


ALTER TABLE public.genero OWNER TO postgres;

--
-- TOC entry 259 (class 1259 OID 17426)
-- Name: historial_actividades; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.historial_actividades (
    id_historial_act integer NOT NULL,
    doc_usuario character varying(10) NOT NULL,
    id_actividad integer NOT NULL,
    fcha_hra_asiste timestamp without time zone NOT NULL,
    CONSTRAINT check_fecha CHECK ((fcha_hra_asiste <= CURRENT_TIMESTAMP))
);


ALTER TABLE public.historial_actividades OWNER TO postgres;

--
-- TOC entry 258 (class 1259 OID 17425)
-- Name: historial_actividades_id_historial_act_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.historial_actividades_id_historial_act_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.historial_actividades_id_historial_act_seq OWNER TO postgres;

--
-- TOC entry 5287 (class 0 OID 0)
-- Dependencies: 258
-- Name: historial_actividades_id_historial_act_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.historial_actividades_id_historial_act_seq OWNED BY public.historial_actividades.id_historial_act;


--
-- TOC entry 250 (class 1259 OID 17332)
-- Name: implemento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.implemento (
    id_implemento integer NOT NULL,
    id_cat_implemto integer,
    nombre_implemto character varying(50),
    id_estado_implemto character(1)
);


ALTER TABLE public.implemento OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 17331)
-- Name: implemento_id_implemento_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.implemento_id_implemento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.implemento_id_implemento_seq OWNER TO postgres;

--
-- TOC entry 5288 (class 0 OID 0)
-- Dependencies: 249
-- Name: implemento_id_implemento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.implemento_id_implemento_seq OWNED BY public.implemento.id_implemento;


--
-- TOC entry 241 (class 1259 OID 17225)
-- Name: instructor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instructor (
    doc_instructor character varying(10) NOT NULL,
    nombre_apellidos character varying(100),
    fcha_inicio date,
    telefono_instructor character varying(15),
    correo_inst_instruc character varying(45),
    id_estado_instructor character(1)
);


ALTER TABLE public.instructor OWNER TO postgres;

--
-- TOC entry 246 (class 1259 OID 17286)
-- Name: maquina; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maquina (
    id_maquina integer NOT NULL,
    nombre_maquina character varying(50),
    cant_maq integer,
    id_espacio integer,
    id_categoria_maquina integer,
    id_estado_maquina character(1)
);


ALTER TABLE public.maquina OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 17285)
-- Name: maquina_id_maquina_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.maquina_id_maquina_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.maquina_id_maquina_seq OWNER TO postgres;

--
-- TOC entry 5289 (class 0 OID 0)
-- Dependencies: 245
-- Name: maquina_id_maquina_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.maquina_id_maquina_seq OWNED BY public.maquina.id_maquina;


--
-- TOC entry 252 (class 1259 OID 17350)
-- Name: prestamo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.prestamo (
    id_prestamo integer NOT NULL,
    doc_usuario character varying(10),
    id_implemento integer,
    fcha_hra_prestado timestamp without time zone,
    fcha_hra_devuelto timestamp without time zone,
    id_estado_prestamo integer
);


ALTER TABLE public.prestamo OWNER TO postgres;

--
-- TOC entry 251 (class 1259 OID 17349)
-- Name: prestamo_id_prestamo_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.prestamo_id_prestamo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.prestamo_id_prestamo_seq OWNER TO postgres;

--
-- TOC entry 5290 (class 0 OID 0)
-- Dependencies: 251
-- Name: prestamo_id_prestamo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.prestamo_id_prestamo_seq OWNED BY public.prestamo.id_prestamo;


--
-- TOC entry 229 (class 1259 OID 17151)
-- Name: programa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.programa (
    id_programa integer NOT NULL,
    nombre_programa character varying(50) NOT NULL
);


ALTER TABLE public.programa OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 17150)
-- Name: programa_id_programa_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.programa_id_programa_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.programa_id_programa_seq OWNER TO postgres;

--
-- TOC entry 5291 (class 0 OID 0)
-- Dependencies: 228
-- Name: programa_id_programa_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.programa_id_programa_seq OWNED BY public.programa.id_programa;


--
-- TOC entry 254 (class 1259 OID 17373)
-- Name: reserva; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reserva (
    id_reserva integer NOT NULL,
    fech_creacion date,
    fcha_inicio_res timestamp without time zone,
    fcha_fin_res timestamp without time zone,
    id_estado_reserva character(2) DEFAULT 'A'::bpchar,
    doc_usuario character varying(10),
    id_espacio integer
);


ALTER TABLE public.reserva OWNER TO postgres;

--
-- TOC entry 253 (class 1259 OID 17372)
-- Name: reserva_id_reserva_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reserva_id_reserva_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reserva_id_reserva_seq OWNER TO postgres;

--
-- TOC entry 5292 (class 0 OID 0)
-- Dependencies: 253
-- Name: reserva_id_reserva_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reserva_id_reserva_seq OWNED BY public.reserva.id_reserva;


--
-- TOC entry 232 (class 1259 OID 17172)
-- Name: tipo_documento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipo_documento (
    id_tp_doc character(1) NOT NULL,
    tp_doc character varying(30),
    abreviatura_tp_doc character(4)
);


ALTER TABLE public.tipo_documento OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 17159)
-- Name: tp_usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tp_usuario (
    id_tp_usu character(1) NOT NULL,
    tp_usuario character varying(10) NOT NULL
);


ALTER TABLE public.tp_usuario OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 17204)
-- Name: turno; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.turno (
    id_turno character(1) NOT NULL,
    hra_inicio time without time zone,
    hra_fin time without time zone,
    tp_jornada character varying(10)
);


ALTER TABLE public.turno OWNER TO postgres;

--
-- TOC entry 261 (class 1259 OID 17448)
-- Name: turno_instructor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.turno_instructor (
    id_turno_instructor integer NOT NULL,
    doc_instructor character varying(10),
    id_turno character(1),
    fech_turno date
);


ALTER TABLE public.turno_instructor OWNER TO postgres;

--
-- TOC entry 260 (class 1259 OID 17447)
-- Name: turno_instructor_id_turno_instructor_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.turno_instructor_id_turno_instructor_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.turno_instructor_id_turno_instructor_seq OWNER TO postgres;

--
-- TOC entry 5293 (class 0 OID 0)
-- Dependencies: 260
-- Name: turno_instructor_id_turno_instructor_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.turno_instructor_id_turno_instructor_seq OWNED BY public.turno_instructor.id_turno_instructor;


--
-- TOC entry 227 (class 1259 OID 17142)
-- Name: universidad; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.universidad (
    id_universidad integer NOT NULL,
    nombre_universidad character varying(50) NOT NULL
);


ALTER TABLE public.universidad OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 17141)
-- Name: universidad_id_universidad_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.universidad_id_universidad_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.universidad_id_universidad_seq OWNER TO postgres;

--
-- TOC entry 5294 (class 0 OID 0)
-- Dependencies: 226
-- Name: universidad_id_universidad_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.universidad_id_universidad_seq OWNED BY public.universidad.id_universidad;


--
-- TOC entry 242 (class 1259 OID 17236)
-- Name: usuario; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuario (
    doc_usuario character varying(10) NOT NULL,
    id_tp_doc character(1),
    nombres_usu character varying(50),
    apellidos_usu character varying(50),
    id_genero character(1),
    id_tp_usu character(1),
    id_programa integer,
    id_universidad integer,
    correo_inst_usuario character varying(75),
    telefono_usu character varying(10),
    estatura double precision,
    peso double precision,
    edad integer,
    id_eps integer,
    id_estado_usu character(1)
);


ALTER TABLE public.usuario OWNER TO postgres;

--
-- TOC entry 4994 (class 2604 OID 17399)
-- Name: acceso id_acceso; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.acceso ALTER COLUMN id_acceso SET DEFAULT nextval('public.acceso_id_acceso_seq'::regclass);


--
-- TOC entry 4989 (class 2604 OID 17312)
-- Name: actividad id_actividad; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actividad ALTER COLUMN id_actividad SET DEFAULT nextval('public.actividad_id_actividad_seq'::regclass);


--
-- TOC entry 4984 (class 2604 OID 17194)
-- Name: categoria_implemento id_cat_implemento; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria_implemento ALTER COLUMN id_cat_implemento SET DEFAULT nextval('public.categoria_implemento_id_cat_implemento_seq'::regclass);


--
-- TOC entry 4987 (class 2604 OID 17281)
-- Name: categoria_maquina id_categoria_maquina; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria_maquina ALTER COLUMN id_categoria_maquina SET DEFAULT nextval('public.categoria_maquina_id_categoria_maquina_seq'::regclass);


--
-- TOC entry 4985 (class 2604 OID 17214)
-- Name: espacio id_espacio; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.espacio ALTER COLUMN id_espacio SET DEFAULT nextval('public.espacio_id_espacio_seq'::regclass);


--
-- TOC entry 4981 (class 2604 OID 17101)
-- Name: estado_prestamo id_estado_prestamo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_prestamo ALTER COLUMN id_estado_prestamo SET DEFAULT nextval('public.estado_prestamo_id_estado_prestamo_seq'::regclass);


--
-- TOC entry 4995 (class 2604 OID 17429)
-- Name: historial_actividades id_historial_act; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.historial_actividades ALTER COLUMN id_historial_act SET DEFAULT nextval('public.historial_actividades_id_historial_act_seq'::regclass);


--
-- TOC entry 4990 (class 2604 OID 17335)
-- Name: implemento id_implemento; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.implemento ALTER COLUMN id_implemento SET DEFAULT nextval('public.implemento_id_implemento_seq'::regclass);


--
-- TOC entry 4988 (class 2604 OID 17289)
-- Name: maquina id_maquina; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maquina ALTER COLUMN id_maquina SET DEFAULT nextval('public.maquina_id_maquina_seq'::regclass);


--
-- TOC entry 4991 (class 2604 OID 17353)
-- Name: prestamo id_prestamo; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo ALTER COLUMN id_prestamo SET DEFAULT nextval('public.prestamo_id_prestamo_seq'::regclass);


--
-- TOC entry 4983 (class 2604 OID 17154)
-- Name: programa id_programa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.programa ALTER COLUMN id_programa SET DEFAULT nextval('public.programa_id_programa_seq'::regclass);


--
-- TOC entry 4992 (class 2604 OID 17376)
-- Name: reserva id_reserva; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reserva ALTER COLUMN id_reserva SET DEFAULT nextval('public.reserva_id_reserva_seq'::regclass);


--
-- TOC entry 4996 (class 2604 OID 17451)
-- Name: turno_instructor id_turno_instructor; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.turno_instructor ALTER COLUMN id_turno_instructor SET DEFAULT nextval('public.turno_instructor_id_turno_instructor_seq'::regclass);


--
-- TOC entry 4982 (class 2604 OID 17145)
-- Name: universidad id_universidad; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.universidad ALTER COLUMN id_universidad SET DEFAULT nextval('public.universidad_id_universidad_seq'::regclass);


--
-- TOC entry 5270 (class 0 OID 17396)
-- Dependencies: 256
-- Data for Name: acceso; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.acceso (id_acceso, fcha_hra_salida, fcha_hra_entrada, doc_usuario) FROM stdin;
1	2026-03-27 18:00:00	2026-03-27 20:00:00	15272660
2	2026-03-29 19:00:00	2026-03-29 21:00:00	15272661
3	2026-03-29 21:00:00	2026-04-01 21:00:00	15272662
4	2026-04-05 19:00:00	2026-04-05 21:00:00	15272663
5	2026-04-08 17:00:00	2026-04-08 19:00:00	15272664
6	2026-05-15 15:00:00	2026-05-15 18:00:00	15272666
7	2026-07-06 06:00:00	2026-07-06 07:00:00	15272667
8	2026-04-18 13:00:00	2026-05-19 15:00:00	15272668
9	2026-01-29 09:00:00	2026-01-29 12:00:00	15272669
10	2026-04-30 18:00:00	2026-04-30 22:00:00	15272670
\.


--
-- TOC entry 5262 (class 0 OID 17309)
-- Dependencies: 248
-- Data for Name: actividad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.actividad (id_actividad, nombre_actividad, descripcion_act, id_dia, hora_ini, hora_fin, doc_instructor, id_espacio) FROM stdin;
305	yoga	sesion de relajacion y flexibilidad	6	08:00:00	09:00:00	10019028	21
306	crossfit	entrenamiento funcional de alta intensidad	1	07:00:00	08:00:00	1030982911	22
307	pilates	fortalecimiento del core y postura corporal	2	09:00:00	10:00:00	10019028	23
308	spinning	clase de ciclismo estacionario cardiovascular	3	06:00:00	07:00:00	1030982911	21
309	boxeo	entrenamiento de resistencia y tecnica de combate	4	07:00:00	08:00:00	10019028	22
310	zumba	clase de baile con ritmos latinos y cardio	5	06:00:00	07:00:00	1030982911	25
311	stretching	ejercicios de estiramiento y movilidad	6	07:00:00	08:00:00	10019028	25
312	hiit	entrenamiento interválico de alta intensidad	1	08:00:00	09:00:00	1030982911	22
313	gap	gluteos abdomen y piernas	3	09:00:00	10:00:00	10019028	23
314	calistenia	ejercicios con peso corporal	2	05:00:00	06:00:00	10019028	25
\.


--
-- TOC entry 5271 (class 0 OID 17408)
-- Dependencies: 257
-- Data for Name: actividad_usa_implemento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.actividad_usa_implemento (id_actividad, id_implemento) FROM stdin;
308	1
308	2
312	3
313	6
313	10
313	11
314	15
305	1
306	18
\.


--
-- TOC entry 5250 (class 0 OID 17191)
-- Dependencies: 236
-- Data for Name: categoria_implemento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categoria_implemento (id_cat_implemento, nombre_cat_implemto, descrip_implemto, cant_implemto_disp, cant_implementos_uso, cant_implemto_perdidos, cant_implemto_danados, cant_implemto_total) FROM stdin;
200	colchonetas	ejercicios abdominales	13	15	1	1	30
300	bandas elasticas	para el calentamiento	0	3	2	1	6
400	steps	para pasos, sentadillas	6	0	0	0	6
500	pelotas medicinales	para embarazadas	4	0	0	0	4
600	foam rollers	rodillos de espuma	0	4	1	0	5
700	straps	para barras con peso	0	0	0	6	6
800	mancuernas	pesas para entrenamiento de fuerza	10	8	1	1	20
900	cuerdas	cuerdas para saltar cardio	5	3	0	0	8
1000	balones suizos	balones para equilibrio y core	7	2	1	0	10
1200	discos	discos para barras de peso	12	6	1	1	20
\.


--
-- TOC entry 5258 (class 0 OID 17278)
-- Dependencies: 244
-- Data for Name: categoria_maquina; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categoria_maquina (id_categoria_maquina, nombre_categoria, descrip_maquina, cant_maq_activa, cant_maq_inactiva, cant_maq_mantenimto, cant_total_maq) FROM stdin;
1	Cardio	Máquinas para entrenamiento cardiovascular	8	1	1	10
2	Pierna	Máquinas para fortalecimiento de piernas	5	1	0	6
3	Pecho	Máquinas para ejercicios de pecho	4	0	1	5
4	Espalda	Máquinas para trabajo de espalda	6	1	1	8
5	Hombro	Máquinas para hombros y trapecio	3	1	0	4
6	Brazos	Máquinas para bíceps y tríceps	5	0	1	6
7	Abdominales	Máquinas para abdomen y core	4	0	0	4
8	Funcional	Equipos de entrenamiento funcional	7	1	0	8
9	Rehabilitación	Máquinas para recuperación física	2	1	1	4
10	Multiestación	Máquinas multifuncionales	3	0	1	4
11	Cardio	Máquinas para entrenamiento cardiovascular	8	1	1	10
12	Pierna	Máquinas para fortalecimiento de piernas	5	1	0	6
13	Pecho	Máquinas para ejercicios de pecho	4	0	1	5
14	Espalda	Máquinas para trabajo de espalda	6	1	1	8
15	Hombro	Máquinas para hombros y trapecio	3	1	0	4
16	Brazos	Máquinas para bíceps y tríceps	5	0	1	6
17	Abdominales	Máquinas para abdomen y core	4	0	0	4
18	Funcional	Equipos de entrenamiento funcional	7	1	0	8
19	Rehabilitación	Máquinas para recuperación física	2	1	1	4
20	Multiestación	Máquinas multifuncionales	3	0	1	4
\.


--
-- TOC entry 5235 (class 0 OID 17106)
-- Dependencies: 221
-- Data for Name: dia_actividad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dia_actividad (id_dia, dia_semana) FROM stdin;
1	Lunes
2	Martes
3	Miercoles
4	Jueves
5	Viernes
6	Sabado
\.


--
-- TOC entry 5247 (class 0 OID 17178)
-- Dependencies: 233
-- Data for Name: eps; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.eps (id_eps, nombre_eps) FROM stdin;
100	Sura
150	Savia Salud
200	Sanitas
250	Coosalud
300	Compensar
350	Salud Total
400	Famisanar
450	Aliansalud
500	Comfenalco
550	Asmet
\.


--
-- TOC entry 5254 (class 0 OID 17211)
-- Dependencies: 240
-- Data for Name: espacio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.espacio (id_espacio, nombre_esp, descripcion_esp, id_estado_esp) FROM stdin;
21	Zona cardio	Area cardio	1
22	salon de baile y boxeo	espacio sin maquinas, con sacos de boxeo movibles, para despejar si se necesita el salon vacio	2
23	espacio de maquinas	espacio donde todos entrenan ya que se encuentran las maquinas	2
24	salon de maquinas	espacio con maquinas mas para la clase de funcional	3
25	salon de bicicletas	salon que esta lleno de bicicletas para la clase de cycling o hacer calentamiento	3
26	cancha	espacio con aire libre donde tambien pueden llevr implementos del gimnacio y hacer ejercicio alli	1
27	Zona de calentamiento	Preparacion antes de ejercitarse	1
28	Sala de estiramientos	edicado a la flexibilidad y movilidad	2
29	Sala Fitness	Dedicado a el acondicionamiento fisico	2
30	Salud y bienestar	Entrenamiento personalizado y evaluaciones de salud	3
\.


--
-- TOC entry 5238 (class 0 OID 17127)
-- Dependencies: 224
-- Data for Name: estado_espacio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estado_espacio (id_estado_esp, estado_esp) FROM stdin;
1	ocupado
2	libre
3	mantenimiento
\.


--
-- TOC entry 5236 (class 0 OID 17113)
-- Dependencies: 222
-- Data for Name: estado_implemento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estado_implemento (id_estado_implemento, estado_implemento) FROM stdin;
1	Disponible
2	Ocupado
3	Dañado
4	Perdido
\.


--
-- TOC entry 5237 (class 0 OID 17120)
-- Dependencies: 223
-- Data for Name: estado_instructor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estado_instructor (id_estado_instructor, estado_instructor) FROM stdin;
1	Activo
2	Renuncio
3	Vacaciones
\.


--
-- TOC entry 5239 (class 0 OID 17134)
-- Dependencies: 225
-- Data for Name: estado_maquina; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estado_maquina (id_estado_maquina, estado_maquina) FROM stdin;
1	activa
2	inactiva por depreciacion
3	mantenimiento
\.


--
-- TOC entry 5234 (class 0 OID 17098)
-- Dependencies: 220
-- Data for Name: estado_prestamo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estado_prestamo (id_estado_prestamo, estado_prestamo) FROM stdin;
1	devuelto
2	prestado
3	dañado
4	perdido
\.


--
-- TOC entry 5251 (class 0 OID 17198)
-- Dependencies: 237
-- Data for Name: estado_reserva; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estado_reserva (id_estado_reserva, estado_reserva) FROM stdin;
1 	Activo
2 	Finalizado
3 	En proceso
\.


--
-- TOC entry 5248 (class 0 OID 17184)
-- Dependencies: 234
-- Data for Name: estado_usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estado_usuario (id_estado_usu, estado_usu) FROM stdin;
1	Activo
0	Inactivo
\.


--
-- TOC entry 5245 (class 0 OID 17166)
-- Dependencies: 231
-- Data for Name: genero; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.genero (id_genero, genero, abrev_gen) FROM stdin;
1	Femenino	F 
2	Maculino	M 
3	No Aplica	NA
\.


--
-- TOC entry 5273 (class 0 OID 17426)
-- Dependencies: 259
-- Data for Name: historial_actividades; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.historial_actividades (id_historial_act, doc_usuario, id_actividad, fcha_hra_asiste) FROM stdin;
\.


--
-- TOC entry 5264 (class 0 OID 17332)
-- Dependencies: 250
-- Data for Name: implemento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.implemento (id_implemento, id_cat_implemto, nombre_implemto, id_estado_implemto) FROM stdin;
1	200	Colchoneta1	1
2	200	Colchoneta2	1
3	200	Colchoneta2	1
4	200	Colchoneta3	1
5	300	Banda1	2
6	200	Banda2	4
7	200	Pelota1	3
8	400	Steps1	2
9	600	Foam Rollers3	4
10	700	Straps	2
11	200	Colchoneta1	1
12	200	Colchoneta2	1
13	200	Colchoneta2	1
14	200	Colchoneta3	1
15	300	Banda1	2
16	200	Banda2	4
17	200	Pelota1	3
18	400	Steps1	2
19	600	Foam Rollers3	4
20	700	Straps	2
\.


--
-- TOC entry 5255 (class 0 OID 17225)
-- Dependencies: 241
-- Data for Name: instructor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instructor (doc_instructor, nombre_apellidos, fcha_inicio, telefono_instructor, correo_inst_instruc, id_estado_instructor) FROM stdin;
1029272807	Laura Trujillo Moreno	2024-05-20	3241215450	laura@gmail.com	2
10198292	Emanuel Buitrago Jaramillo	2023-05-22	3211556415	ema@gmail.com	2
10019028	Luis Fernando Jarmillo Lopez	2025-09-06	3115462114	luis@gmail.com	1
108928422	Deisy Tatiana Velez Velasquez	2026-02-07	3202545645	tatin@gmail.com	3
1030982911	Martha Gomez Gomez	2026-03-02	3221151545	gomrth@gmail.com	1
1023456789	Andres Felipe Ruiz Gomez	2024-01-15	3104567890	andresruiz@gmail.com	1
1098765432	Camila Andrea Torres Lopez	2023-08-10	3119876543	camilatorres@gmail.com	2
1012345678	Juan David Martinez Castro	2025-03-05	3201234567	juandmartinez@gmail.com	1
1076543210	Paula Fernanda Rios Herrera	2026-01-20	3216549870	paularios@gmail.com	3
1045678912	Sebastian Morales Cardenas	2022-11-30	3007891234	sebastianmorales@gmail.com	1
\.


--
-- TOC entry 5260 (class 0 OID 17286)
-- Dependencies: 246
-- Data for Name: maquina; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maquina (id_maquina, nombre_maquina, cant_maq, id_espacio, id_categoria_maquina, id_estado_maquina) FROM stdin;
\.


--
-- TOC entry 5266 (class 0 OID 17350)
-- Dependencies: 252
-- Data for Name: prestamo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.prestamo (id_prestamo, doc_usuario, id_implemento, fcha_hra_prestado, fcha_hra_devuelto, id_estado_prestamo) FROM stdin;
100	15272664	1	2026-04-12 14:30:00	2026-04-12 14:40:00	1
101	15272665	2	2026-04-13 06:00:15	2026-04-13 07:00:00	4
102	15272666	3	2026-04-13 08:30:00	2026-04-13 08:50:00	3
103	15272666	4	2026-04-13 10:30:00	2026-04-13 11:00:00	1
104	15272668	5	2026-04-14 06:30:00	2026-04-15 07:30:00	2
105	15272664	6	2026-04-14 07:15:00	2026-04-15 09:20:00	2
106	15272669	1	2026-04-15 08:00:00	2026-04-15 09:00:00	1
107	15272670	2	2026-04-16 10:15:00	2026-04-16 11:30:00	2
108	15272671	3	2026-04-17 06:45:00	2026-04-17 07:30:00	3
109	15272661	4	2026-04-18 07:00:00	2026-04-18 08:00:00	1
\.


--
-- TOC entry 5243 (class 0 OID 17151)
-- Dependencies: 229
-- Data for Name: programa; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.programa (id_programa, nombre_programa) FROM stdin;
100	N/A
101	Ingenieria de sofware
102	Tecnologia de software
103	tecnologia en diseño
104	profesional en diseño
105	Ingenieria de mecanica
106	tecnologia en mecanica automotriz
107	ingenieria Sanitaria
108	ingenieria Ambiental
109	ingenieria Electonica
\.


--
-- TOC entry 5268 (class 0 OID 17373)
-- Dependencies: 254
-- Data for Name: reserva; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reserva (id_reserva, fech_creacion, fcha_inicio_res, fcha_fin_res, id_estado_reserva, doc_usuario, id_espacio) FROM stdin;
9	2024-03-01	2024-03-05 12:00:00	2024-03-10 14:00:00	1 	15272660	21
10	2025-06-05	2025-06-08 06:00:00	2025-06-10 09:00:00	1 	15272661	30
11	2025-11-10	2025-11-11 17:00:00	2025-11-13 10:00:00	3 	15272662	25
12	2026-08-04	2026-08-07 10:00:00	2026-08-09 13:00:00	2 	15272663	27
13	2026-01-03	2026-01-05 08:00:00	2026-01-05 09:00:00	2 	15272664	22
14	2025-06-07	2025-06-19 19:00:00	2025-06-09 21:00:00	1 	15272665	21
15	2024-03-04	2024-05-14 14:00:00	2026-05-14 16:00:00	3 	15272666	23
16	2025-05-15	2025-08-02 13:00:00	2025-08-19 15:00:00	1 	15272667	29
17	2026-04-10	2026-04-10 09:00:00	2026-04-10 12:00:00	3 	15272668	28
18	2025-06-18	2025-06-21 21:00:00	2025-06-22 23:00:00	2 	15272669	25
\.


--
-- TOC entry 5246 (class 0 OID 17172)
-- Dependencies: 232
-- Data for Name: tipo_documento; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tipo_documento (id_tp_doc, tp_doc, abreviatura_tp_doc) FROM stdin;
1	Tarjeta de identidad	T.I 
2	Tarjeta extranjera	T.E 
3	Cedula de ciudadania	C.C 
4	Cedula extranjera	C.E 
5	Pasaporte	PASS
\.


--
-- TOC entry 5244 (class 0 OID 17159)
-- Dependencies: 230
-- Data for Name: tp_usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tp_usuario (id_tp_usu, tp_usuario) FROM stdin;
1	Estudiante
2	Maestro
3	Trabador
\.


--
-- TOC entry 5252 (class 0 OID 17204)
-- Dependencies: 238
-- Data for Name: turno; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.turno (id_turno, hra_inicio, hra_fin, tp_jornada) FROM stdin;
1	08:00:00	12:00:00	Diurna
2	12:00:00	16:00:00	Tarde
3	16:00:00	20:00:00	nocturna
\.


--
-- TOC entry 5275 (class 0 OID 17448)
-- Dependencies: 261
-- Data for Name: turno_instructor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.turno_instructor (id_turno_instructor, doc_instructor, id_turno, fech_turno) FROM stdin;
1	1029272807	1	2024-04-16
2	10198292	1	2025-05-15
3	10019028	2	2025-06-07
4	108928422	2	2026-08-20
5	1030982911	1	2025-12-12
6	1023456789	3	2025-08-02
7	1098765432	3	2025-01-02
8	1012345678	3	2025-03-19
9	1076543210	2	2025-09-01
10	1045678912	1	2024-07-17
11	1029272807	1	2024-04-16
12	10198292	1	2025-05-15
13	10019028	2	2025-06-07
14	108928422	2	2026-08-20
15	1030982911	1	2025-12-12
16	1023456789	3	2025-08-02
17	1098765432	3	2025-01-02
18	1012345678	3	2025-03-19
19	1076543210	2	2025-09-01
20	1045678912	1	2024-07-17
\.


--
-- TOC entry 5241 (class 0 OID 17142)
-- Dependencies: 227
-- Data for Name: universidad; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.universidad (id_universidad, nombre_universidad) FROM stdin;
1000	Pascual Bravo
2000	ITM
3000	Antioquia
\.


--
-- TOC entry 5256 (class 0 OID 17236)
-- Dependencies: 242
-- Data for Name: usuario; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuario (doc_usuario, id_tp_doc, nombres_usu, apellidos_usu, id_genero, id_tp_usu, id_programa, id_universidad, correo_inst_usuario, telefono_usu, estatura, peso, edad, id_eps, id_estado_usu) FROM stdin;
15272660	1	Anyi Paola	Osorio Barrientos	1	1	101	1000	anyioso@gmail.com	3215464554	168	61	18	100	1
15272661	3	Sofia	Escudero Henao	1	1	102	2000	sofiaesc@gmail.com	3515451178	175	55	20	150	1
15272662	4	Luis Fernado	Reinoso Elorza	2	2	100	2000	luisrey@gmail.com	3221045100	185	70	25	200	1
15272663	1	Luis Carlos	Carval Velez	2	2	100	1000	luiscarv@gmail.com	3241041540	165	64	35	150	0
15272664	1	Katherin Dahiana	Cordoba Calle	3	1	105	3000	katherinc@gmail.com	3114159509	155	55	17	200	0
15272665	1	Isabella	Torres Mosquera	1	1	103	3000	isabellat@gmail.com	3105144154	150	50	17	400	0
15272666	3	Sergio	Velasquez Vasquez	2	1	101	2000	sergiovel@gmail.com	3131542156	168	66	27	550	1
15272667	3	Lorena	Gomez Garcia	3	3	100	3000	lorekago@gmail.com	3146565907	168	68	22	300	1
15272668	5	Carlos Andres	Caicedo Lopez	3	1	109	3000	karlcaicd@gmail.com	3155915094	190	63	20	200	1
15272669	2	Daniel Felipe	Botero Botero	2	3	100	2000	dnbotero@gmail.com	3005656549	175	59	21	150	0
15272670	2	Neythan	Londoño Mesa	2	3	100	3000	neythan@gmail.com	3215415487	180	70	20	100	1
15272671	3	Daniela	Chaverra Henao	1	2	100	1000	danifree@gmail.com	3185414205	170	58	38	200	0
\.


--
-- TOC entry 5295 (class 0 OID 0)
-- Dependencies: 255
-- Name: acceso_id_acceso_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.acceso_id_acceso_seq', 10, true);


--
-- TOC entry 5296 (class 0 OID 0)
-- Dependencies: 247
-- Name: actividad_id_actividad_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.actividad_id_actividad_seq', 1, false);


--
-- TOC entry 5297 (class 0 OID 0)
-- Dependencies: 235
-- Name: categoria_implemento_id_cat_implemento_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categoria_implemento_id_cat_implemento_seq', 1, false);


--
-- TOC entry 5298 (class 0 OID 0)
-- Dependencies: 243
-- Name: categoria_maquina_id_categoria_maquina_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categoria_maquina_id_categoria_maquina_seq', 20, true);


--
-- TOC entry 5299 (class 0 OID 0)
-- Dependencies: 239
-- Name: espacio_id_espacio_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.espacio_id_espacio_seq', 30, true);


--
-- TOC entry 5300 (class 0 OID 0)
-- Dependencies: 219
-- Name: estado_prestamo_id_estado_prestamo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estado_prestamo_id_estado_prestamo_seq', 1, false);


--
-- TOC entry 5301 (class 0 OID 0)
-- Dependencies: 258
-- Name: historial_actividades_id_historial_act_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.historial_actividades_id_historial_act_seq', 1, false);


--
-- TOC entry 5302 (class 0 OID 0)
-- Dependencies: 249
-- Name: implemento_id_implemento_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.implemento_id_implemento_seq', 20, true);


--
-- TOC entry 5303 (class 0 OID 0)
-- Dependencies: 245
-- Name: maquina_id_maquina_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.maquina_id_maquina_seq', 1, false);


--
-- TOC entry 5304 (class 0 OID 0)
-- Dependencies: 251
-- Name: prestamo_id_prestamo_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.prestamo_id_prestamo_seq', 1, false);


--
-- TOC entry 5305 (class 0 OID 0)
-- Dependencies: 228
-- Name: programa_id_programa_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.programa_id_programa_seq', 1, false);


--
-- TOC entry 5306 (class 0 OID 0)
-- Dependencies: 253
-- Name: reserva_id_reserva_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reserva_id_reserva_seq', 18, true);


--
-- TOC entry 5307 (class 0 OID 0)
-- Dependencies: 260
-- Name: turno_instructor_id_turno_instructor_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.turno_instructor_id_turno_instructor_seq', 20, true);


--
-- TOC entry 5308 (class 0 OID 0)
-- Dependencies: 226
-- Name: universidad_id_universidad_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.universidad_id_universidad_seq', 1, false);


--
-- TOC entry 5049 (class 2606 OID 17402)
-- Name: acceso acceso_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.acceso
    ADD CONSTRAINT acceso_pkey PRIMARY KEY (id_acceso);


--
-- TOC entry 5041 (class 2606 OID 17315)
-- Name: actividad actividad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actividad
    ADD CONSTRAINT actividad_pkey PRIMARY KEY (id_actividad);


--
-- TOC entry 5051 (class 2606 OID 17414)
-- Name: actividad_usa_implemento actividad_usa_implemento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actividad_usa_implemento
    ADD CONSTRAINT actividad_usa_implemento_pkey PRIMARY KEY (id_actividad, id_implemento);


--
-- TOC entry 5025 (class 2606 OID 17197)
-- Name: categoria_implemento categoria_implemento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria_implemento
    ADD CONSTRAINT categoria_implemento_pkey PRIMARY KEY (id_cat_implemento);


--
-- TOC entry 5037 (class 2606 OID 17284)
-- Name: categoria_maquina categoria_maquina_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria_maquina
    ADD CONSTRAINT categoria_maquina_pkey PRIMARY KEY (id_categoria_maquina);


--
-- TOC entry 5001 (class 2606 OID 17112)
-- Name: dia_actividad dia_actividad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dia_actividad
    ADD CONSTRAINT dia_actividad_pkey PRIMARY KEY (id_dia);


--
-- TOC entry 5021 (class 2606 OID 17183)
-- Name: eps eps_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eps
    ADD CONSTRAINT eps_pkey PRIMARY KEY (id_eps);


--
-- TOC entry 5031 (class 2606 OID 17219)
-- Name: espacio espacio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.espacio
    ADD CONSTRAINT espacio_pkey PRIMARY KEY (id_espacio);


--
-- TOC entry 5007 (class 2606 OID 17133)
-- Name: estado_espacio estado_espacio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_espacio
    ADD CONSTRAINT estado_espacio_pkey PRIMARY KEY (id_estado_esp);


--
-- TOC entry 5003 (class 2606 OID 17119)
-- Name: estado_implemento estado_implemento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_implemento
    ADD CONSTRAINT estado_implemento_pkey PRIMARY KEY (id_estado_implemento);


--
-- TOC entry 5005 (class 2606 OID 17126)
-- Name: estado_instructor estado_instructor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_instructor
    ADD CONSTRAINT estado_instructor_pkey PRIMARY KEY (id_estado_instructor);


--
-- TOC entry 5009 (class 2606 OID 17140)
-- Name: estado_maquina estado_maquina_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_maquina
    ADD CONSTRAINT estado_maquina_pkey PRIMARY KEY (id_estado_maquina);


--
-- TOC entry 4999 (class 2606 OID 17105)
-- Name: estado_prestamo estado_prestamo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_prestamo
    ADD CONSTRAINT estado_prestamo_pkey PRIMARY KEY (id_estado_prestamo);


--
-- TOC entry 5027 (class 2606 OID 17203)
-- Name: estado_reserva estado_reserva_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_reserva
    ADD CONSTRAINT estado_reserva_pkey PRIMARY KEY (id_estado_reserva);


--
-- TOC entry 5023 (class 2606 OID 17189)
-- Name: estado_usuario estado_usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_usuario
    ADD CONSTRAINT estado_usuario_pkey PRIMARY KEY (id_estado_usu);


--
-- TOC entry 5017 (class 2606 OID 17171)
-- Name: genero genero_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genero
    ADD CONSTRAINT genero_pkey PRIMARY KEY (id_genero);


--
-- TOC entry 5053 (class 2606 OID 17435)
-- Name: historial_actividades historial_actividades_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.historial_actividades
    ADD CONSTRAINT historial_actividades_pkey PRIMARY KEY (id_historial_act, doc_usuario, id_actividad);


--
-- TOC entry 5043 (class 2606 OID 17338)
-- Name: implemento implemento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.implemento
    ADD CONSTRAINT implemento_pkey PRIMARY KEY (id_implemento);


--
-- TOC entry 5033 (class 2606 OID 17230)
-- Name: instructor instructor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instructor
    ADD CONSTRAINT instructor_pkey PRIMARY KEY (doc_instructor);


--
-- TOC entry 5039 (class 2606 OID 17292)
-- Name: maquina maquina_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maquina
    ADD CONSTRAINT maquina_pkey PRIMARY KEY (id_maquina);


--
-- TOC entry 5045 (class 2606 OID 17356)
-- Name: prestamo prestamo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo
    ADD CONSTRAINT prestamo_pkey PRIMARY KEY (id_prestamo);


--
-- TOC entry 5013 (class 2606 OID 17158)
-- Name: programa programa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.programa
    ADD CONSTRAINT programa_pkey PRIMARY KEY (id_programa);


--
-- TOC entry 5047 (class 2606 OID 17379)
-- Name: reserva reserva_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reserva
    ADD CONSTRAINT reserva_pkey PRIMARY KEY (id_reserva);


--
-- TOC entry 5019 (class 2606 OID 17177)
-- Name: tipo_documento tipo_documento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_documento
    ADD CONSTRAINT tipo_documento_pkey PRIMARY KEY (id_tp_doc);


--
-- TOC entry 5015 (class 2606 OID 17165)
-- Name: tp_usuario tp_usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tp_usuario
    ADD CONSTRAINT tp_usuario_pkey PRIMARY KEY (id_tp_usu);


--
-- TOC entry 5055 (class 2606 OID 17454)
-- Name: turno_instructor turno_instructor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.turno_instructor
    ADD CONSTRAINT turno_instructor_pkey PRIMARY KEY (id_turno_instructor);


--
-- TOC entry 5029 (class 2606 OID 17209)
-- Name: turno turno_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.turno
    ADD CONSTRAINT turno_pkey PRIMARY KEY (id_turno);


--
-- TOC entry 5011 (class 2606 OID 17149)
-- Name: universidad universidad_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.universidad
    ADD CONSTRAINT universidad_pkey PRIMARY KEY (id_universidad);


--
-- TOC entry 5035 (class 2606 OID 17241)
-- Name: usuario usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_pkey PRIMARY KEY (doc_usuario);


--
-- TOC entry 5079 (class 2606 OID 17403)
-- Name: acceso acceso_doc_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.acceso
    ADD CONSTRAINT acceso_doc_usuario_fkey FOREIGN KEY (doc_usuario) REFERENCES public.usuario(doc_usuario);


--
-- TOC entry 5068 (class 2606 OID 17321)
-- Name: actividad actividad_doc_instructor_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actividad
    ADD CONSTRAINT actividad_doc_instructor_fkey FOREIGN KEY (doc_instructor) REFERENCES public.instructor(doc_instructor);


--
-- TOC entry 5069 (class 2606 OID 17316)
-- Name: actividad actividad_id_dia_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actividad
    ADD CONSTRAINT actividad_id_dia_fkey FOREIGN KEY (id_dia) REFERENCES public.dia_actividad(id_dia);


--
-- TOC entry 5070 (class 2606 OID 17326)
-- Name: actividad actividad_id_espacio_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actividad
    ADD CONSTRAINT actividad_id_espacio_fkey FOREIGN KEY (id_espacio) REFERENCES public.espacio(id_espacio);


--
-- TOC entry 5080 (class 2606 OID 17415)
-- Name: actividad_usa_implemento actividad_usa_implemento_id_actividad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actividad_usa_implemento
    ADD CONSTRAINT actividad_usa_implemento_id_actividad_fkey FOREIGN KEY (id_actividad) REFERENCES public.actividad(id_actividad);


--
-- TOC entry 5081 (class 2606 OID 17420)
-- Name: actividad_usa_implemento actividad_usa_implemento_id_implemento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actividad_usa_implemento
    ADD CONSTRAINT actividad_usa_implemento_id_implemento_fkey FOREIGN KEY (id_implemento) REFERENCES public.implemento(id_implemento);


--
-- TOC entry 5056 (class 2606 OID 17220)
-- Name: espacio espacio_id_estado_esp_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.espacio
    ADD CONSTRAINT espacio_id_estado_esp_fkey FOREIGN KEY (id_estado_esp) REFERENCES public.estado_espacio(id_estado_esp);


--
-- TOC entry 5082 (class 2606 OID 17436)
-- Name: historial_actividades historial_actividades_doc_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.historial_actividades
    ADD CONSTRAINT historial_actividades_doc_usuario_fkey FOREIGN KEY (doc_usuario) REFERENCES public.usuario(doc_usuario);


--
-- TOC entry 5083 (class 2606 OID 17441)
-- Name: historial_actividades historial_actividades_id_actividad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.historial_actividades
    ADD CONSTRAINT historial_actividades_id_actividad_fkey FOREIGN KEY (id_actividad) REFERENCES public.actividad(id_actividad);


--
-- TOC entry 5071 (class 2606 OID 17339)
-- Name: implemento implemento_id_cat_implemto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.implemento
    ADD CONSTRAINT implemento_id_cat_implemto_fkey FOREIGN KEY (id_cat_implemto) REFERENCES public.categoria_implemento(id_cat_implemento);


--
-- TOC entry 5072 (class 2606 OID 17344)
-- Name: implemento implemento_id_estado_implemto_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.implemento
    ADD CONSTRAINT implemento_id_estado_implemto_fkey FOREIGN KEY (id_estado_implemto) REFERENCES public.estado_implemento(id_estado_implemento);


--
-- TOC entry 5057 (class 2606 OID 17231)
-- Name: instructor instructor_id_estado_instructor_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instructor
    ADD CONSTRAINT instructor_id_estado_instructor_fkey FOREIGN KEY (id_estado_instructor) REFERENCES public.estado_instructor(id_estado_instructor);


--
-- TOC entry 5065 (class 2606 OID 17298)
-- Name: maquina maquina_id_categoria_maquina_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maquina
    ADD CONSTRAINT maquina_id_categoria_maquina_fkey FOREIGN KEY (id_categoria_maquina) REFERENCES public.categoria_maquina(id_categoria_maquina);


--
-- TOC entry 5066 (class 2606 OID 17293)
-- Name: maquina maquina_id_espacio_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maquina
    ADD CONSTRAINT maquina_id_espacio_fkey FOREIGN KEY (id_espacio) REFERENCES public.espacio(id_espacio);


--
-- TOC entry 5067 (class 2606 OID 17303)
-- Name: maquina maquina_id_estado_maquina_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maquina
    ADD CONSTRAINT maquina_id_estado_maquina_fkey FOREIGN KEY (id_estado_maquina) REFERENCES public.estado_maquina(id_estado_maquina);


--
-- TOC entry 5073 (class 2606 OID 17357)
-- Name: prestamo prestamo_doc_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo
    ADD CONSTRAINT prestamo_doc_usuario_fkey FOREIGN KEY (doc_usuario) REFERENCES public.usuario(doc_usuario);


--
-- TOC entry 5074 (class 2606 OID 17367)
-- Name: prestamo prestamo_id_estado_prestamo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo
    ADD CONSTRAINT prestamo_id_estado_prestamo_fkey FOREIGN KEY (id_estado_prestamo) REFERENCES public.estado_prestamo(id_estado_prestamo);


--
-- TOC entry 5075 (class 2606 OID 17362)
-- Name: prestamo prestamo_id_implemento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prestamo
    ADD CONSTRAINT prestamo_id_implemento_fkey FOREIGN KEY (id_implemento) REFERENCES public.implemento(id_implemento);


--
-- TOC entry 5076 (class 2606 OID 17385)
-- Name: reserva reserva_doc_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reserva
    ADD CONSTRAINT reserva_doc_usuario_fkey FOREIGN KEY (doc_usuario) REFERENCES public.usuario(doc_usuario);


--
-- TOC entry 5077 (class 2606 OID 17390)
-- Name: reserva reserva_id_espacio_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reserva
    ADD CONSTRAINT reserva_id_espacio_fkey FOREIGN KEY (id_espacio) REFERENCES public.espacio(id_espacio);


--
-- TOC entry 5078 (class 2606 OID 17380)
-- Name: reserva reserva_id_estado_reserva_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reserva
    ADD CONSTRAINT reserva_id_estado_reserva_fkey FOREIGN KEY (id_estado_reserva) REFERENCES public.estado_reserva(id_estado_reserva);


--
-- TOC entry 5084 (class 2606 OID 17455)
-- Name: turno_instructor turno_instructor_doc_instructor_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.turno_instructor
    ADD CONSTRAINT turno_instructor_doc_instructor_fkey FOREIGN KEY (doc_instructor) REFERENCES public.instructor(doc_instructor);


--
-- TOC entry 5085 (class 2606 OID 17460)
-- Name: turno_instructor turno_instructor_id_turno_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.turno_instructor
    ADD CONSTRAINT turno_instructor_id_turno_fkey FOREIGN KEY (id_turno) REFERENCES public.turno(id_turno);


--
-- TOC entry 5058 (class 2606 OID 17267)
-- Name: usuario usuario_id_eps_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_id_eps_fkey FOREIGN KEY (id_eps) REFERENCES public.eps(id_eps);


--
-- TOC entry 5059 (class 2606 OID 17272)
-- Name: usuario usuario_id_estado_usu_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_id_estado_usu_fkey FOREIGN KEY (id_estado_usu) REFERENCES public.estado_usuario(id_estado_usu);


--
-- TOC entry 5060 (class 2606 OID 17247)
-- Name: usuario usuario_id_genero_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_id_genero_fkey FOREIGN KEY (id_genero) REFERENCES public.genero(id_genero);


--
-- TOC entry 5061 (class 2606 OID 17257)
-- Name: usuario usuario_id_programa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_id_programa_fkey FOREIGN KEY (id_programa) REFERENCES public.programa(id_programa);


--
-- TOC entry 5062 (class 2606 OID 17242)
-- Name: usuario usuario_id_tp_doc_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_id_tp_doc_fkey FOREIGN KEY (id_tp_doc) REFERENCES public.tipo_documento(id_tp_doc);


--
-- TOC entry 5063 (class 2606 OID 17252)
-- Name: usuario usuario_id_tp_usu_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_id_tp_usu_fkey FOREIGN KEY (id_tp_usu) REFERENCES public.tp_usuario(id_tp_usu);


--
-- TOC entry 5064 (class 2606 OID 17262)
-- Name: usuario usuario_id_universidad_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_id_universidad_fkey FOREIGN KEY (id_universidad) REFERENCES public.universidad(id_universidad);


-- Completed on 2026-04-16 03:31:40

--
-- PostgreSQL database dump complete
--

\unrestrict 16LkX78bz7YfF4cPaWFEZex8L23i3PS3oE3erzX1MJObbRezfTpud5hKeKRyy0n

