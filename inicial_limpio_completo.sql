--
-- PostgreSQL database dump
--


-- Dumped from database version 17.12
-- Dumped by pg_dump version 17.12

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
-- Name: enum_AperturaVacantes_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_AperturaVacantes_estado" AS ENUM (
    'DISPONIBLE',
    'OCUPADA',
    'CERRADA'
);


--
-- Name: enum_Candidatos_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_Candidatos_estado" AS ENUM (
    'POSTULADO',
    'EN_PROCESO',
    'ACEPTADO',
    'RECHAZADO'
);


--
-- Name: enum_Convenios_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_Convenios_estado" AS ENUM (
    'APROBADO',
    'PENDIENTE',
    'OBSERVACION',
    'ACTUALIZADO',
    'RECHAZADO',
    'VENCIDO'
);


--
-- Name: enum_EntregaInforme_estado_tutor_docente; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_EntregaInforme_estado_tutor_docente" AS ENUM (
    'PENDIENTE',
    'APROBADO',
    'RECHAZADO',
    'COMENTADO',
    'ACTUALIZADO'
);


--
-- Name: enum_EntregaInforme_estado_tutor_empresarial; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_EntregaInforme_estado_tutor_empresarial" AS ENUM (
    'PENDIENTE',
    'APROBADO',
    'RECHAZADO',
    'COMENTADO',
    'ACTUALIZADO'
);


--
-- Name: enum_FechaPropuestaVisita_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_FechaPropuestaVisita_estado" AS ENUM (
    'Pendiente',
    'Aceptada',
    'Rechazada',
    'Cancelada'
);


--
-- Name: enum_Historial_Convenios_accion; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_Historial_Convenios_accion" AS ENUM (
    'CREADO',
    'CARGADO',
    'ACTUALIZADO',
    'OBSERVACION',
    'APROBADO',
    'RECHAZADO',
    'PENDIENTE',
    'VENCIDO'
);


--
-- Name: enum_Notificaciones_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_Notificaciones_estado" AS ENUM (
    'SIN_LEER',
    'LEIDA'
);


--
-- Name: enum_Postulacions_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_Postulacions_estado" AS ENUM (
    'POSTULADO',
    'ACEPTADO',
    'RECHAZADO',
    'RETIRADO'
);


--
-- Name: enum_PracticaPracticante_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_PracticaPracticante_estado" AS ENUM (
    'En curso',
    'Finalizada',
    'Retirado',
    'Cancelado'
);


--
-- Name: enum_PracticaRequisitoDocumentoSubidos_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_PracticaRequisitoDocumentoSubidos_estado" AS ENUM (
    'PENDIENTE',
    'APROBADO',
    'RECHAZADO'
);


--
-- Name: enum_Practicante_genero; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_Practicante_genero" AS ENUM (
    'Masculino',
    'Femenino',
    'Otro'
);


--
-- Name: enum_Practicas_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_Practicas_estado" AS ENUM (
    'EN_CURSO',
    'FINALIZADA'
);


--
-- Name: enum_Pregunta_tipo; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_Pregunta_tipo" AS ENUM (
    'opcion_unica',
    'opcion_multiple',
    'texto_libre'
);


--
-- Name: enum_RevisionInforme_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_RevisionInforme_estado" AS ENUM (
    'Pendiente',
    'Aprobado',
    'Requiere_correccion'
);


--
-- Name: enum_SolicitudVisita_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_SolicitudVisita_estado" AS ENUM (
    'Pendiente',
    'Aceptada',
    'Rechazada',
    'Cancelada'
);


--
-- Name: enum_Usuarios_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_Usuarios_estado" AS ENUM (
    'ACTIVO',
    'INACTIVO'
);


--
-- Name: enum_Usuarios_tipo_documento; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_Usuarios_tipo_documento" AS ENUM (
    'CC',
    'CE',
    'PEP',
    'PA'
);


--
-- Name: enum_Vacantes_estado; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_Vacantes_estado" AS ENUM (
    'DISPONIBLE',
    'CERRADA'
);


--
-- Name: enum_VisitaArchivo_tipo; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public."enum_VisitaArchivo_tipo" AS ENUM (
    'Acta',
    'Fotografia',
    'Video',
    'Otro'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: AperturaVacantes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."AperturaVacantes" (
    id integer NOT NULL,
    vacante_id integer NOT NULL,
    cupos integer NOT NULL,
    estado public."enum_AperturaVacantes_estado" DEFAULT 'DISPONIBLE'::public."enum_AperturaVacantes_estado" NOT NULL,
    practica_id integer NOT NULL,
    "tutorEmpresa_id" integer NOT NULL
);


--
-- Name: AperturaVacantes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."AperturaVacantes_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: AperturaVacantes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."AperturaVacantes_id_seq" OWNED BY public."AperturaVacantes".id;


--
-- Name: Archivos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Archivos" (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    url text NOT NULL,
    public_id character varying(255),
    resource_type character varying(255) DEFAULT 'auto'::character varying,
    fecha_subida timestamp with time zone NOT NULL,
    archivado boolean DEFAULT false NOT NULL,
    drive_file_id character varying(100),
    fecha_archivado timestamp with time zone
);


--
-- Name: Archivos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Archivos_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Archivos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Archivos_id_seq" OWNED BY public."Archivos".id;


--
-- Name: Candidato_habilidad_blandas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Candidato_habilidad_blandas" (
    candidato_id integer NOT NULL,
    habilidad_blanda_id integer NOT NULL
);


--
-- Name: Candidato_idiomas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Candidato_idiomas" (
    candidato_id integer NOT NULL,
    idioma_id integer NOT NULL,
    lee character varying(6) NOT NULL,
    habla character varying(6) NOT NULL,
    escucha character varying(6) NOT NULL
);


--
-- Name: Candidato_perfils; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Candidato_perfils" (
    candidato_id integer NOT NULL,
    perfil_id integer NOT NULL,
    nivel character varying(2) NOT NULL
);


--
-- Name: Candidatos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Candidatos" (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    codigo character varying(8) NOT NULL,
    hoja_vida_archivo_id integer
);


--
-- Name: Candidatos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Candidatos_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Candidatos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Candidatos_id_seq" OWNED BY public."Candidatos".id;


--
-- Name: Convenios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Convenios" (
    id integer NOT NULL,
    empresa_id integer NOT NULL,
    archivo_id integer,
    estado public."enum_Convenios_estado" DEFAULT 'PENDIENTE'::public."enum_Convenios_estado" NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    fecha_envio date
);


--
-- Name: Convenios_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Convenios_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Convenios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Convenios_id_seq" OWNED BY public."Convenios".id;


--
-- Name: Departamentos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Departamentos" (
    id integer NOT NULL,
    codigo integer NOT NULL,
    nombre character varying(100) NOT NULL
);


--
-- Name: Departamentos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Departamentos_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Departamentos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Departamentos_id_seq" OWNED BY public."Departamentos".id;


--
-- Name: EmpresaRequisitoDocumento; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."EmpresaRequisitoDocumento" (
    id integer NOT NULL,
    empresa_id integer NOT NULL,
    tipo_requisito_documento_id integer NOT NULL,
    archivo_id integer,
    estado character varying(20) DEFAULT 'PENDIENTE'::character varying NOT NULL,
    observacion text,
    fecha_subida timestamp with time zone NOT NULL
);


--
-- Name: EmpresaRequisitoDocumento_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."EmpresaRequisitoDocumento_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: EmpresaRequisitoDocumento_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."EmpresaRequisitoDocumento_id_seq" OWNED BY public."EmpresaRequisitoDocumento".id;


--
-- Name: Empresas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Empresas" (
    id integer NOT NULL,
    nit character varying(20) NOT NULL,
    nombre character varying(100) NOT NULL,
    direccion character varying(150) NOT NULL,
    logo character varying(255),
    logo_public_id character varying(255),
    usuario_id integer NOT NULL,
    es_publica boolean DEFAULT false NOT NULL,
    descripcion_perfil text
);


--
-- Name: Empresas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Empresas_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Empresas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Empresas_id_seq" OWNED BY public."Empresas".id;


--
-- Name: EntregaInforme; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."EntregaInforme" (
    id integer NOT NULL,
    archivo_id integer NOT NULL,
    version integer DEFAULT 1 NOT NULL,
    fecha_entrega timestamp with time zone NOT NULL,
    practica_practicante_id integer NOT NULL,
    estado_tutor_docente public."enum_EntregaInforme_estado_tutor_docente" DEFAULT 'PENDIENTE'::public."enum_EntregaInforme_estado_tutor_docente" NOT NULL,
    tutor_docente_id integer,
    fecha_revision_tutor_docente timestamp with time zone,
    observacion_tutor_docente text,
    estado_tutor_empresarial public."enum_EntregaInforme_estado_tutor_empresarial" DEFAULT 'PENDIENTE'::public."enum_EntregaInforme_estado_tutor_empresarial" NOT NULL,
    tutor_empresarial_id integer,
    fecha_revision_tutor_empresarial timestamp with time zone,
    observacion_tutor_empresarial text,
    practica_requisito_documento_id integer NOT NULL
);


--
-- Name: EntregaInforme_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."EntregaInforme_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: EntregaInforme_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."EntregaInforme_id_seq" OWNED BY public."EntregaInforme".id;


--
-- Name: FechaPropuestaVisita; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."FechaPropuestaVisita" (
    id integer NOT NULL,
    solicitud_visita_id integer NOT NULL,
    usuario_propone_id integer NOT NULL,
    fecha_hora timestamp with time zone NOT NULL,
    estado public."enum_FechaPropuestaVisita_estado" DEFAULT 'Pendiente'::public."enum_FechaPropuestaVisita_estado" NOT NULL,
    fecha_respuesta timestamp with time zone
);


--
-- Name: FechaPropuestaVisita_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."FechaPropuestaVisita_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: FechaPropuestaVisita_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."FechaPropuestaVisita_id_seq" OWNED BY public."FechaPropuestaVisita".id;


--
-- Name: GrupoCandidatos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."GrupoCandidatos" (
    id integer NOT NULL,
    grupo_id integer NOT NULL,
    candidato_id integer NOT NULL
);


--
-- Name: GrupoCandidatos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."GrupoCandidatos_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: GrupoCandidatos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."GrupoCandidatos_id_seq" OWNED BY public."GrupoCandidatos".id;


--
-- Name: Grupos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Grupos" (
    id integer NOT NULL,
    nombre character varying(80) NOT NULL,
    practica_id integer NOT NULL,
    "tutorDocente_id" integer NOT NULL
);


--
-- Name: Grupos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Grupos_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Grupos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Grupos_id_seq" OWNED BY public."Grupos".id;


--
-- Name: HabilidadBlandas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."HabilidadBlandas" (
    id integer NOT NULL,
    nombre character varying(80) NOT NULL,
    descripcion text
);


--
-- Name: HabilidadBlandas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."HabilidadBlandas_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: HabilidadBlandas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."HabilidadBlandas_id_seq" OWNED BY public."HabilidadBlandas".id;


--
-- Name: HistorialAperturaVacantes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."HistorialAperturaVacantes" (
    id integer NOT NULL,
    apertura_vacante_id integer NOT NULL,
    cupos_anterior integer NOT NULL,
    cupos_nuevo integer NOT NULL,
    fecha_cambio timestamp with time zone NOT NULL
);


--
-- Name: HistorialAperturaVacantes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."HistorialAperturaVacantes_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: HistorialAperturaVacantes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."HistorialAperturaVacantes_id_seq" OWNED BY public."HistorialAperturaVacantes".id;


--
-- Name: Historial_Convenios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Historial_Convenios" (
    id integer NOT NULL,
    convenio_id integer NOT NULL,
    archivo_id integer,
    accion public."enum_Historial_Convenios_accion" NOT NULL,
    fecha timestamp with time zone NOT NULL,
    comentario text,
    usuario_id integer NOT NULL
);


--
-- Name: Historial_Convenios_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Historial_Convenios_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Historial_Convenios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Historial_Convenios_id_seq" OWNED BY public."Historial_Convenios".id;


--
-- Name: Idiomas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Idiomas" (
    id integer NOT NULL,
    nombre character varying(50) NOT NULL
);


--
-- Name: Idiomas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Idiomas_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Idiomas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Idiomas_id_seq" OWNED BY public."Idiomas".id;


--
-- Name: Municipios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Municipios" (
    id integer NOT NULL,
    codigo integer NOT NULL,
    nombre character varying(100) NOT NULL,
    departamento_id integer NOT NULL
);


--
-- Name: Municipios_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Municipios_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Municipios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Municipios_id_seq" OWNED BY public."Municipios".id;


--
-- Name: Notificaciones; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Notificaciones" (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    titulo character varying(150) NOT NULL,
    descripcion text NOT NULL,
    estado public."enum_Notificaciones_estado" DEFAULT 'SIN_LEER'::public."enum_Notificaciones_estado" NOT NULL,
    fecha_creacion timestamp with time zone NOT NULL
);


--
-- Name: Notificaciones_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Notificaciones_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Notificaciones_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Notificaciones_id_seq" OWNED BY public."Notificaciones".id;


--
-- Name: OpcionesPregunta; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."OpcionesPregunta" (
    id integer NOT NULL,
    pregunta_id integer NOT NULL,
    texto character varying(255) NOT NULL
);


--
-- Name: OpcionesPregunta_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."OpcionesPregunta_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: OpcionesPregunta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."OpcionesPregunta_id_seq" OWNED BY public."OpcionesPregunta".id;


--
-- Name: PerfilVacantes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."PerfilVacantes" (
    vacante_id integer NOT NULL,
    perfil_id integer NOT NULL,
    nivel_minimo character varying(255) NOT NULL
);


--
-- Name: Perfils; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Perfils" (
    id integer NOT NULL,
    nombre character varying(50) NOT NULL,
    descripcion text NOT NULL
);


--
-- Name: Perfils_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Perfils_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Perfils_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Perfils_id_seq" OWNED BY public."Perfils".id;


--
-- Name: PeriodoPlantillas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."PeriodoPlantillas" (
    id integer NOT NULL,
    periodo_id integer NOT NULL,
    plantilla_encuesta_id integer NOT NULL,
    version character varying(255) DEFAULT '1.0'::character varying NOT NULL,
    fecha_asignacion timestamp with time zone
);


--
-- Name: PeriodoPlantillas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."PeriodoPlantillas_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: PeriodoPlantillas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."PeriodoPlantillas_id_seq" OWNED BY public."PeriodoPlantillas".id;


--
-- Name: PeriodoRespaldos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."PeriodoRespaldos" (
    id integer NOT NULL,
    periodo_id integer NOT NULL,
    estado_subida character varying(20) DEFAULT 'PENDIENTE'::character varying NOT NULL,
    fecha_subida timestamp with time zone,
    error_subida text,
    intentos_subida integer DEFAULT 0 NOT NULL,
    drive_folder_id character varying(100),
    drive_folder_url text,
    estado_compresion character varying(20) DEFAULT 'SIN_COMPRIMIR'::character varying NOT NULL,
    fecha_compresion timestamp with time zone,
    error_compresion text,
    intentos_compresion integer DEFAULT 0 NOT NULL,
    drive_zip_id character varying(100),
    drive_zip_url text,
    local_liberado boolean DEFAULT false NOT NULL,
    fecha_liberacion_local timestamp with time zone,
    archivos_liberados_local integer DEFAULT 0 NOT NULL,
    mb_liberados_local numeric(12,2) DEFAULT 0 NOT NULL,
    intentos_liberacion integer DEFAULT 0 NOT NULL,
    error_liberacion text,
    CONSTRAINT "PeriodoRespaldos_estado_compresion_check" CHECK (((estado_compresion)::text = ANY (ARRAY[('SIN_COMPRIMIR'::character varying)::text, ('COMPRIMIDO'::character varying)::text, ('FALLO'::character varying)::text]))),
    CONSTRAINT "PeriodoRespaldos_estado_subida_check" CHECK (((estado_subida)::text = ANY (ARRAY[('PENDIENTE'::character varying)::text, ('SUBIDO'::character varying)::text, ('FALLO'::character varying)::text])))
);


--
-- Name: PeriodoRespaldos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."PeriodoRespaldos_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: PeriodoRespaldos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."PeriodoRespaldos_id_seq" OWNED BY public."PeriodoRespaldos".id;


--
-- Name: Periodos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Periodos" (
    id integer NOT NULL,
    nombre character varying(8) NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL
);


--
-- Name: Periodos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Periodos_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Periodos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Periodos_id_seq" OWNED BY public."Periodos".id;


--
-- Name: PlantillaEncuesta; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."PlantillaEncuesta" (
    id integer NOT NULL,
    rol_id integer NOT NULL,
    titulo character varying(255) NOT NULL,
    descripcion text,
    version integer DEFAULT 1 NOT NULL,
    activa boolean DEFAULT true,
    fecha_creacion timestamp with time zone
);


--
-- Name: PlantillaEncuesta_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."PlantillaEncuesta_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: PlantillaEncuesta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."PlantillaEncuesta_id_seq" OWNED BY public."PlantillaEncuesta".id;


--
-- Name: Postulacions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Postulacions" (
    id integer NOT NULL,
    estado public."enum_Postulacions_estado" DEFAULT 'POSTULADO'::public."enum_Postulacions_estado" NOT NULL,
    "comentarioEmpresa" character varying(255),
    fecha_eleccion date,
    candidato_id integer NOT NULL,
    "aperturaVacante_id" integer NOT NULL,
    fecha_postulacion timestamp with time zone NOT NULL
);


--
-- Name: Postulacions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Postulacions_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Postulacions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Postulacions_id_seq" OWNED BY public."Postulacions".id;


--
-- Name: PracticaEncuesta; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."PracticaEncuesta" (
    id integer NOT NULL,
    practica_id integer NOT NULL,
    plantilla_encuesta_id integer NOT NULL
);


--
-- Name: PracticaEncuesta_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."PracticaEncuesta_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: PracticaEncuesta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."PracticaEncuesta_id_seq" OWNED BY public."PracticaEncuesta".id;


--
-- Name: PracticaInforme; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."PracticaInforme" (
    id integer NOT NULL,
    tipo_informe_id integer NOT NULL,
    fecha_limite date NOT NULL,
    practica_id integer NOT NULL,
    fecha_inicio date NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


--
-- Name: PracticaInforme_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."PracticaInforme_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: PracticaInforme_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."PracticaInforme_id_seq" OWNED BY public."PracticaInforme".id;


--
-- Name: PracticaPracticante; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."PracticaPracticante" (
    id integer NOT NULL,
    practica_id integer NOT NULL,
    practicante_id integer NOT NULL,
    estado public."enum_PracticaPracticante_estado" DEFAULT 'En curso'::public."enum_PracticaPracticante_estado" NOT NULL,
    objetivo text,
    certificado_url character varying(255),
    certificado_subido_por integer,
    certificado_fecha_subida timestamp with time zone,
    certificado_archivo_id integer
);


--
-- Name: PracticaPracticante_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."PracticaPracticante_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: PracticaPracticante_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."PracticaPracticante_id_seq" OWNED BY public."PracticaPracticante".id;


--
-- Name: PracticaRequisitoDocumento; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."PracticaRequisitoDocumento" (
    id integer NOT NULL,
    practica_id integer NOT NULL,
    fecha_inicio date,
    fecha_limite date,
    estado boolean DEFAULT true NOT NULL,
    tipo_requisito_documento_id integer NOT NULL
);


--
-- Name: PracticaRequisitoDocumentoSubidos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."PracticaRequisitoDocumentoSubidos" (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    practica_requisito_documento_id integer NOT NULL,
    archivo_id integer NOT NULL,
    estado public."enum_PracticaRequisitoDocumentoSubidos_estado" DEFAULT 'PENDIENTE'::public."enum_PracticaRequisitoDocumentoSubidos_estado" NOT NULL,
    observacion text,
    fecha_subida timestamp with time zone NOT NULL,
    fecha_revision timestamp with time zone,
    usuario_revision_id integer,
    fecha_vencimiento date
);


--
-- Name: PracticaRequisitoDocumentoSubidos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."PracticaRequisitoDocumentoSubidos_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: PracticaRequisitoDocumentoSubidos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."PracticaRequisitoDocumentoSubidos_id_seq" OWNED BY public."PracticaRequisitoDocumentoSubidos".id;


--
-- Name: PracticaRequisitoDocumento_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."PracticaRequisitoDocumento_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: PracticaRequisitoDocumento_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."PracticaRequisitoDocumento_id_seq" OWNED BY public."PracticaRequisitoDocumento".id;


--
-- Name: Practicante; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Practicante" (
    id integer NOT NULL,
    candidato_id integer NOT NULL,
    eps character varying(100),
    "codigoDepResidencia" integer,
    "codigoMunResidencia" integer,
    fecha_nacimiento date,
    genero public."enum_Practicante_genero",
    direccion character varying(255),
    perfil_completado boolean DEFAULT false NOT NULL
);


--
-- Name: Practicante_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Practicante_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Practicante_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Practicante_id_seq" OWNED BY public."Practicante".id;


--
-- Name: Practicas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Practicas" (
    id integer NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    periodo_id integer NOT NULL,
    estado public."enum_Practicas_estado" DEFAULT 'EN_CURSO'::public."enum_Practicas_estado" NOT NULL,
    archivo_arl_id integer
);


--
-- Name: Practicas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Practicas_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Practicas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Practicas_id_seq" OWNED BY public."Practicas".id;


--
-- Name: Pregunta; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Pregunta" (
    id integer NOT NULL,
    texto text NOT NULL,
    orden integer NOT NULL,
    plantilla_encuesta_id integer NOT NULL,
    tipo public."enum_Pregunta_tipo" DEFAULT 'opcion_unica'::public."enum_Pregunta_tipo" NOT NULL
);


--
-- Name: Pregunta_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Pregunta_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Pregunta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Pregunta_id_seq" OWNED BY public."Pregunta".id;


--
-- Name: RespuestaEncuesta; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."RespuestaEncuesta" (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    practica_encuesta_id integer NOT NULL,
    fecha timestamp with time zone NOT NULL,
    practicante_id integer NOT NULL
);


--
-- Name: RespuestaEncuesta_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."RespuestaEncuesta_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: RespuestaEncuesta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."RespuestaEncuesta_id_seq" OWNED BY public."RespuestaEncuesta".id;


--
-- Name: RespuestaPregunta; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."RespuestaPregunta" (
    id integer NOT NULL,
    respuesta_encuesta_id integer NOT NULL,
    pregunta_id integer NOT NULL,
    respuesta text NOT NULL
);


--
-- Name: RespuestaPregunta_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."RespuestaPregunta_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: RespuestaPregunta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."RespuestaPregunta_id_seq" OWNED BY public."RespuestaPregunta".id;


--
-- Name: RetiroPracticante; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."RetiroPracticante" (
    id integer NOT NULL,
    fecha_retiro date NOT NULL,
    motivo text NOT NULL,
    usuario_id integer NOT NULL,
    archivo_id integer,
    practica_practicante_id integer
);


--
-- Name: RetiroPracticante_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."RetiroPracticante_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: RetiroPracticante_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."RetiroPracticante_id_seq" OWNED BY public."RetiroPracticante".id;


--
-- Name: RevisionInforme; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."RevisionInforme" (
    id integer NOT NULL,
    entrega_informe_id integer NOT NULL,
    usuario_revision_id integer NOT NULL,
    estado public."enum_RevisionInforme_estado" DEFAULT 'Pendiente'::public."enum_RevisionInforme_estado" NOT NULL,
    comentario text,
    fecha_revision timestamp with time zone NOT NULL
);


--
-- Name: RevisionInforme_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."RevisionInforme_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: RevisionInforme_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."RevisionInforme_id_seq" OWNED BY public."RevisionInforme".id;


--
-- Name: Roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Roles" (
    id integer NOT NULL,
    nombre character varying(255) NOT NULL
);


--
-- Name: Roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Roles_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Roles_id_seq" OWNED BY public."Roles".id;


--
-- Name: SolicitudVisita; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."SolicitudVisita" (
    id integer NOT NULL,
    tutor_docente_id integer NOT NULL,
    usuario_respuesta_id integer,
    estado public."enum_SolicitudVisita_estado" DEFAULT 'Pendiente'::public."enum_SolicitudVisita_estado" NOT NULL,
    observacion text,
    fecha_creacion timestamp with time zone NOT NULL,
    empresa_id integer NOT NULL,
    fecha_respuesta timestamp with time zone
);


--
-- Name: SolicitudVisitaFecha; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."SolicitudVisitaFecha" (
    id integer NOT NULL,
    solicitud_visita_id integer NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    seleccionada boolean DEFAULT false NOT NULL,
    hora_inicio time without time zone NOT NULL,
    hora_fin time without time zone NOT NULL
);


--
-- Name: SolicitudVisitaFecha_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."SolicitudVisitaFecha_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: SolicitudVisitaFecha_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."SolicitudVisitaFecha_id_seq" OWNED BY public."SolicitudVisitaFecha".id;


--
-- Name: SolicitudVisitaPracticante; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."SolicitudVisitaPracticante" (
    id integer NOT NULL,
    solicitud_visita_id integer NOT NULL,
    practica_practicante_id integer NOT NULL
);


--
-- Name: SolicitudVisitaPracticante_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."SolicitudVisitaPracticante_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: SolicitudVisitaPracticante_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."SolicitudVisitaPracticante_id_seq" OWNED BY public."SolicitudVisitaPracticante".id;


--
-- Name: SolicitudVisita_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."SolicitudVisita_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: SolicitudVisita_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."SolicitudVisita_id_seq" OWNED BY public."SolicitudVisita".id;


--
-- Name: TipoInforme; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."TipoInforme" (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    archivo_id integer NOT NULL,
    descripcion character varying(255),
    estado boolean DEFAULT true NOT NULL
);


--
-- Name: TipoInforme_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."TipoInforme_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: TipoInforme_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."TipoInforme_id_seq" OWNED BY public."TipoInforme".id;


--
-- Name: TipoRequisitoDocumento; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."TipoRequisitoDocumento" (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion character varying(255),
    rol_id integer NOT NULL,
    archivo_id integer,
    obligatorio boolean DEFAULT true NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    es_requisito_convenio boolean DEFAULT false NOT NULL,
    tipo_empresa character varying(10) DEFAULT NULL::character varying
);


--
-- Name: TipoRequisitoDocumento_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."TipoRequisitoDocumento_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: TipoRequisitoDocumento_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."TipoRequisitoDocumento_id_seq" OWNED BY public."TipoRequisitoDocumento".id;


--
-- Name: TutorDocentes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."TutorDocentes" (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    codigo character varying(8) NOT NULL
);


--
-- Name: TutorDocentes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."TutorDocentes_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: TutorDocentes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."TutorDocentes_id_seq" OWNED BY public."TutorDocentes".id;


--
-- Name: TutorEmpresas; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."TutorEmpresas" (
    id integer NOT NULL,
    usuario_id integer NOT NULL,
    empresa_id integer NOT NULL,
    cargo character varying(255) NOT NULL
);


--
-- Name: TutorEmpresas_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."TutorEmpresas_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: TutorEmpresas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."TutorEmpresas_id_seq" OWNED BY public."TutorEmpresas".id;


--
-- Name: Usuarios; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Usuarios" (
    id integer NOT NULL,
    nombres character varying(50) NOT NULL,
    apellidos character varying(50) NOT NULL,
    correo character varying(100) NOT NULL,
    password character varying(255) NOT NULL,
    tipo_documento public."enum_Usuarios_tipo_documento" NOT NULL,
    cedula character varying(15) NOT NULL,
    telefono character varying(15) NOT NULL,
    estado public."enum_Usuarios_estado" DEFAULT 'ACTIVO'::public."enum_Usuarios_estado" NOT NULL,
    google_id character varying(50)
);


--
-- Name: Usuarios_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Usuarios_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Usuarios_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Usuarios_id_seq" OWNED BY public."Usuarios".id;


--
-- Name: Usuarios_roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Usuarios_roles" (
    user_id integer NOT NULL,
    role_id integer NOT NULL
);


--
-- Name: Vacantes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Vacantes" (
    id integer NOT NULL,
    convenio_id integer NOT NULL,
    nombre character varying(80) NOT NULL,
    descripcion character varying(1000) NOT NULL,
    estado public."enum_Vacantes_estado" DEFAULT 'DISPONIBLE'::public."enum_Vacantes_estado" NOT NULL
);


--
-- Name: Vacantes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Vacantes_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Vacantes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Vacantes_id_seq" OWNED BY public."Vacantes".id;


--
-- Name: Visita; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."Visita" (
    id integer NOT NULL,
    solicitud_visita_id integer NOT NULL,
    fecha_realizada timestamp with time zone,
    descripcion text,
    fecha_visita date NOT NULL,
    hora_visita time without time zone NOT NULL
);


--
-- Name: VisitaArchivo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."VisitaArchivo" (
    id integer NOT NULL,
    visita_id integer NOT NULL,
    archivo_id integer NOT NULL,
    tipo public."enum_VisitaArchivo_tipo" NOT NULL
);


--
-- Name: VisitaArchivo_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."VisitaArchivo_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: VisitaArchivo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."VisitaArchivo_id_seq" OWNED BY public."VisitaArchivo".id;


--
-- Name: Visita_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."Visita_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: Visita_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."Visita_id_seq" OWNED BY public."Visita".id;


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.password_reset_tokens (
    id integer NOT NULL,
    user_id integer NOT NULL,
    token_hash character varying(64) NOT NULL,
    expira_en timestamp with time zone NOT NULL,
    usado boolean DEFAULT false NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


--
-- Name: password_reset_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.password_reset_tokens_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: password_reset_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.password_reset_tokens_id_seq OWNED BY public.password_reset_tokens.id;


--
-- Name: AperturaVacantes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."AperturaVacantes" ALTER COLUMN id SET DEFAULT nextval('public."AperturaVacantes_id_seq"'::regclass);


--
-- Name: Archivos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Archivos" ALTER COLUMN id SET DEFAULT nextval('public."Archivos_id_seq"'::regclass);


--
-- Name: Candidatos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidatos" ALTER COLUMN id SET DEFAULT nextval('public."Candidatos_id_seq"'::regclass);


--
-- Name: Convenios id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Convenios" ALTER COLUMN id SET DEFAULT nextval('public."Convenios_id_seq"'::regclass);


--
-- Name: Departamentos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Departamentos" ALTER COLUMN id SET DEFAULT nextval('public."Departamentos_id_seq"'::regclass);


--
-- Name: EmpresaRequisitoDocumento id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EmpresaRequisitoDocumento" ALTER COLUMN id SET DEFAULT nextval('public."EmpresaRequisitoDocumento_id_seq"'::regclass);


--
-- Name: Empresas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Empresas" ALTER COLUMN id SET DEFAULT nextval('public."Empresas_id_seq"'::regclass);


--
-- Name: EntregaInforme id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EntregaInforme" ALTER COLUMN id SET DEFAULT nextval('public."EntregaInforme_id_seq"'::regclass);


--
-- Name: FechaPropuestaVisita id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."FechaPropuestaVisita" ALTER COLUMN id SET DEFAULT nextval('public."FechaPropuestaVisita_id_seq"'::regclass);


--
-- Name: GrupoCandidatos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."GrupoCandidatos" ALTER COLUMN id SET DEFAULT nextval('public."GrupoCandidatos_id_seq"'::regclass);


--
-- Name: Grupos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Grupos" ALTER COLUMN id SET DEFAULT nextval('public."Grupos_id_seq"'::regclass);


--
-- Name: HabilidadBlandas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."HabilidadBlandas" ALTER COLUMN id SET DEFAULT nextval('public."HabilidadBlandas_id_seq"'::regclass);


--
-- Name: HistorialAperturaVacantes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."HistorialAperturaVacantes" ALTER COLUMN id SET DEFAULT nextval('public."HistorialAperturaVacantes_id_seq"'::regclass);


--
-- Name: Historial_Convenios id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Historial_Convenios" ALTER COLUMN id SET DEFAULT nextval('public."Historial_Convenios_id_seq"'::regclass);


--
-- Name: Idiomas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Idiomas" ALTER COLUMN id SET DEFAULT nextval('public."Idiomas_id_seq"'::regclass);


--
-- Name: Municipios id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Municipios" ALTER COLUMN id SET DEFAULT nextval('public."Municipios_id_seq"'::regclass);


--
-- Name: Notificaciones id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Notificaciones" ALTER COLUMN id SET DEFAULT nextval('public."Notificaciones_id_seq"'::regclass);


--
-- Name: OpcionesPregunta id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."OpcionesPregunta" ALTER COLUMN id SET DEFAULT nextval('public."OpcionesPregunta_id_seq"'::regclass);


--
-- Name: Perfils id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Perfils" ALTER COLUMN id SET DEFAULT nextval('public."Perfils_id_seq"'::regclass);


--
-- Name: PeriodoPlantillas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PeriodoPlantillas" ALTER COLUMN id SET DEFAULT nextval('public."PeriodoPlantillas_id_seq"'::regclass);


--
-- Name: PeriodoRespaldos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PeriodoRespaldos" ALTER COLUMN id SET DEFAULT nextval('public."PeriodoRespaldos_id_seq"'::regclass);


--
-- Name: Periodos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Periodos" ALTER COLUMN id SET DEFAULT nextval('public."Periodos_id_seq"'::regclass);


--
-- Name: PlantillaEncuesta id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PlantillaEncuesta" ALTER COLUMN id SET DEFAULT nextval('public."PlantillaEncuesta_id_seq"'::regclass);


--
-- Name: Postulacions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Postulacions" ALTER COLUMN id SET DEFAULT nextval('public."Postulacions_id_seq"'::regclass);


--
-- Name: PracticaEncuesta id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaEncuesta" ALTER COLUMN id SET DEFAULT nextval('public."PracticaEncuesta_id_seq"'::regclass);


--
-- Name: PracticaInforme id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaInforme" ALTER COLUMN id SET DEFAULT nextval('public."PracticaInforme_id_seq"'::regclass);


--
-- Name: PracticaPracticante id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaPracticante" ALTER COLUMN id SET DEFAULT nextval('public."PracticaPracticante_id_seq"'::regclass);


--
-- Name: PracticaRequisitoDocumento id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaRequisitoDocumento" ALTER COLUMN id SET DEFAULT nextval('public."PracticaRequisitoDocumento_id_seq"'::regclass);


--
-- Name: PracticaRequisitoDocumentoSubidos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaRequisitoDocumentoSubidos" ALTER COLUMN id SET DEFAULT nextval('public."PracticaRequisitoDocumentoSubidos_id_seq"'::regclass);


--
-- Name: Practicante id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Practicante" ALTER COLUMN id SET DEFAULT nextval('public."Practicante_id_seq"'::regclass);


--
-- Name: Practicas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Practicas" ALTER COLUMN id SET DEFAULT nextval('public."Practicas_id_seq"'::regclass);


--
-- Name: Pregunta id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Pregunta" ALTER COLUMN id SET DEFAULT nextval('public."Pregunta_id_seq"'::regclass);


--
-- Name: RespuestaEncuesta id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RespuestaEncuesta" ALTER COLUMN id SET DEFAULT nextval('public."RespuestaEncuesta_id_seq"'::regclass);


--
-- Name: RespuestaPregunta id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RespuestaPregunta" ALTER COLUMN id SET DEFAULT nextval('public."RespuestaPregunta_id_seq"'::regclass);


--
-- Name: RetiroPracticante id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RetiroPracticante" ALTER COLUMN id SET DEFAULT nextval('public."RetiroPracticante_id_seq"'::regclass);


--
-- Name: RevisionInforme id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RevisionInforme" ALTER COLUMN id SET DEFAULT nextval('public."RevisionInforme_id_seq"'::regclass);


--
-- Name: Roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Roles" ALTER COLUMN id SET DEFAULT nextval('public."Roles_id_seq"'::regclass);


--
-- Name: SolicitudVisita id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisita" ALTER COLUMN id SET DEFAULT nextval('public."SolicitudVisita_id_seq"'::regclass);


--
-- Name: SolicitudVisitaFecha id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisitaFecha" ALTER COLUMN id SET DEFAULT nextval('public."SolicitudVisitaFecha_id_seq"'::regclass);


--
-- Name: SolicitudVisitaPracticante id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisitaPracticante" ALTER COLUMN id SET DEFAULT nextval('public."SolicitudVisitaPracticante_id_seq"'::regclass);


--
-- Name: TipoInforme id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TipoInforme" ALTER COLUMN id SET DEFAULT nextval('public."TipoInforme_id_seq"'::regclass);


--
-- Name: TipoRequisitoDocumento id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TipoRequisitoDocumento" ALTER COLUMN id SET DEFAULT nextval('public."TipoRequisitoDocumento_id_seq"'::regclass);


--
-- Name: TutorDocentes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TutorDocentes" ALTER COLUMN id SET DEFAULT nextval('public."TutorDocentes_id_seq"'::regclass);


--
-- Name: TutorEmpresas id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TutorEmpresas" ALTER COLUMN id SET DEFAULT nextval('public."TutorEmpresas_id_seq"'::regclass);


--
-- Name: Usuarios id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Usuarios" ALTER COLUMN id SET DEFAULT nextval('public."Usuarios_id_seq"'::regclass);


--
-- Name: Vacantes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Vacantes" ALTER COLUMN id SET DEFAULT nextval('public."Vacantes_id_seq"'::regclass);


--
-- Name: Visita id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Visita" ALTER COLUMN id SET DEFAULT nextval('public."Visita_id_seq"'::regclass);


--
-- Name: VisitaArchivo id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."VisitaArchivo" ALTER COLUMN id SET DEFAULT nextval('public."VisitaArchivo_id_seq"'::regclass);


--
-- Name: password_reset_tokens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens ALTER COLUMN id SET DEFAULT nextval('public.password_reset_tokens_id_seq'::regclass);


--
-- Name: AperturaVacantes AperturaVacantes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."AperturaVacantes"
    ADD CONSTRAINT "AperturaVacantes_pkey" PRIMARY KEY (id);


--
-- Name: Archivos Archivos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Archivos"
    ADD CONSTRAINT "Archivos_pkey" PRIMARY KEY (id);


--
-- Name: Candidato_habilidad_blandas Candidato_habilidad_blandas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidato_habilidad_blandas"
    ADD CONSTRAINT "Candidato_habilidad_blandas_pkey" PRIMARY KEY (candidato_id, habilidad_blanda_id);


--
-- Name: Candidato_idiomas Candidato_idiomas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidato_idiomas"
    ADD CONSTRAINT "Candidato_idiomas_pkey" PRIMARY KEY (candidato_id, idioma_id);


--
-- Name: Candidato_perfils Candidato_perfils_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidato_perfils"
    ADD CONSTRAINT "Candidato_perfils_pkey" PRIMARY KEY (candidato_id, perfil_id);


--
-- Name: Candidatos Candidatos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidatos"
    ADD CONSTRAINT "Candidatos_pkey" PRIMARY KEY (id);


--
-- Name: Convenios Convenios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Convenios"
    ADD CONSTRAINT "Convenios_pkey" PRIMARY KEY (id);


--
-- Name: Departamentos Departamentos_codigo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Departamentos"
    ADD CONSTRAINT "Departamentos_codigo_key" UNIQUE (codigo);


--
-- Name: Departamentos Departamentos_nombre_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Departamentos"
    ADD CONSTRAINT "Departamentos_nombre_key" UNIQUE (nombre);


--
-- Name: Departamentos Departamentos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Departamentos"
    ADD CONSTRAINT "Departamentos_pkey" PRIMARY KEY (id);


--
-- Name: EmpresaRequisitoDocumento EmpresaRequisitoDocumento_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EmpresaRequisitoDocumento"
    ADD CONSTRAINT "EmpresaRequisitoDocumento_pkey" PRIMARY KEY (id);


--
-- Name: Empresas Empresas_nit_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Empresas"
    ADD CONSTRAINT "Empresas_nit_key" UNIQUE (nit);


--
-- Name: Empresas Empresas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Empresas"
    ADD CONSTRAINT "Empresas_pkey" PRIMARY KEY (id);


--
-- Name: EntregaInforme EntregaInforme_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EntregaInforme"
    ADD CONSTRAINT "EntregaInforme_pkey" PRIMARY KEY (id);


--
-- Name: FechaPropuestaVisita FechaPropuestaVisita_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."FechaPropuestaVisita"
    ADD CONSTRAINT "FechaPropuestaVisita_pkey" PRIMARY KEY (id);


--
-- Name: GrupoCandidatos GrupoCandidatos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."GrupoCandidatos"
    ADD CONSTRAINT "GrupoCandidatos_pkey" PRIMARY KEY (id);


--
-- Name: Grupos Grupos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Grupos"
    ADD CONSTRAINT "Grupos_pkey" PRIMARY KEY (id);


--
-- Name: HabilidadBlandas HabilidadBlandas_nombre_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."HabilidadBlandas"
    ADD CONSTRAINT "HabilidadBlandas_nombre_key" UNIQUE (nombre);


--
-- Name: HabilidadBlandas HabilidadBlandas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."HabilidadBlandas"
    ADD CONSTRAINT "HabilidadBlandas_pkey" PRIMARY KEY (id);


--
-- Name: HistorialAperturaVacantes HistorialAperturaVacantes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."HistorialAperturaVacantes"
    ADD CONSTRAINT "HistorialAperturaVacantes_pkey" PRIMARY KEY (id);


--
-- Name: Historial_Convenios Historial_Convenios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Historial_Convenios"
    ADD CONSTRAINT "Historial_Convenios_pkey" PRIMARY KEY (id);


--
-- Name: Idiomas Idiomas_nombre_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Idiomas"
    ADD CONSTRAINT "Idiomas_nombre_key" UNIQUE (nombre);


--
-- Name: Idiomas Idiomas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Idiomas"
    ADD CONSTRAINT "Idiomas_pkey" PRIMARY KEY (id);


--
-- Name: Municipios Municipios_departamento_id_codigo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Municipios"
    ADD CONSTRAINT "Municipios_departamento_id_codigo_key" UNIQUE (departamento_id, codigo);


--
-- Name: Municipios Municipios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Municipios"
    ADD CONSTRAINT "Municipios_pkey" PRIMARY KEY (id);


--
-- Name: Notificaciones Notificaciones_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Notificaciones"
    ADD CONSTRAINT "Notificaciones_pkey" PRIMARY KEY (id);


--
-- Name: OpcionesPregunta OpcionesPregunta_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."OpcionesPregunta"
    ADD CONSTRAINT "OpcionesPregunta_pkey" PRIMARY KEY (id);


--
-- Name: PerfilVacantes PerfilVacantes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PerfilVacantes"
    ADD CONSTRAINT "PerfilVacantes_pkey" PRIMARY KEY (vacante_id, perfil_id);


--
-- Name: Perfils Perfils_nombre_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Perfils"
    ADD CONSTRAINT "Perfils_nombre_key" UNIQUE (nombre);


--
-- Name: Perfils Perfils_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Perfils"
    ADD CONSTRAINT "Perfils_pkey" PRIMARY KEY (id);


--
-- Name: PeriodoPlantillas PeriodoPlantillas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PeriodoPlantillas"
    ADD CONSTRAINT "PeriodoPlantillas_pkey" PRIMARY KEY (id);


--
-- Name: PeriodoRespaldos PeriodoRespaldos_periodo_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PeriodoRespaldos"
    ADD CONSTRAINT "PeriodoRespaldos_periodo_id_key" UNIQUE (periodo_id);


--
-- Name: PeriodoRespaldos PeriodoRespaldos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PeriodoRespaldos"
    ADD CONSTRAINT "PeriodoRespaldos_pkey" PRIMARY KEY (id);


--
-- Name: Periodos Periodos_nombre_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Periodos"
    ADD CONSTRAINT "Periodos_nombre_key" UNIQUE (nombre);


--
-- Name: Periodos Periodos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Periodos"
    ADD CONSTRAINT "Periodos_pkey" PRIMARY KEY (id);


--
-- Name: PlantillaEncuesta PlantillaEncuesta_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PlantillaEncuesta"
    ADD CONSTRAINT "PlantillaEncuesta_pkey" PRIMARY KEY (id);


--
-- Name: Postulacions Postulacions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Postulacions"
    ADD CONSTRAINT "Postulacions_pkey" PRIMARY KEY (id);


--
-- Name: PracticaEncuesta PracticaEncuesta_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaEncuesta"
    ADD CONSTRAINT "PracticaEncuesta_pkey" PRIMARY KEY (id);


--
-- Name: PracticaInforme PracticaInforme_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaInforme"
    ADD CONSTRAINT "PracticaInforme_pkey" PRIMARY KEY (id);


--
-- Name: PracticaPracticante PracticaPracticante_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaPracticante"
    ADD CONSTRAINT "PracticaPracticante_pkey" PRIMARY KEY (id);


--
-- Name: PracticaRequisitoDocumentoSubidos PracticaRequisitoDocumentoSubidos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaRequisitoDocumentoSubidos"
    ADD CONSTRAINT "PracticaRequisitoDocumentoSubidos_pkey" PRIMARY KEY (id);


--
-- Name: PracticaRequisitoDocumento PracticaRequisitoDocumento_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaRequisitoDocumento"
    ADD CONSTRAINT "PracticaRequisitoDocumento_pkey" PRIMARY KEY (id);


--
-- Name: Practicante Practicante_candidato_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Practicante"
    ADD CONSTRAINT "Practicante_candidato_id_key" UNIQUE (candidato_id);


--
-- Name: Practicante Practicante_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Practicante"
    ADD CONSTRAINT "Practicante_pkey" PRIMARY KEY (id);


--
-- Name: Practicas Practicas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Practicas"
    ADD CONSTRAINT "Practicas_pkey" PRIMARY KEY (id);


--
-- Name: Pregunta Pregunta_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Pregunta"
    ADD CONSTRAINT "Pregunta_pkey" PRIMARY KEY (id);


--
-- Name: RespuestaEncuesta RespuestaEncuesta_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RespuestaEncuesta"
    ADD CONSTRAINT "RespuestaEncuesta_pkey" PRIMARY KEY (id);


--
-- Name: RespuestaPregunta RespuestaPregunta_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RespuestaPregunta"
    ADD CONSTRAINT "RespuestaPregunta_pkey" PRIMARY KEY (id);


--
-- Name: RetiroPracticante RetiroPracticante_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RetiroPracticante"
    ADD CONSTRAINT "RetiroPracticante_pkey" PRIMARY KEY (id);


--
-- Name: RevisionInforme RevisionInforme_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RevisionInforme"
    ADD CONSTRAINT "RevisionInforme_pkey" PRIMARY KEY (id);


--
-- Name: Roles Roles_nombre_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Roles"
    ADD CONSTRAINT "Roles_nombre_key" UNIQUE (nombre);


--
-- Name: Roles Roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Roles"
    ADD CONSTRAINT "Roles_pkey" PRIMARY KEY (id);


--
-- Name: SolicitudVisitaFecha SolicitudVisitaFecha_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisitaFecha"
    ADD CONSTRAINT "SolicitudVisitaFecha_pkey" PRIMARY KEY (id);


--
-- Name: SolicitudVisitaPracticante SolicitudVisitaPracticante_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisitaPracticante"
    ADD CONSTRAINT "SolicitudVisitaPracticante_pkey" PRIMARY KEY (id);


--
-- Name: SolicitudVisita SolicitudVisita_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisita"
    ADD CONSTRAINT "SolicitudVisita_pkey" PRIMARY KEY (id);


--
-- Name: TipoInforme TipoInforme_nombre_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TipoInforme"
    ADD CONSTRAINT "TipoInforme_nombre_key" UNIQUE (nombre);


--
-- Name: TipoInforme TipoInforme_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TipoInforme"
    ADD CONSTRAINT "TipoInforme_pkey" PRIMARY KEY (id);


--
-- Name: TipoRequisitoDocumento TipoRequisitoDocumento_nombre_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TipoRequisitoDocumento"
    ADD CONSTRAINT "TipoRequisitoDocumento_nombre_key" UNIQUE (nombre);


--
-- Name: TipoRequisitoDocumento TipoRequisitoDocumento_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TipoRequisitoDocumento"
    ADD CONSTRAINT "TipoRequisitoDocumento_pkey" PRIMARY KEY (id);


--
-- Name: TutorDocentes TutorDocentes_codigo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TutorDocentes"
    ADD CONSTRAINT "TutorDocentes_codigo_key" UNIQUE (codigo);


--
-- Name: TutorDocentes TutorDocentes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TutorDocentes"
    ADD CONSTRAINT "TutorDocentes_pkey" PRIMARY KEY (id);


--
-- Name: TutorEmpresas TutorEmpresas_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TutorEmpresas"
    ADD CONSTRAINT "TutorEmpresas_pkey" PRIMARY KEY (id);


--
-- Name: Usuarios Usuarios_cedula_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Usuarios"
    ADD CONSTRAINT "Usuarios_cedula_key" UNIQUE (cedula);


--
-- Name: Usuarios Usuarios_correo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Usuarios"
    ADD CONSTRAINT "Usuarios_correo_key" UNIQUE (correo);


--
-- Name: Usuarios Usuarios_google_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Usuarios"
    ADD CONSTRAINT "Usuarios_google_id_key" UNIQUE (google_id);


--
-- Name: Usuarios Usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Usuarios"
    ADD CONSTRAINT "Usuarios_pkey" PRIMARY KEY (id);


--
-- Name: Usuarios_roles Usuarios_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Usuarios_roles"
    ADD CONSTRAINT "Usuarios_roles_pkey" PRIMARY KEY (user_id, role_id);


--
-- Name: Vacantes Vacantes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Vacantes"
    ADD CONSTRAINT "Vacantes_pkey" PRIMARY KEY (id);


--
-- Name: VisitaArchivo VisitaArchivo_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."VisitaArchivo"
    ADD CONSTRAINT "VisitaArchivo_pkey" PRIMARY KEY (id);


--
-- Name: Visita Visita_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Visita"
    ADD CONSTRAINT "Visita_pkey" PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_token_hash_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_token_hash_key UNIQUE (token_hash);


--
-- Name: candidato_habilidad_blandas_candidato_id_habilidad_blanda_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX candidato_habilidad_blandas_candidato_id_habilidad_blanda_id ON public."Candidato_habilidad_blandas" USING btree (candidato_id, habilidad_blanda_id);


--
-- Name: candidato_idiomas_candidato_id_idioma_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX candidato_idiomas_candidato_id_idioma_id ON public."Candidato_idiomas" USING btree (candidato_id, idioma_id);


--
-- Name: candidato_perfils_candidato_id_perfil_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX candidato_perfils_candidato_id_perfil_id ON public."Candidato_perfils" USING btree (candidato_id, perfil_id);


--
-- Name: entrega_informe_version_unica; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX entrega_informe_version_unica ON public."EntregaInforme" USING btree (practica_practicante_id, practica_requisito_documento_id, version);


--
-- Name: grupo_candidatos_grupo_id_candidato_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX grupo_candidatos_grupo_id_candidato_id ON public."GrupoCandidatos" USING btree (grupo_id, candidato_id);


--
-- Name: idx_archivos_public_id_archivado; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_archivos_public_id_archivado ON public."Archivos" USING btree (public_id) WHERE (archivado = true);


--
-- Name: idx_periodo_respaldos_estado_compresion; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_periodo_respaldos_estado_compresion ON public."PeriodoRespaldos" USING btree (estado_compresion);


--
-- Name: idx_periodo_respaldos_estado_subida; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_periodo_respaldos_estado_subida ON public."PeriodoRespaldos" USING btree (estado_subida);


--
-- Name: practica_encuesta_practica_id_plantilla_encuesta_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX practica_encuesta_practica_id_plantilla_encuesta_id ON public."PracticaEncuesta" USING btree (practica_id, plantilla_encuesta_id);


--
-- Name: practica_informe_practica_id_tipo_informe_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX practica_informe_practica_id_tipo_informe_id ON public."PracticaInforme" USING btree (practica_id, tipo_informe_id);


--
-- Name: practica_practicante_practica_id_practicante_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX practica_practicante_practica_id_practicante_id ON public."PracticaPracticante" USING btree (practica_id, practicante_id);


--
-- Name: practica_requisito_documento_unico; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX practica_requisito_documento_unico ON public."PracticaRequisitoDocumento" USING btree (practica_id, tipo_requisito_documento_id);


--
-- Name: respuesta_encuesta_usuario_id_practica_encuesta_id_practicante_; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX respuesta_encuesta_usuario_id_practica_encuesta_id_practicante_ ON public."RespuestaEncuesta" USING btree (usuario_id, practica_encuesta_id, practicante_id);


--
-- Name: revision_informe_entrega_informe_id_usuario_revision_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX revision_informe_entrega_informe_id_usuario_revision_id ON public."RevisionInforme" USING btree (entrega_informe_id, usuario_revision_id);


--
-- Name: usuarios_roles_user_id_role_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX usuarios_roles_user_id_role_id ON public."Usuarios_roles" USING btree (user_id, role_id);


--
-- Name: AperturaVacantes AperturaVacantes_practica_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."AperturaVacantes"
    ADD CONSTRAINT "AperturaVacantes_practica_id_fkey" FOREIGN KEY (practica_id) REFERENCES public."Practicas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: AperturaVacantes AperturaVacantes_tutorEmpresa_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."AperturaVacantes"
    ADD CONSTRAINT "AperturaVacantes_tutorEmpresa_id_fkey" FOREIGN KEY ("tutorEmpresa_id") REFERENCES public."TutorEmpresas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: AperturaVacantes AperturaVacantes_vacante_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."AperturaVacantes"
    ADD CONSTRAINT "AperturaVacantes_vacante_id_fkey" FOREIGN KEY (vacante_id) REFERENCES public."Vacantes"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Candidato_habilidad_blandas Candidato_habilidad_blandas_candidato_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidato_habilidad_blandas"
    ADD CONSTRAINT "Candidato_habilidad_blandas_candidato_id_fkey" FOREIGN KEY (candidato_id) REFERENCES public."Candidatos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Candidato_habilidad_blandas Candidato_habilidad_blandas_habilidad_blanda_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidato_habilidad_blandas"
    ADD CONSTRAINT "Candidato_habilidad_blandas_habilidad_blanda_id_fkey" FOREIGN KEY (habilidad_blanda_id) REFERENCES public."HabilidadBlandas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Candidato_idiomas Candidato_idiomas_candidato_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidato_idiomas"
    ADD CONSTRAINT "Candidato_idiomas_candidato_id_fkey" FOREIGN KEY (candidato_id) REFERENCES public."Candidatos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Candidato_idiomas Candidato_idiomas_idioma_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidato_idiomas"
    ADD CONSTRAINT "Candidato_idiomas_idioma_id_fkey" FOREIGN KEY (idioma_id) REFERENCES public."Idiomas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Candidato_perfils Candidato_perfils_candidato_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidato_perfils"
    ADD CONSTRAINT "Candidato_perfils_candidato_id_fkey" FOREIGN KEY (candidato_id) REFERENCES public."Candidatos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Candidato_perfils Candidato_perfils_perfil_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidato_perfils"
    ADD CONSTRAINT "Candidato_perfils_perfil_id_fkey" FOREIGN KEY (perfil_id) REFERENCES public."Perfils"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Candidatos Candidatos_hoja_vida_archivo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidatos"
    ADD CONSTRAINT "Candidatos_hoja_vida_archivo_id_fkey" FOREIGN KEY (hoja_vida_archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Candidatos Candidatos_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Candidatos"
    ADD CONSTRAINT "Candidatos_usuario_id_fkey" FOREIGN KEY (usuario_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Convenios Convenios_archivo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Convenios"
    ADD CONSTRAINT "Convenios_archivo_id_fkey" FOREIGN KEY (archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Convenios Convenios_empresa_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Convenios"
    ADD CONSTRAINT "Convenios_empresa_id_fkey" FOREIGN KEY (empresa_id) REFERENCES public."Empresas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EmpresaRequisitoDocumento EmpresaRequisitoDocumento_archivo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EmpresaRequisitoDocumento"
    ADD CONSTRAINT "EmpresaRequisitoDocumento_archivo_id_fkey" FOREIGN KEY (archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: EmpresaRequisitoDocumento EmpresaRequisitoDocumento_empresa_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EmpresaRequisitoDocumento"
    ADD CONSTRAINT "EmpresaRequisitoDocumento_empresa_id_fkey" FOREIGN KEY (empresa_id) REFERENCES public."Empresas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EmpresaRequisitoDocumento EmpresaRequisitoDocumento_tipo_requisito_documento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EmpresaRequisitoDocumento"
    ADD CONSTRAINT "EmpresaRequisitoDocumento_tipo_requisito_documento_id_fkey" FOREIGN KEY (tipo_requisito_documento_id) REFERENCES public."TipoRequisitoDocumento"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Empresas Empresas_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Empresas"
    ADD CONSTRAINT "Empresas_usuario_id_fkey" FOREIGN KEY (usuario_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EntregaInforme EntregaInforme_archivo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EntregaInforme"
    ADD CONSTRAINT "EntregaInforme_archivo_id_fkey" FOREIGN KEY (archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: EntregaInforme EntregaInforme_practica_practicante_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EntregaInforme"
    ADD CONSTRAINT "EntregaInforme_practica_practicante_id_fkey" FOREIGN KEY (practica_practicante_id) REFERENCES public."PracticaPracticante"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EntregaInforme EntregaInforme_practica_requisito_documento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EntregaInforme"
    ADD CONSTRAINT "EntregaInforme_practica_requisito_documento_id_fkey" FOREIGN KEY (practica_requisito_documento_id) REFERENCES public."PracticaRequisitoDocumento"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EntregaInforme EntregaInforme_tutor_docente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EntregaInforme"
    ADD CONSTRAINT "EntregaInforme_tutor_docente_id_fkey" FOREIGN KEY (tutor_docente_id) REFERENCES public."TutorDocentes"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: EntregaInforme EntregaInforme_tutor_empresarial_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."EntregaInforme"
    ADD CONSTRAINT "EntregaInforme_tutor_empresarial_id_fkey" FOREIGN KEY (tutor_empresarial_id) REFERENCES public."TutorEmpresas"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: FechaPropuestaVisita FechaPropuestaVisita_solicitud_visita_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."FechaPropuestaVisita"
    ADD CONSTRAINT "FechaPropuestaVisita_solicitud_visita_id_fkey" FOREIGN KEY (solicitud_visita_id) REFERENCES public."SolicitudVisita"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: FechaPropuestaVisita FechaPropuestaVisita_usuario_propone_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."FechaPropuestaVisita"
    ADD CONSTRAINT "FechaPropuestaVisita_usuario_propone_id_fkey" FOREIGN KEY (usuario_propone_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: GrupoCandidatos GrupoCandidatos_candidato_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."GrupoCandidatos"
    ADD CONSTRAINT "GrupoCandidatos_candidato_id_fkey" FOREIGN KEY (candidato_id) REFERENCES public."Candidatos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: GrupoCandidatos GrupoCandidatos_grupo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."GrupoCandidatos"
    ADD CONSTRAINT "GrupoCandidatos_grupo_id_fkey" FOREIGN KEY (grupo_id) REFERENCES public."Grupos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Grupos Grupos_practica_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Grupos"
    ADD CONSTRAINT "Grupos_practica_id_fkey" FOREIGN KEY (practica_id) REFERENCES public."Practicas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Grupos Grupos_tutorDocente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Grupos"
    ADD CONSTRAINT "Grupos_tutorDocente_id_fkey" FOREIGN KEY ("tutorDocente_id") REFERENCES public."TutorDocentes"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: HistorialAperturaVacantes HistorialAperturaVacantes_apertura_vacante_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."HistorialAperturaVacantes"
    ADD CONSTRAINT "HistorialAperturaVacantes_apertura_vacante_id_fkey" FOREIGN KEY (apertura_vacante_id) REFERENCES public."AperturaVacantes"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Historial_Convenios Historial_Convenios_archivo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Historial_Convenios"
    ADD CONSTRAINT "Historial_Convenios_archivo_id_fkey" FOREIGN KEY (archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Historial_Convenios Historial_Convenios_convenio_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Historial_Convenios"
    ADD CONSTRAINT "Historial_Convenios_convenio_id_fkey" FOREIGN KEY (convenio_id) REFERENCES public."Convenios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Historial_Convenios Historial_Convenios_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Historial_Convenios"
    ADD CONSTRAINT "Historial_Convenios_usuario_id_fkey" FOREIGN KEY (usuario_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Municipios Municipios_departamento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Municipios"
    ADD CONSTRAINT "Municipios_departamento_id_fkey" FOREIGN KEY (departamento_id) REFERENCES public."Departamentos"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Notificaciones Notificaciones_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Notificaciones"
    ADD CONSTRAINT "Notificaciones_usuario_id_fkey" FOREIGN KEY (usuario_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: OpcionesPregunta OpcionesPregunta_pregunta_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."OpcionesPregunta"
    ADD CONSTRAINT "OpcionesPregunta_pregunta_id_fkey" FOREIGN KEY (pregunta_id) REFERENCES public."Pregunta"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PerfilVacantes PerfilVacantes_perfil_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PerfilVacantes"
    ADD CONSTRAINT "PerfilVacantes_perfil_id_fkey" FOREIGN KEY (perfil_id) REFERENCES public."Perfils"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PerfilVacantes PerfilVacantes_vacante_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PerfilVacantes"
    ADD CONSTRAINT "PerfilVacantes_vacante_id_fkey" FOREIGN KEY (vacante_id) REFERENCES public."Vacantes"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PeriodoPlantillas PeriodoPlantillas_periodo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PeriodoPlantillas"
    ADD CONSTRAINT "PeriodoPlantillas_periodo_id_fkey" FOREIGN KEY (periodo_id) REFERENCES public."Periodos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PeriodoPlantillas PeriodoPlantillas_plantilla_encuesta_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PeriodoPlantillas"
    ADD CONSTRAINT "PeriodoPlantillas_plantilla_encuesta_id_fkey" FOREIGN KEY (plantilla_encuesta_id) REFERENCES public."PlantillaEncuesta"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PeriodoRespaldos PeriodoRespaldos_periodo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PeriodoRespaldos"
    ADD CONSTRAINT "PeriodoRespaldos_periodo_id_fkey" FOREIGN KEY (periodo_id) REFERENCES public."Periodos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PlantillaEncuesta PlantillaEncuesta_rol_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PlantillaEncuesta"
    ADD CONSTRAINT "PlantillaEncuesta_rol_id_fkey" FOREIGN KEY (rol_id) REFERENCES public."Roles"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Postulacions Postulacions_aperturaVacante_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Postulacions"
    ADD CONSTRAINT "Postulacions_aperturaVacante_id_fkey" FOREIGN KEY ("aperturaVacante_id") REFERENCES public."AperturaVacantes"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Postulacions Postulacions_candidato_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Postulacions"
    ADD CONSTRAINT "Postulacions_candidato_id_fkey" FOREIGN KEY (candidato_id) REFERENCES public."Candidatos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PracticaEncuesta PracticaEncuesta_plantilla_encuesta_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaEncuesta"
    ADD CONSTRAINT "PracticaEncuesta_plantilla_encuesta_id_fkey" FOREIGN KEY (plantilla_encuesta_id) REFERENCES public."PlantillaEncuesta"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PracticaEncuesta PracticaEncuesta_practica_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaEncuesta"
    ADD CONSTRAINT "PracticaEncuesta_practica_id_fkey" FOREIGN KEY (practica_id) REFERENCES public."Practicas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PracticaInforme PracticaInforme_practica_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaInforme"
    ADD CONSTRAINT "PracticaInforme_practica_id_fkey" FOREIGN KEY (practica_id) REFERENCES public."Practicas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PracticaInforme PracticaInforme_tipo_informe_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaInforme"
    ADD CONSTRAINT "PracticaInforme_tipo_informe_id_fkey" FOREIGN KEY (tipo_informe_id) REFERENCES public."TipoInforme"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PracticaPracticante PracticaPracticante_certificado_archivo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaPracticante"
    ADD CONSTRAINT "PracticaPracticante_certificado_archivo_id_fkey" FOREIGN KEY (certificado_archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: PracticaPracticante PracticaPracticante_certificado_subido_por_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaPracticante"
    ADD CONSTRAINT "PracticaPracticante_certificado_subido_por_fkey" FOREIGN KEY (certificado_subido_por) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: PracticaPracticante PracticaPracticante_practica_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaPracticante"
    ADD CONSTRAINT "PracticaPracticante_practica_id_fkey" FOREIGN KEY (practica_id) REFERENCES public."Practicas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PracticaPracticante PracticaPracticante_practicante_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaPracticante"
    ADD CONSTRAINT "PracticaPracticante_practicante_id_fkey" FOREIGN KEY (practicante_id) REFERENCES public."Practicante"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PracticaRequisitoDocumentoSubidos PracticaRequisitoDocumentoSub_practica_requisito_documento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaRequisitoDocumentoSubidos"
    ADD CONSTRAINT "PracticaRequisitoDocumentoSub_practica_requisito_documento_fkey" FOREIGN KEY (practica_requisito_documento_id) REFERENCES public."PracticaRequisitoDocumento"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PracticaRequisitoDocumentoSubidos PracticaRequisitoDocumentoSubidos_archivo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaRequisitoDocumentoSubidos"
    ADD CONSTRAINT "PracticaRequisitoDocumentoSubidos_archivo_id_fkey" FOREIGN KEY (archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PracticaRequisitoDocumentoSubidos PracticaRequisitoDocumentoSubidos_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaRequisitoDocumentoSubidos"
    ADD CONSTRAINT "PracticaRequisitoDocumentoSubidos_usuario_id_fkey" FOREIGN KEY (usuario_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PracticaRequisitoDocumentoSubidos PracticaRequisitoDocumentoSubidos_usuario_revision_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaRequisitoDocumentoSubidos"
    ADD CONSTRAINT "PracticaRequisitoDocumentoSubidos_usuario_revision_id_fkey" FOREIGN KEY (usuario_revision_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: PracticaRequisitoDocumento PracticaRequisitoDocumento_practica_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaRequisitoDocumento"
    ADD CONSTRAINT "PracticaRequisitoDocumento_practica_id_fkey" FOREIGN KEY (practica_id) REFERENCES public."Practicas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: PracticaRequisitoDocumento PracticaRequisitoDocumento_tipo_requisito_documento_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."PracticaRequisitoDocumento"
    ADD CONSTRAINT "PracticaRequisitoDocumento_tipo_requisito_documento_id_fkey" FOREIGN KEY (tipo_requisito_documento_id) REFERENCES public."TipoRequisitoDocumento"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Practicante Practicante_candidato_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Practicante"
    ADD CONSTRAINT "Practicante_candidato_id_fkey" FOREIGN KEY (candidato_id) REFERENCES public."Candidatos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Practicante Practicante_codigoDepResidencia_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Practicante"
    ADD CONSTRAINT "Practicante_codigoDepResidencia_fkey" FOREIGN KEY ("codigoDepResidencia") REFERENCES public."Departamentos"(codigo) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Practicante.codigoMunResidencia: sin FK a Municipios(codigo) porque el codigo de municipio
-- se repite entre departamentos (la unicidad es (departamento_id, codigo)).
--

--
-- Name: Practicas Practicas_archivo_arl_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Practicas"
    ADD CONSTRAINT "Practicas_archivo_arl_id_fkey" FOREIGN KEY (archivo_arl_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Practicas Practicas_periodo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Practicas"
    ADD CONSTRAINT "Practicas_periodo_id_fkey" FOREIGN KEY (periodo_id) REFERENCES public."Periodos"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Pregunta Pregunta_plantilla_encuesta_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Pregunta"
    ADD CONSTRAINT "Pregunta_plantilla_encuesta_id_fkey" FOREIGN KEY (plantilla_encuesta_id) REFERENCES public."PlantillaEncuesta"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: RespuestaEncuesta RespuestaEncuesta_practica_encuesta_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RespuestaEncuesta"
    ADD CONSTRAINT "RespuestaEncuesta_practica_encuesta_id_fkey" FOREIGN KEY (practica_encuesta_id) REFERENCES public."PracticaEncuesta"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: RespuestaEncuesta RespuestaEncuesta_practicante_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RespuestaEncuesta"
    ADD CONSTRAINT "RespuestaEncuesta_practicante_id_fkey" FOREIGN KEY (practicante_id) REFERENCES public."Practicante"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: RespuestaEncuesta RespuestaEncuesta_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RespuestaEncuesta"
    ADD CONSTRAINT "RespuestaEncuesta_usuario_id_fkey" FOREIGN KEY (usuario_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: RespuestaPregunta RespuestaPregunta_pregunta_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RespuestaPregunta"
    ADD CONSTRAINT "RespuestaPregunta_pregunta_id_fkey" FOREIGN KEY (pregunta_id) REFERENCES public."Pregunta"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: RespuestaPregunta RespuestaPregunta_respuesta_encuesta_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RespuestaPregunta"
    ADD CONSTRAINT "RespuestaPregunta_respuesta_encuesta_id_fkey" FOREIGN KEY (respuesta_encuesta_id) REFERENCES public."RespuestaEncuesta"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: RetiroPracticante RetiroPracticante_archivo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RetiroPracticante"
    ADD CONSTRAINT "RetiroPracticante_archivo_id_fkey" FOREIGN KEY (archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: RetiroPracticante RetiroPracticante_practica_practicante_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RetiroPracticante"
    ADD CONSTRAINT "RetiroPracticante_practica_practicante_id_fkey" FOREIGN KEY (practica_practicante_id) REFERENCES public."PracticaPracticante"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: RetiroPracticante RetiroPracticante_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RetiroPracticante"
    ADD CONSTRAINT "RetiroPracticante_usuario_id_fkey" FOREIGN KEY (usuario_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE;


--
-- Name: RevisionInforme RevisionInforme_entrega_informe_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RevisionInforme"
    ADD CONSTRAINT "RevisionInforme_entrega_informe_id_fkey" FOREIGN KEY (entrega_informe_id) REFERENCES public."EntregaInforme"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: RevisionInforme RevisionInforme_usuario_revision_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."RevisionInforme"
    ADD CONSTRAINT "RevisionInforme_usuario_revision_id_fkey" FOREIGN KEY (usuario_revision_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: SolicitudVisitaFecha SolicitudVisitaFecha_solicitud_visita_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisitaFecha"
    ADD CONSTRAINT "SolicitudVisitaFecha_solicitud_visita_id_fkey" FOREIGN KEY (solicitud_visita_id) REFERENCES public."SolicitudVisita"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: SolicitudVisitaPracticante SolicitudVisitaPracticante_practica_practicante_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisitaPracticante"
    ADD CONSTRAINT "SolicitudVisitaPracticante_practica_practicante_id_fkey" FOREIGN KEY (practica_practicante_id) REFERENCES public."PracticaPracticante"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: SolicitudVisitaPracticante SolicitudVisitaPracticante_solicitud_visita_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisitaPracticante"
    ADD CONSTRAINT "SolicitudVisitaPracticante_solicitud_visita_id_fkey" FOREIGN KEY (solicitud_visita_id) REFERENCES public."SolicitudVisita"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: SolicitudVisita SolicitudVisita_empresa_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisita"
    ADD CONSTRAINT "SolicitudVisita_empresa_id_fkey" FOREIGN KEY (empresa_id) REFERENCES public."Empresas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: SolicitudVisita SolicitudVisita_tutor_docente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisita"
    ADD CONSTRAINT "SolicitudVisita_tutor_docente_id_fkey" FOREIGN KEY (tutor_docente_id) REFERENCES public."TutorDocentes"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: SolicitudVisita SolicitudVisita_usuario_respuesta_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."SolicitudVisita"
    ADD CONSTRAINT "SolicitudVisita_usuario_respuesta_id_fkey" FOREIGN KEY (usuario_respuesta_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: TipoInforme TipoInforme_archivo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TipoInforme"
    ADD CONSTRAINT "TipoInforme_archivo_id_fkey" FOREIGN KEY (archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: TipoRequisitoDocumento TipoRequisitoDocumento_archivo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TipoRequisitoDocumento"
    ADD CONSTRAINT "TipoRequisitoDocumento_archivo_id_fkey" FOREIGN KEY (archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: TipoRequisitoDocumento TipoRequisitoDocumento_rol_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TipoRequisitoDocumento"
    ADD CONSTRAINT "TipoRequisitoDocumento_rol_id_fkey" FOREIGN KEY (rol_id) REFERENCES public."Roles"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: TutorDocentes TutorDocentes_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TutorDocentes"
    ADD CONSTRAINT "TutorDocentes_usuario_id_fkey" FOREIGN KEY (usuario_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: TutorEmpresas TutorEmpresas_empresa_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TutorEmpresas"
    ADD CONSTRAINT "TutorEmpresas_empresa_id_fkey" FOREIGN KEY (empresa_id) REFERENCES public."Empresas"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: TutorEmpresas TutorEmpresas_usuario_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."TutorEmpresas"
    ADD CONSTRAINT "TutorEmpresas_usuario_id_fkey" FOREIGN KEY (usuario_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Usuarios_roles Usuarios_roles_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Usuarios_roles"
    ADD CONSTRAINT "Usuarios_roles_role_id_fkey" FOREIGN KEY (role_id) REFERENCES public."Roles"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Usuarios_roles Usuarios_roles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Usuarios_roles"
    ADD CONSTRAINT "Usuarios_roles_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Vacantes Vacantes_convenio_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Vacantes"
    ADD CONSTRAINT "Vacantes_convenio_id_fkey" FOREIGN KEY (convenio_id) REFERENCES public."Convenios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: VisitaArchivo VisitaArchivo_archivo_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."VisitaArchivo"
    ADD CONSTRAINT "VisitaArchivo_archivo_id_fkey" FOREIGN KEY (archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: VisitaArchivo VisitaArchivo_visita_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."VisitaArchivo"
    ADD CONSTRAINT "VisitaArchivo_visita_id_fkey" FOREIGN KEY (visita_id) REFERENCES public."Visita"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Visita Visita_solicitud_visita_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."Visita"
    ADD CONSTRAINT "Visita_solicitud_visita_id_fkey" FOREIGN KEY (solicitud_visita_id) REFERENCES public."SolicitudVisita"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: password_reset_tokens password_reset_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES public."Usuarios"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: AperturaVacantes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."AperturaVacantes" ENABLE ROW LEVEL SECURITY;

--
-- Name: Archivos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Archivos" ENABLE ROW LEVEL SECURITY;

--
-- Name: Candidato_habilidad_blandas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Candidato_habilidad_blandas" ENABLE ROW LEVEL SECURITY;

--
-- Name: Candidato_idiomas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Candidato_idiomas" ENABLE ROW LEVEL SECURITY;

--
-- Name: Candidato_perfils; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Candidato_perfils" ENABLE ROW LEVEL SECURITY;

--
-- Name: Candidatos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Candidatos" ENABLE ROW LEVEL SECURITY;

--
-- Name: Convenios; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Convenios" ENABLE ROW LEVEL SECURITY;

--
-- Name: Departamentos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Departamentos" ENABLE ROW LEVEL SECURITY;

--
-- Name: EmpresaRequisitoDocumento; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."EmpresaRequisitoDocumento" ENABLE ROW LEVEL SECURITY;

--
-- Name: Empresas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Empresas" ENABLE ROW LEVEL SECURITY;

--
-- Name: EntregaInforme; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."EntregaInforme" ENABLE ROW LEVEL SECURITY;

--
-- Name: FechaPropuestaVisita; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."FechaPropuestaVisita" ENABLE ROW LEVEL SECURITY;

--
-- Name: GrupoCandidatos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."GrupoCandidatos" ENABLE ROW LEVEL SECURITY;

--
-- Name: Grupos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Grupos" ENABLE ROW LEVEL SECURITY;

--
-- Name: HabilidadBlandas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."HabilidadBlandas" ENABLE ROW LEVEL SECURITY;

--
-- Name: HistorialAperturaVacantes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."HistorialAperturaVacantes" ENABLE ROW LEVEL SECURITY;

--
-- Name: Historial_Convenios; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Historial_Convenios" ENABLE ROW LEVEL SECURITY;

--
-- Name: Idiomas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Idiomas" ENABLE ROW LEVEL SECURITY;

--
-- Name: Municipios; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Municipios" ENABLE ROW LEVEL SECURITY;

--
-- Name: Notificaciones; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Notificaciones" ENABLE ROW LEVEL SECURITY;

--
-- Name: OpcionesPregunta; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."OpcionesPregunta" ENABLE ROW LEVEL SECURITY;

--
-- Name: PerfilVacantes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."PerfilVacantes" ENABLE ROW LEVEL SECURITY;

--
-- Name: Perfils; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Perfils" ENABLE ROW LEVEL SECURITY;

--
-- Name: PeriodoPlantillas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."PeriodoPlantillas" ENABLE ROW LEVEL SECURITY;

--
-- Name: PeriodoRespaldos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."PeriodoRespaldos" ENABLE ROW LEVEL SECURITY;

--
-- Name: Periodos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Periodos" ENABLE ROW LEVEL SECURITY;

--
-- Name: PlantillaEncuesta; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."PlantillaEncuesta" ENABLE ROW LEVEL SECURITY;

--
-- Name: Postulacions; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Postulacions" ENABLE ROW LEVEL SECURITY;

--
-- Name: PracticaEncuesta; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."PracticaEncuesta" ENABLE ROW LEVEL SECURITY;

--
-- Name: PracticaInforme; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."PracticaInforme" ENABLE ROW LEVEL SECURITY;

--
-- Name: PracticaPracticante; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."PracticaPracticante" ENABLE ROW LEVEL SECURITY;

--
-- Name: PracticaRequisitoDocumento; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."PracticaRequisitoDocumento" ENABLE ROW LEVEL SECURITY;

--
-- Name: PracticaRequisitoDocumentoSubidos; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."PracticaRequisitoDocumentoSubidos" ENABLE ROW LEVEL SECURITY;

--
-- Name: Practicante; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Practicante" ENABLE ROW LEVEL SECURITY;

--
-- Name: Practicas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Practicas" ENABLE ROW LEVEL SECURITY;

--
-- Name: Pregunta; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Pregunta" ENABLE ROW LEVEL SECURITY;

--
-- Name: RespuestaEncuesta; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."RespuestaEncuesta" ENABLE ROW LEVEL SECURITY;

--
-- Name: RespuestaPregunta; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."RespuestaPregunta" ENABLE ROW LEVEL SECURITY;

--
-- Name: RetiroPracticante; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."RetiroPracticante" ENABLE ROW LEVEL SECURITY;

--
-- Name: RevisionInforme; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."RevisionInforme" ENABLE ROW LEVEL SECURITY;

--
-- Name: Roles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Roles" ENABLE ROW LEVEL SECURITY;

--
-- Name: SolicitudVisita; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."SolicitudVisita" ENABLE ROW LEVEL SECURITY;

--
-- Name: SolicitudVisitaFecha; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."SolicitudVisitaFecha" ENABLE ROW LEVEL SECURITY;

--
-- Name: SolicitudVisitaPracticante; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."SolicitudVisitaPracticante" ENABLE ROW LEVEL SECURITY;

--
-- Name: TipoInforme; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."TipoInforme" ENABLE ROW LEVEL SECURITY;

--
-- Name: TipoRequisitoDocumento; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."TipoRequisitoDocumento" ENABLE ROW LEVEL SECURITY;

--
-- Name: TutorDocentes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."TutorDocentes" ENABLE ROW LEVEL SECURITY;

--
-- Name: TutorEmpresas; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."TutorEmpresas" ENABLE ROW LEVEL SECURITY;

--
-- Name: Usuarios; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Usuarios" ENABLE ROW LEVEL SECURITY;

--
-- Name: Usuarios_roles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Usuarios_roles" ENABLE ROW LEVEL SECURITY;

--
-- Name: Vacantes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Vacantes" ENABLE ROW LEVEL SECURITY;

--
-- Name: Visita; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."Visita" ENABLE ROW LEVEL SECURITY;

--
-- Name: VisitaArchivo; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public."VisitaArchivo" ENABLE ROW LEVEL SECURITY;

--
-- Name: password_reset_tokens; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.password_reset_tokens ENABLE ROW LEVEL SECURITY;

--
-- PostgreSQL database dump complete
--


ALTER TABLE public."TipoRequisitoDocumento" DROP CONSTRAINT "TipoRequisitoDocumento_archivo_id_fkey";
--
-- PostgreSQL database dump
--


-- Dumped from database version 17.12
-- Dumped by pg_dump version 17.12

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
-- Data for Name: Departamentos; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (1, 5, 'ANTIOQUIA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (2, 8, 'ATLANTICO');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (3, 11, 'BOGOTA D.C.');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (4, 13, 'BOLIVAR');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (5, 15, 'BOYACA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (6, 17, 'CALDAS');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (7, 18, 'CAQUETA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (8, 19, 'CAUCA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (9, 20, 'CESAR');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (10, 23, 'CORDOBA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (11, 25, 'CUNDINAMARCA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (12, 27, 'CHOCO');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (13, 41, 'HUILA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (14, 44, 'LA GUAJIRA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (15, 47, 'MAGDALENA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (16, 50, 'META');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (17, 52, 'NARIÑO');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (18, 54, 'NORTE DE SANTANDER');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (19, 63, 'QUINDIO');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (20, 66, 'RISARALDA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (21, 68, 'SANTANDER');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (22, 70, 'SUCRE');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (23, 73, 'TOLIMA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (24, 76, 'VALLE');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (25, 81, 'ARAUCA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (26, 85, 'CASANARE');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (27, 86, 'PUTUMAYO');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (28, 88, 'SAN ANDRES');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (29, 91, 'AMAZONAS');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (30, 94, 'GUAINIA');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (31, 95, 'GUAVIARE');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (32, 97, 'VAUPES');
INSERT INTO public."Departamentos" (id, codigo, nombre) VALUES (33, 99, 'VICHADA');


--
-- Data for Name: HabilidadBlandas; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (1, 'Creativo', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (2, 'Innovador', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (3, 'Comunicación', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (4, 'Trabajo en equipo', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (5, 'Liderazgo', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (6, 'Responsabilidad', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (7, 'Adaptabilidad', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (8, 'Pensamiento crítico', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (9, 'Resolución de problemas', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (10, 'Proactividad', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (11, 'Empatía', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (12, 'Organización', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (13, 'Gestión del tiempo', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (14, 'Toma de decisiones', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (15, 'Inteligencia emocional', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (16, 'Capacidad de aprendizaje', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (17, 'Negociación', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (18, 'Escucha activa', NULL);
INSERT INTO public."HabilidadBlandas" (id, nombre, descripcion) VALUES (19, 'Flexibilidad', NULL);


--
-- Data for Name: Idiomas; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public."Idiomas" (id, nombre) VALUES (23, 'Español');
INSERT INTO public."Idiomas" (id, nombre) VALUES (24, 'Inglés');
INSERT INTO public."Idiomas" (id, nombre) VALUES (25, 'Francés');
INSERT INTO public."Idiomas" (id, nombre) VALUES (26, 'Portugués');
INSERT INTO public."Idiomas" (id, nombre) VALUES (27, 'Alemán');
INSERT INTO public."Idiomas" (id, nombre) VALUES (28, 'Italiano');
INSERT INTO public."Idiomas" (id, nombre) VALUES (29, 'Chino');
INSERT INTO public."Idiomas" (id, nombre) VALUES (30, 'Japonés');
INSERT INTO public."Idiomas" (id, nombre) VALUES (31, 'Coreano');
INSERT INTO public."Idiomas" (id, nombre) VALUES (32, 'Ruso');
INSERT INTO public."Idiomas" (id, nombre) VALUES (33, 'Árabe');


--
-- Data for Name: Municipios; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1, 2, 'ABEJORRAL', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (2, 4, 'ABRIAQUI', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (3, 21, 'ALEJANDRIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (4, 30, 'AMAGA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (5, 31, 'AMALFI', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (6, 34, 'ANDES', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (7, 36, 'ANGELOPOLIS', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (8, 38, 'ANGOSTURA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (9, 40, 'ANORI', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (10, 42, 'ANTIOQUIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (11, 44, 'ANZA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (12, 45, 'APARTADO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (13, 51, 'ARBOLETES', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (14, 55, 'ARGELIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (15, 59, 'ARMENIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (16, 79, 'BARBOSA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (17, 88, 'BELLO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (18, 86, 'BELMIRA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (19, 91, 'BETANIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (20, 93, 'BETULIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (21, 101, 'BOLIVAR', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (22, 107, 'BRICEÑO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (23, 113, 'BURITICA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (24, 120, 'CACERES', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (25, 125, 'CAICEDO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (26, 129, 'CALDAS', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (27, 134, 'CAMPAMENTO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (28, 138, 'CAÑASGORDAS', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (29, 142, 'CARACOLI', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (30, 145, 'CARAMANTA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (31, 147, 'CAREPA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (32, 148, 'CARMEN DE VIBORAL', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (33, 150, 'CAROLINA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (34, 154, 'CAUCASIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (35, 172, 'CHIGORODO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (36, 190, 'CISNEROS', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (37, 197, 'COCORNA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (38, 206, 'CONCEPCION', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (39, 209, 'CONCORDIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (40, 212, 'COPACABANA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (41, 234, 'DABEIBA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (42, 237, 'DON MATIAS', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (43, 240, 'EBEJICO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (44, 250, 'EL BAGRE', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (45, 264, 'ENTRERRIOS', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (46, 266, 'ENVIGADO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (47, 282, 'FREDONIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (48, 284, 'FRONTINO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (49, 306, 'GIRALDO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (50, 308, 'GIRARDOTA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (51, 310, 'GOMEZ PLATA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (52, 313, 'GRANADA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (53, 315, 'GUADALUPE', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (54, 318, 'GUARNE', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (55, 321, 'GUATAPE', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (56, 347, 'HELICONIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (57, 353, 'HISPANIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (58, 360, 'ITAGUI', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (59, 361, 'ITUANGO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (60, 364, 'JARDIN', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (61, 368, 'JERICO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (62, 376, 'LA CEJA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (63, 380, 'LA ESTRELLA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (64, 390, 'LA PINTADA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (65, 999, 'LA PINTADA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (66, 400, 'LA UNION', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (67, 411, 'LIBORINA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (68, 425, 'MACEO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (69, 440, 'MARINILLA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (70, 1, 'MEDELLIN', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (71, 467, 'MONTEBELLO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (72, 475, 'MURINDO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (73, 480, 'MUTATA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (74, 483, 'NARIÑO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (75, 495, 'NECHI', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (76, 490, 'NECOCLI', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (77, 501, 'OLAYA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (78, 541, 'PEÑOL', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (79, 543, 'PEQUE', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (80, 585, 'PTO NARE (LA MAGDALENA)', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (81, 576, 'PUEBLORRICO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (82, 579, 'PUERTO BERRIO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (83, 591, 'PUERTO TRIUNFO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (84, 604, 'REMEDIOS', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (85, 607, 'RETIRO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (86, 615, 'RIONEGRO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (87, 628, 'SABANALARGA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (88, 631, 'SABANETA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (89, 642, 'SALGAR', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (90, 647, 'SAN ANDRES', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (91, 649, 'SAN CARLOS', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (92, 652, 'SAN FRANCISCO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (93, 656, 'SAN JERONIMO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (94, 658, 'SAN JOSE DE LA MONTAÑA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (95, 659, 'SAN JUAN DE URABA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (96, 660, 'SAN LUIS', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (97, 664, 'SAN PEDRO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (98, 665, 'SAN PEDRO DE URABA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (99, 667, 'SAN RAFAEL', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (100, 670, 'SAN ROQUE', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (101, 674, 'SAN VICENTE', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (102, 679, 'SANTA BARBARA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (103, 686, 'SANTA ROSA DE OSOS', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (104, 690, 'SANTO DOMINGO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (105, 697, 'SANTUARIO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (106, 736, 'SEGOVIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (107, 756, 'SONSON', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (108, 761, 'SOPETRAN', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (109, 789, 'TAMESIS', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (110, 790, 'TARAZA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (111, 792, 'TARSO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (112, 809, 'TITIRIBI', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (113, 819, 'TOLEDO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (114, 837, 'TURBO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (115, 842, 'URAMITA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (116, 847, 'URRAO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (117, 854, 'VALDIVIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (118, 856, 'VALPARAISO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (119, 858, 'VEGACHI', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (120, 861, 'VENECIA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (121, 873, 'VIGIA DEL FUERTE', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (122, 885, 'YALI', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (123, 887, 'YARUMAL', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (124, 890, 'YOLOMBO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (125, 893, 'YONDO', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (126, 895, 'ZARAGOZA', 1);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (127, 78, 'BARANOA', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (128, 1, 'BARRANQUILLA (Distrito)', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (129, 137, 'CAMPO DE LA CRUZ', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (130, 141, 'CANDELARIA', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (131, 296, 'GALAPA', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (132, 372, 'JUAN DE ACOSTA', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (133, 421, 'LURUACO', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (134, 433, 'MALAMBO', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (135, 436, 'MANATI', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (136, 520, 'PALMAR DE VARELA', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (137, 549, 'PIOJO', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (138, 558, 'POLONUEVO', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (139, 560, 'PONEDERA', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (140, 573, 'PUERTO COLOMBIA', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (141, 606, 'REPELON', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (142, 634, 'SABANAGRANDE', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (143, 638, 'SABANALARGA', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (144, 675, 'SANTA LUCIA', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (145, 685, 'SANTO TOMAS', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (146, 758, 'SOLEDAD', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (147, 770, 'SUAN', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (148, 832, 'TUBARA', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (149, 849, 'USIACURI', 2);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (150, 1, 'BOGOTA D.C.', 3);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (151, 6, 'ACHI', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (152, 30, 'ALTOS DEL ROSARIO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (153, 42, 'ARENAL', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (154, 52, 'ARJONA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (155, 62, 'ARROYOHONDO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (156, 74, 'BARRANCO DE LOBA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (157, 140, 'CALAMAR', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (158, 160, 'CANTAGALLO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (159, 1, 'CARTAGENA (Distrito)', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (160, 188, 'CICUCO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (161, 222, 'CLEMENCIA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (162, 212, 'CORDOBA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (163, 244, 'EL CARMEN DE BOLIVAR', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (164, 248, 'EL GUAMO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (165, 268, 'EL PEÑON', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (166, 300, 'HATILLO DE LOBA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (167, 430, 'MAGANGUE', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (168, 433, 'MAHATES', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (169, 440, 'MARGARITA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (170, 442, 'MARIA LA BAJA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (171, 468, 'MOMPOS', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (172, 458, 'MONTECRISTO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (173, 473, 'MORALES', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (174, 549, 'PINILLOS', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (175, 580, 'REGIDOR', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (176, 600, 'RIO VIEJO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (177, 620, 'SAN CRISTOBAL', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (178, 647, 'SAN ESTANISLAO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (179, 650, 'SAN FERNANDO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (180, 654, 'SAN JACINTO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (181, 655, 'SAN JACINTO DEL CAUCA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (182, 657, 'SAN JUAN NEPOMUCENO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (183, 667, 'SAN MARTIN DE LOBA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (184, 670, 'SAN PABLO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (185, 673, 'SANTA CATALINA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (186, 683, 'SANTA ROSA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (187, 688, 'SANTA ROSA DEL SUR', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (188, 744, 'SIMITI', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (189, 760, 'SOPLAVIENTO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (190, 780, 'TALAIGUA NUEVO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (191, 810, 'TIQUISIO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (192, 836, 'TURBACO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (193, 838, 'TURBANA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (194, 873, 'VILLANUEVA', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (195, 894, 'ZAMBRANO', 4);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (196, 22, 'ALMEIDA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (197, 47, 'AQUITANIA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (198, 51, 'ARCABUCO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (199, 87, 'BELEN', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (200, 90, 'BERBEO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (201, 92, 'BETEITIVA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (202, 97, 'BOAVITA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (203, 104, 'BOYACA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (204, 106, 'BRICENO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (205, 109, 'BUENAVISTA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (206, 114, 'BUSBANZA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (207, 131, 'CALDAS', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (208, 135, 'CAMPOHERMOSO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (209, 162, 'CERINZA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (210, 172, 'CHINAVITA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (211, 176, 'CHIQUINQUIRA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (212, 232, 'CHIQUIZA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (213, 180, 'CHISCAS', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (214, 183, 'CHITA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (215, 185, 'CHITARAQUE', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (216, 187, 'CHIVATA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (217, 236, 'CHIVOR', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (218, 189, 'CIENEGA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (219, 204, 'COMBITA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (220, 212, 'COPER', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (221, 215, 'CORRALES', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (222, 218, 'COVARACHIA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (223, 223, 'CUBARA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (224, 224, 'CUCAITA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (225, 226, 'CUITIVA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (226, 238, 'DUITAMA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (227, 244, 'EL COCUY', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (228, 248, 'EL ESPINO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (229, 272, 'FIRAVITOBA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (230, 276, 'FLORESTA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (231, 293, 'GACHANTIVA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (232, 296, 'GAMEZA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (233, 299, 'GARAGOA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (234, 317, 'GUACAMAYAS', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (235, 322, 'GUATEQUE', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (236, 325, 'GUAYATA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (237, 332, 'GUICAN', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (238, 362, 'IZA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (239, 367, 'JENESANO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (240, 368, 'JERICO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (241, 380, 'LA CAPILLA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (242, 403, 'LA UVITA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (243, 401, 'LA VICTORIA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (244, 377, 'LABRANZAGRANDE', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (245, 425, 'MACANAL', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (246, 442, 'MARIPI', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (247, 455, 'MIRAFLORES', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (248, 464, 'MONGUA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (249, 466, 'MONGUI', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (250, 469, 'MONIQUIRA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (251, 476, 'MOTAVITA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (252, 480, 'MUZO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (253, 491, 'NOBSA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (254, 494, 'NUEVO COLON', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (255, 500, 'OICATA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (256, 507, 'OTANCHE', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (257, 511, 'PACHAVITA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (258, 514, 'PAEZ', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (259, 516, 'PAIPA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (260, 518, 'PAJARITO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (261, 522, 'PANQUEBA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (262, 531, 'PAUNA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (263, 533, 'PAYA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (264, 537, 'PAZ DE RIO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (265, 542, 'PESCA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (266, 550, 'PISVA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (267, 572, 'PUERTO BOYACA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (268, 580, 'QUIPAMA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (269, 599, 'RAMIRIQUI', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (270, 600, 'RAQUIRA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (271, 621, 'RONDON', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (272, 632, 'SABOYA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (273, 638, 'SACHICA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (274, 646, 'SAMACA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (275, 660, 'SAN EDUARDO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (276, 664, 'SAN JOSE DE PARE', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (277, 667, 'SAN LUIS DE GACENO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (278, 673, 'SAN MATEO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (279, 676, 'SAN MIGUEL DE SEMA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (280, 681, 'SAN PABLO DE BORBUR', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (281, 690, 'SANTA MARIA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (282, 693, 'SANTA ROSA DE VITERBO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (283, 696, 'SANTA SOFIA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (284, 686, 'SANTANA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (285, 720, 'SATIVANORTE', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (286, 723, 'SATIVASUR', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (287, 740, 'SIACHOQUE', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (288, 753, 'SOATA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (289, 757, 'SOCHA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (290, 755, 'SOCOTA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (291, 759, 'SOGAMOSO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (292, 761, 'SOMONDOCO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (293, 762, 'SORA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (294, 764, 'SORACA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (295, 763, 'SOTAQUIRA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (296, 774, 'SUSACON', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (297, 776, 'SUTAMARCHAN', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (298, 778, 'SUTATENZA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (299, 790, 'TASCO', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (300, 798, 'TENZA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (301, 804, 'TIBANA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (302, 806, 'TIBASOSA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (303, 808, 'TINJACA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (304, 810, 'TIPACOQUE', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (305, 814, 'TOCA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (306, 816, 'TOGUI', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (307, 820, 'TOPAGA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (308, 822, 'TOTA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (309, 1, 'TUNJA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (310, 832, 'TUNUNGUA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (311, 835, 'TURMEQUE', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (312, 837, 'TUTA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (313, 839, 'TUTASA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (314, 842, 'UMBITA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (315, 861, 'VENTAQUEMADA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (316, 407, 'VILLA DE LEYVA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (317, 879, 'VIRACACHA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (318, 897, 'ZETAQUIRA', 5);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (319, 13, 'AGUADAS', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (320, 42, 'ANSERMA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (321, 50, 'ARANZAZU', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (322, 88, 'BELALCAZAR', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (323, 174, 'CHINCHINA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (324, 272, 'FILADELFIA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (325, 380, 'LA DORADA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (326, 388, 'LA MERCED', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (327, 1, 'MANIZALES', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (328, 433, 'MANZANARES', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (329, 442, 'MARMATO', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (330, 444, 'MARQUETALIA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (331, 446, 'MARULANDA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (332, 486, 'NEIRA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (333, 495, 'NORCASIA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (334, 513, 'PACORA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (335, 524, 'PALESTINA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (336, 541, 'PENSILVANIA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (337, 614, 'RIOSUCIO', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (338, 616, 'RISARALDA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (339, 653, 'SALAMINA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (340, 662, 'SAMANA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (341, 665, 'SAN JOSÉ', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (342, 777, 'SUPIA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (343, 867, 'VICTORIA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (344, 873, 'VILLAMARIA', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (345, 877, 'VITERBO', 6);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (346, 29, 'ALBANIA', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (347, 94, 'BELEN DE LOS ANDAQUIES', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (348, 150, 'CARTAGENA DEL CHAIRA', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (349, 205, 'CURILLO', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (350, 247, 'EL DONCELLO', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (351, 256, 'EL PAUJIL', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (352, 1, 'FLORENCIA', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (353, 410, 'LA MONTAÑITA', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (354, 460, 'MILAN', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (355, 479, 'MORELIA', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (356, 592, 'PUERTO RICO', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (357, 610, 'SAN JOSE DE FRAGUA', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (358, 753, 'SAN VICENTE DEL CAGUAN', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (359, 756, 'SOLANO', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (360, 765, 'SOLANO', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (361, 785, 'SOLITA', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (362, 860, 'VALPARAISO', 7);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (363, 22, 'ALMAGUER', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (364, 50, 'ARGELIA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (365, 75, 'BALBOA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (366, 100, 'BOLIVAR', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (367, 105, 'BORDO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (368, 110, 'BUENOS AIRES', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (369, 130, 'CAJIBIO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (370, 137, 'CALDONO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (371, 142, 'CALOTO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (372, 212, 'CORINTO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (373, 256, 'EL TAMBO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (374, 290, 'FLORENCIA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (375, 318, 'GUAPI', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (376, 355, 'INZA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (377, 364, 'JAMBALO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (378, 392, 'LA SIERRA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (379, 397, 'LA VEGA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (380, 418, 'LOPEZ', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (381, 450, 'MERCADERES', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (382, 455, 'MIRANDA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (383, 473, 'MORALES', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (384, 513, 'PADILLA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (385, 517, 'PAEZ  (Belalcazar )', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (386, 532, 'PATIA  (EL BORDO)', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (387, 533, 'PIAMONTE', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (388, 548, 'PIENDAMO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (389, 1, 'POPAYAN', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (390, 573, 'PUERTO TEJADA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (391, 585, 'PURACE (Coconuco)', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (392, 622, 'ROSAS', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (393, 693, 'SAN SEBASTIAN', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (394, 701, 'SANTA ROSA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (395, 698, 'SANTANDER DE QUILICHAO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (396, 743, 'SILVIA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (397, 760, 'SOTARA (Paispamba)', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (398, 780, 'SUAREZ', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (399, 785, 'SUCRE', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (400, 807, 'TIMBIO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (401, 809, 'TIMBIQUI', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (402, 821, 'TORIBIO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (403, 824, 'TOTORO', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (404, 845, 'VILLA RICA', 8);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (405, 11, 'AGUACHICA', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (406, 13, 'AGUSTIN CODAZZI', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (407, 32, 'ASTREA', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (408, 37, 'ATANQUEZ', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (409, 45, 'BECERRIL', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (410, 60, 'BOSCONIA', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (411, 175, 'CHIMICHAGUA', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (412, 178, 'CHIRIGUANA', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (413, 228, 'CURUMANI', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (414, 238, 'EL COPEY', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (415, 250, 'EL PASO', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (416, 295, 'GAMARRA', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (417, 310, 'GONZALEZ', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (418, 383, 'LA GLORIA', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (419, 400, 'LA JAGUA DE IBIRICO', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (420, 430, 'LA MINA', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (421, 621, 'LA PAZ', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (422, 443, 'MANAURE  (Balcon Del Cesar)', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (423, 517, 'PAILITAS', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (424, 550, 'PELAYA', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (425, 570, 'PUEBLO BELLO', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (426, 614, 'RIO DE ORO', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (427, 710, 'SAN ALBERTO', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (428, 750, 'SAN DIEGO', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (429, 770, 'SAN MARTIN', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (430, 787, 'TAMALAMEQUE', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (431, 1, 'VALLEDUPAR', 9);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (432, 68, 'AYAPEL', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (433, 79, 'BUENAVISTA', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (434, 90, 'CANALETE', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (435, 162, 'CERETE', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (436, 168, 'CHIMA', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (437, 182, 'CHINU', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (438, 189, 'CIENAGA DE ORO', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (439, 300, 'COTORRA', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (440, 350, 'LA APARTADA', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (441, 417, 'LORICA', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (442, 419, 'LOS CORDOBAS', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (443, 464, 'MOMIL', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (444, 466, 'MONTELIBANO', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (445, 1, 'MONTERIA', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (446, 500, 'MOÑITOS', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (447, 555, 'PLANETA RICA', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (448, 570, 'PUEBLO NUEVO', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (449, 574, 'PUERTO ESCONDIDO', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (450, 580, 'PUERTO LIBERTADOR', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (451, 586, 'PURISIMA', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (452, 660, 'SAHAGUN', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (453, 670, 'SAN ANDRES SOTAVENTO', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (454, 672, 'SAN ANTERO', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (455, 675, 'SAN BERNARDO DEL VIENTO', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (456, 678, 'SAN CARLOS', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (457, 686, 'SAN PELAYO', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (458, 807, 'TIERRALTA', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (459, 815, 'TUCHIN', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (460, 855, 'VALENCIA', 10);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (461, 1, 'AGUA DE DIOS', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (462, 19, 'ALBAN', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (463, 35, 'ANAPOIMA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (464, 40, 'ANOLAIMA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (465, 599, 'APULO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (466, 53, 'ARBELAEZ', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (467, 86, 'BELTRAN', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (468, 95, 'BITUIMA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (469, 99, 'BOJACA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (470, 110, 'BRICEÑO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (471, 120, 'CABRERA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (472, 123, 'CACHIPAY', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (473, 126, 'CAJICA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (474, 148, 'CAPARRAPI', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (475, 151, 'CAQUEZA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (476, 154, 'CARMEN DE CARUPA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (477, 168, 'CHAGUANI', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (478, 175, 'CHIA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (479, 178, 'CHIPAQUE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (480, 181, 'CHOACHI', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (481, 183, 'CHOCONTA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (482, 200, 'COGUA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (483, 214, 'COTA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (484, 224, 'CUCUNUBA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (485, 245, 'EL COLEGIO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (486, 258, 'EL PEÑON', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (487, 260, 'EL ROSAL', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (488, 269, 'FACATATIVA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (489, 279, 'FOMEQUE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (490, 281, 'FOSCA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (491, 30, 'FUNZA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (492, 286, 'FUNZA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (493, 288, 'FUQUENE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (494, 290, 'FUSAGASUGA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (495, 293, 'GACHALA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (496, 295, 'GACHANCIPA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (497, 297, 'GACHETA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (498, 299, 'GAMA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (499, 307, 'GIRARDOT', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (500, 312, 'GRANADA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (501, 317, 'GUACHETA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (502, 320, 'GUADUAS', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (503, 322, 'GUASCA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (504, 324, 'GUATAQUI', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (505, 326, 'GUATAVITA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (506, 328, 'GUAYABAL DE SIQUIMA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (507, 335, 'GUAYABETAL', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (508, 339, 'GUTIERREZ', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (509, 368, 'JERUSALEN', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (510, 372, 'JUNIN', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (511, 377, 'LA CALERA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (512, 386, 'LA MESA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (513, 394, 'LA PALMA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (514, 398, 'LA PEÑA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (515, 402, 'LA VEGA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (516, 407, 'LENGUAZAQUE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (517, 426, 'MACHETA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (518, 430, 'MADRID', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (519, 436, 'MANTA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (520, 438, 'MEDINA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (521, 473, 'MOSQUERA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (522, 483, 'NARIÑO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (523, 486, 'NEMOCON', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (524, 488, 'NILO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (525, 489, 'NIMAIMA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (526, 491, 'NOCAIMA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (527, 513, 'PACHO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (528, 518, 'PAIME', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (529, 524, 'PANDI', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (530, 530, 'PARATEBUENO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (531, 535, 'PASCA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (532, 572, 'PUERTO SALGAR', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (533, 580, 'PULI', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (534, 592, 'QUEBRADANEGRA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (535, 594, 'QUETAME', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (536, 596, 'QUIPILE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (537, 612, 'RICAURTE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (538, 645, 'S.ANTONIO TEQUENDAMA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (539, 649, 'SAN BERNARDO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (540, 653, 'SAN CAYETANO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (541, 658, 'SAN FRANCISCO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (542, 662, 'SAN JUAN DE RIO SECO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (543, 718, 'SASAIMA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (544, 736, 'SESQUILE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (545, 740, 'SIBATE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (546, 743, 'SILVANIA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (547, 745, 'SIMIJACA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (548, 754, 'SOACHA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (549, 758, 'SOPO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (550, 769, 'SUBACHOQUE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (551, 772, 'SUESCA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (552, 777, 'SUPATA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (553, 779, 'SUSA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (554, 781, 'SUTATAUSA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (555, 785, 'TABIO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (556, 793, 'TAUSA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (557, 797, 'TENA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (558, 799, 'TENJO', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (559, 805, 'TIBACUY', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (560, 807, 'TIBIRITA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (561, 815, 'TOCAIMA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (562, 817, 'TOCANCIPA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (563, 823, 'TOPAIPI', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (564, 839, 'UBALA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (565, 841, 'UBAQUE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (566, 843, 'UBATE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (567, 845, 'UNE', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (568, 851, 'UTICA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (569, 506, 'VENECIA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (570, 862, 'VERGARA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (571, 867, 'VIANI', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (572, 871, 'VILLAGOMEZ', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (573, 873, 'VILLAPINZON', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (574, 875, 'VILLETA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (575, 878, 'VIOTA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (576, 885, 'YACOPI', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (577, 898, 'ZIPACON', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (578, 899, 'ZIPAQUIRA', 11);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (579, 6, 'ACANDI', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (580, 25, 'ALTO BAUDO ( Pie de Pato )', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (581, 50, 'ATRATO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (582, 73, 'BAGADO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (583, 75, 'BAHIA SOLANO (Mutis)', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (584, 77, 'BAJO BAUDO ( Pizarro )', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (585, 86, 'BELÉN DE BAJIRÁ', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (586, 99, 'BOJAYA (Bellavista)', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (587, 135, 'CANTON DEL SAN PABLO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (588, 150, 'CARMEN DEL DARIEN', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (589, 160, 'CÉRTEGUI', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (590, 205, 'CONDOTO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (591, 245, 'EL CARMEN', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (592, 250, 'EL LITORAL DEL SAN JUAN', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (593, 361, 'ITSMINA', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (594, 372, 'JURADO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (595, 82, 'LITORAL DE SAN JUAN (Docordo)', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (596, 413, 'LLORO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (597, 425, 'MEDIO ATRATO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (598, 430, 'MEDIO BAUDÓ', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (599, 450, 'MEDIO SAN JUAN', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (600, 491, 'NOVITA', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (601, 495, 'NUQUI', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (602, 1, 'QUIBDO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (603, 580, 'RÍO IRO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (604, 600, 'RÍO QUITO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (605, 615, 'RIOSUCIO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (606, 660, 'SAN JOSE DEL PALMAR', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (607, 745, 'SIPI', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (608, 787, 'TADO', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (609, 800, 'UNGUIA', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (610, 810, 'UNIÓN PANAMERICANA', 12);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (611, 6, 'ACEVEDO', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (612, 13, 'AGRADO', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (613, 16, 'AIPE', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (614, 20, 'ALGECIRAS', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (615, 26, 'ALTAMIRA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (616, 78, 'BARAYA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (617, 132, 'CAMPOALEGRE', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (618, 206, 'COLOMBIA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (619, 244, 'ELIAS', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (620, 298, 'GARZON', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (621, 306, 'GIGANTE', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (622, 319, 'GUADALUPE', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (623, 349, 'HOBO', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (624, 357, 'IQUIRA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (625, 359, 'ISNOS', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (626, 378, 'LA ARGENTINA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (627, 396, 'LA PLATA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (628, 483, 'NATAGA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (629, 1, 'NEIVA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (630, 503, 'OPORAPA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (631, 518, 'PAICOL', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (632, 524, 'PALERMO', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (633, 530, 'PALESTINA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (634, 900, 'PALO CABILDO', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (635, 548, 'PITAL', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (636, 551, 'PITALITO', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (637, 615, 'RIVERA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (638, 660, 'SALADOBLANCO', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (639, 668, 'SAN AGUSTIN', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (640, 676, 'SANTA MARIA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (641, 770, 'SUAZA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (642, 791, 'TARQUI', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (643, 799, 'TELLO', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (644, 801, 'TERUEL', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (645, 797, 'TESALIA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (646, 807, 'TIMANA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (647, 872, 'VILLAVIEJA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (648, 885, 'YAGUARA', 13);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (649, 35, 'ALBANIA', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (650, 78, 'BARRANCAS', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (651, 90, 'DIBULLA', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (652, 98, 'DISTRACCION', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (653, 110, 'EL MOLINO', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (654, 279, 'FONSECA', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (655, 378, 'HATO NUEVO', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (656, 420, 'LA JAGUA DEL PILAR', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (657, 430, 'MAICAO', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (658, 560, 'MANAURE', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (659, 545, 'PITIÑO DEL CARMEN', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (660, 1, 'RIOHACHA', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (661, 650, 'SAN JUAN DEL CESAR', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (662, 847, 'URIBIA', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (663, 855, 'URUMITA', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (664, 874, 'VILLANUEVA', 14);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (665, 30, 'ALGARROBO', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (666, 53, 'ARACATACA', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (667, 58, 'ARIGUANI ( El Difðcil )', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (668, 161, 'CERRO SAN ANTONIO', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (669, 170, 'CHIVOLO', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (670, 189, 'CIENAGA', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (671, 205, 'CONCORDIA', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (672, 245, 'EL BANCO', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (673, 258, 'EL PIÑON', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (674, 268, 'EL RETEN', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (675, 282, 'FILADELFIA', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (676, 288, 'FUNDACION', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (677, 318, 'GUAMAL', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (678, 460, 'NUEVA GRANADA', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (679, 541, 'PEDRAZA', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (680, 545, 'PIJIÑO DEL CARMEN', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (681, 551, 'PIVIJAY', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (682, 555, 'PLATO', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (683, 570, 'PUEBLOVIEJO', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (684, 605, 'REMOLINO', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (685, 660, 'SABANAS DE SAN ANGEL', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (686, 675, 'SALAMINA', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (687, 692, 'SAN SEBASTIAN BUENAVIST', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (688, 703, 'SAN ZENON', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (689, 707, 'SANTA ANA', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (690, 720, 'SANTA BÁRBARA DE PINTO', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (691, 1, 'SANTA MARTA', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (692, 745, 'SITIONUEVO', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (693, 798, 'TENERIFE', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (694, 960, 'ZAPAYÁN', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (695, 980, 'ZONA BANANERA', 15);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (696, 6, 'ACACIAS', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (697, 110, 'BARRANCA DE UPIA', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (698, 124, 'CABUYARO', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (699, 150, 'CASTILLA LA NUEVA', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (700, 223, 'CUBARRAL', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (701, 226, 'CUMARAL', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (702, 245, 'EL CALVARIO', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (703, 251, 'EL CASTILLO', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (704, 270, 'EL DORADO', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (705, 287, 'FUENTE DE ORO', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (706, 313, 'GRANADA', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (707, 318, 'GUAMAL', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (708, 350, 'LA MACARENA', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (709, 370, 'LA URIBE', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (710, 400, 'LEJANIAS', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (711, 325, 'MAPIRIPAN', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (712, 330, 'MESETAS', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (713, 450, 'PUERTO CONCORDIA', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (714, 568, 'PUERTO GAITAN', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (715, 577, 'PUERTO LLERAS', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (716, 573, 'PUERTO LOPEZ', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (717, 590, 'PUERTO RICO', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (718, 606, 'RESTREPO', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (719, 680, 'SAN CARLOS GUAROA', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (720, 683, 'SAN JUAN DE ARAMA', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (721, 686, 'SAN JUANITO', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (722, 689, 'SAN MARTIN', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (723, 1, 'VILLAVICENCIO', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (724, 711, 'VISTA HERMOSA', 16);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (725, 19, 'ALBAN (San Jose)', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (726, 22, 'ALDANA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (727, 36, 'ANCUYA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (728, 51, 'ARBOLEDA (Berruecos)', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (729, 79, 'BARBACOAS', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (730, 83, 'BELEN', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (731, 110, 'BUESACO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (732, 240, 'CHACHAGUI', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (733, 203, 'COLON ( Genova )', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (734, 207, 'CONSACA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (735, 210, 'CONTADERO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (736, 215, 'CORDOBA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (737, 224, 'CUASPUD (Carlosama)', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (738, 227, 'CUMBAL', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (739, 233, 'CUMBITARA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (740, 250, 'EL CHARCO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (741, 254, 'EL PEÑOL', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (742, 256, 'EL ROSARIO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (743, 258, 'EL TABLON', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (744, 260, 'EL TAMBO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (745, 520, 'FRANCISCO PIZARRO (Salahonda)', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (746, 287, 'FUNES', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (747, 317, 'GUACHUCAL', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (748, 320, 'GUAITARILLA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (749, 323, 'GUALMATAN', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (750, 352, 'ILES', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (751, 354, 'IMUES', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (752, 356, 'IPIALES', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (753, 378, 'LA CRUZ', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (754, 381, 'LA FLORIDA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (755, 385, 'LA LLANADA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (756, 390, 'LA TOLA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (757, 399, 'LA UNION', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (758, 405, 'LEIVA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (759, 411, 'LINARES', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (760, 418, 'LOS ANDES (Sotomayor)', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (761, 427, 'MAGUI', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (762, 435, 'MALLAMA ( Piedrancha )', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (763, 473, 'MOSQUERA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (764, 480, 'NARIÑO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (765, 490, 'OLAYA HERRERA (Bocas de Satinga)', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (766, 506, 'OSPINA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (767, 1, 'PASTO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (768, 540, 'POLICARPA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (769, 560, 'POTOSI', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (770, 565, 'PROVIDENCIA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (771, 573, 'PUERRES', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (772, 585, 'PUPIALES', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (773, 612, 'RICAURTE', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (774, 621, 'ROBERTO PAYAN (San Jose)', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (775, 678, 'SAMANIEGO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (776, 685, 'SAN BERNARDO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (777, 687, 'SAN LORENZO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (778, 693, 'SAN PABLO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (779, 694, 'SAN PEDRO DE CARTAGO ( Cartago )', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (780, 683, 'SANDONA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (781, 696, 'SANTA BARBARA (Iscuande)', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (782, 699, 'SANTACRUZ ( Guachaves )', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (783, 720, 'SAPUYES', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (784, 786, 'TAMINANGO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (785, 788, 'TANGUA', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (786, 835, 'TUMACO', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (787, 838, 'TUQUERRES', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (788, 885, 'YACUANQUER', 17);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (789, 3, 'ABREGO', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (790, 51, 'ARBOLEDAS', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (791, 99, 'BOCHALEMA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (792, 109, 'BUCARASICA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (793, 128, 'CACHIRA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (794, 125, 'CACOTA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (795, 172, 'CHINACOTA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (796, 174, 'CHITAGA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (797, 206, 'CONVENCION', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (798, 1, 'CUCUTA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (799, 223, 'CUCUTILLA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (800, 239, 'DURANIA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (801, 245, 'EL CARMEN', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (802, 250, 'EL TARRA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (803, 261, 'EL ZULIA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (804, 313, 'GRAMALOTE', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (805, 344, 'HACARI', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (806, 347, 'HERRAN', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (807, 385, 'LA ESPERANZA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (808, 398, 'LA PLAYA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (809, 377, 'LABATECA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (810, 405, 'LOS PATIOS', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (811, 418, 'LOURDES', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (812, 480, 'MUTISCUA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (813, 498, 'OCAÑA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (814, 518, 'PAMPLONA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (815, 520, 'PAMPLONITA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (816, 553, 'PUERTO SANTANDER', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (817, 599, 'RAGONVALIA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (818, 660, 'SALAZAR', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (819, 670, 'SAN CALIXTO', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (820, 673, 'SAN CAYETANO', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (821, 680, 'SANTIAGO', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (822, 720, 'SARDINATA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (823, 743, 'SILOS', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (824, 800, 'TEORAMA', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (825, 810, 'TIBU', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (826, 820, 'TOLEDO', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (827, 871, 'VILLA CARO', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (828, 874, 'VILLA DEL ROSARIO', 18);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (829, 1, 'ARMENIA', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (830, 70, 'BARCELONA', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (831, 111, 'BUENAVISTA', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (832, 130, 'CALARCA', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (833, 190, 'CIRCASIA', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (834, 212, 'CORDOBA', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (835, 272, 'FILANDIA', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (836, 302, 'GENOVA', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (837, 401, 'LA TEBAIDA', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (838, 470, 'MONTENEGRO', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (839, 548, 'PIJAO', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (840, 594, 'QUIMBAYA', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (841, 690, 'SALENTO', 19);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (842, 45, 'APIA', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (843, 75, 'BALBOA', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (844, 88, 'BELEN DE UMBRIA', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (845, 170, 'DOS QUEBRADAS', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (846, 318, 'GUATICA', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (847, 383, 'LA CELIA', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (848, 400, 'LA VIRGINIA', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (849, 440, 'MARSELLA', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (850, 456, 'MISTRATO', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (851, 1, 'PEREIRA', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (852, 572, 'PUEBLO RICO', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (853, 594, 'QUINCHIA', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (854, 630, 'RISARALDA', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (855, 682, 'SANTA ROSA DE CABAL', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (856, 687, 'SANTUARIO', 20);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (857, 13, 'AGUADA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (858, 20, 'ALBANIA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (859, 51, 'ARATOCA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (860, 77, 'BARBOSA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (861, 79, 'BARICHARA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (862, 81, 'BARRANCABERMEJA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (863, 92, 'BETULIA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (864, 101, 'BOLIVAR', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (865, 1, 'BUCARAMANGA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (866, 121, 'CABRERA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (867, 132, 'CALIFORNIA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (868, 147, 'CAPITANEJO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (869, 152, 'CARCASI', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (870, 160, 'CEPITA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (871, 162, 'CERRITO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (872, 167, 'CHARALA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (873, 169, 'CHARTA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (874, 176, 'CHIMA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (875, 179, 'CHIPATA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (876, 190, 'CIMITARRA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (877, 207, 'CONCEPCION', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (878, 209, 'CONFINES', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (879, 211, 'CONTRATACION', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (880, 217, 'COROMORO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (881, 229, 'CURITI', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (882, 235, 'EL CARMEN', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (883, 245, 'EL GUACAMAYO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (884, 250, 'EL PEÑON', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (885, 255, 'EL PLAYON', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (886, 264, 'ENCINO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (887, 266, 'ENCISO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (888, 271, 'FLORIAN', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (889, 276, 'FLORIDABLANCA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (890, 296, 'GALAN', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (891, 298, 'GAMBITA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (892, 307, 'GIRON', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (893, 318, 'GUACA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (894, 320, 'GUADALUPE', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (895, 322, 'GUAPOTA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (896, 324, 'GUAVATA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (897, 327, 'GUEPSA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (898, 344, 'HATO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (899, 368, 'JESUS MARIA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (900, 370, 'JORDAN', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (901, 377, 'LA BELLEZA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (902, 397, 'LA PAZ', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (903, 385, 'LANDAZURI', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (904, 406, 'LEBRIJA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (905, 418, 'LOS SANTOS', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (906, 425, 'MACARAVITA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (907, 432, 'MALAGA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (908, 444, 'MATANZA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (909, 464, 'MOGOTES', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (910, 468, 'MOLAGAVITA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (911, 498, 'OCAMONTE', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (912, 500, 'OIBA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (913, 502, 'ONZAGA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (914, 522, 'PALMAR', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (915, 524, 'PALMAS DEL SOCORRO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (916, 533, 'PARAMO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (917, 547, 'PIEDECUESTA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (918, 549, 'PINCHOTE', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (919, 572, 'PUENTE NACIONAL', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (920, 573, 'PUERTO PARRA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (921, 575, 'PUERTO WILCHES', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (922, 615, 'RIONEGRO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (923, 655, 'SABANA DE TORRES', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (924, 669, 'SAN ANDRES', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (925, 673, 'SAN BENITO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (926, 679, 'SAN GIL', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (927, 682, 'SAN JOAQUIN', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (928, 684, 'SAN JOSE DE MIRANDA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (929, 686, 'SAN MIGUEL', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (930, 689, 'SAN VICENTE DE CHUCURI', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (931, 705, 'SANTA BARBARA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (932, 720, 'SANTA HELENA DEL OPON', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (933, 745, 'SIMACOTA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (934, 755, 'SOCORRO', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (935, 770, 'SUAITA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (936, 773, 'SUCRE', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (937, 780, 'SURATA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (938, 820, 'TONA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (939, 775, 'VADO REAL', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (940, 855, 'VALLE DE SAN JOSE', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (941, 861, 'VELEZ', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (942, 867, 'VETAS', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (943, 872, 'VILLANUEVA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (944, 895, 'ZAPATOCA', 21);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (945, 110, 'BUENAVISTA', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (946, 124, 'CAIMITO', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (947, 230, 'CHALAN', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (948, 204, 'COLOSO', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (949, 215, 'COROZAL', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (950, 221, 'COVEÑAS', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (951, 233, 'EL ROBLE', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (952, 235, 'GALERAS', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (953, 265, 'GUARANDA', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (954, 400, 'LA UNION', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (955, 418, 'LOS PALMITOS', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (956, 429, 'MAJAGUAL', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (957, 473, 'MORROA', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (958, 508, 'OVEJAS', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (959, 523, 'PALMITO', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (960, 630, 'SABANA DE CALIZ', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (961, 670, 'SAMPUES', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (962, 678, 'SAN BENITO ABAD', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (963, 702, 'SAN JUAN DE BETULIA', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (964, 708, 'SAN MARCOS', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (965, 713, 'SAN ONOFRE', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (966, 717, 'SAN PEDRO', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (967, 742, 'SINCE', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (968, 1, 'SINCELEJO', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (969, 771, 'SUCRE', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (970, 820, 'TOLU', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (971, 823, 'TOLUVIEJO', 22);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (972, 24, 'ALPUJARRA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (973, 26, 'ALVARADO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (974, 30, 'AMBALEMA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (975, 43, 'ANZOATEGUI', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (976, 55, 'ARMERO (GUAYABAL)', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (977, 67, 'ATACO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (978, 124, 'CAJAMARCA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (979, 148, 'CARMEN DE APICALA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (980, 152, 'CASABIANCA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (981, 168, 'CHAPARRAL', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (982, 180, 'CHICORAL', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (983, 200, 'COELLO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (984, 217, 'COYAIMA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (985, 226, 'CUNDAY', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (986, 236, 'DOLORES', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (987, 268, 'ESPINAL', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (988, 270, 'FALAN', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (989, 275, 'FLANDES', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (990, 283, 'FRESNO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (991, 319, 'GUAMO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (992, 347, 'HERVEO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (993, 349, 'HONDA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (994, 1, 'IBAGUE', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (995, 352, 'ICONONZO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (996, 408, 'LERIDA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (997, 411, 'LIBANO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (998, 443, 'MARIQUITA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (999, 449, 'MELGAR', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1000, 461, 'MURILLO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1001, 483, 'NATAGAIMA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1002, 504, 'ORTEGA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1003, 520, 'PALOCABILDO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1004, 900, 'PALOCABILDO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1005, 547, 'PIEDRAS', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1006, 555, 'PLANADAS', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1007, 563, 'PRADO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1008, 585, 'PURIFICACION', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1009, 616, 'RIOBLANCO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1010, 622, 'RONCESVALLES', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1011, 624, 'ROVIRA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1012, 671, 'SALDAÑA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1013, 675, 'SAN ANTONIO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1014, 678, 'SAN LUIS', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1015, 686, 'SANTA ISABEL', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1016, 770, 'SUAREZ', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1017, 854, 'VALLE DE SAN JUAN', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1018, 861, 'VENADILLO', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1019, 870, 'VILLAHERMOSA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1020, 873, 'VILLARRICA', 23);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1021, 20, 'ALCALA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1022, 36, 'ANDALUCIA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1023, 41, 'ANSERMANUEVO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1024, 54, 'ARGELIA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1025, 100, 'BOLIVAR', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1026, 109, 'BUENAVENTURA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1027, 111, 'BUGA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1028, 113, 'BUGALAGRANDE', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1029, 122, 'CAICEDONIA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1030, 1, 'CALI', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1031, 130, 'CANDELARIA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1032, 147, 'CARTAGO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1033, 233, 'DAGUA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1034, 126, 'DARIEN-CALIMA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1035, 243, 'EL AGUILA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1036, 246, 'EL CAIRO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1037, 248, 'EL CERRITO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1038, 250, 'EL DOVIO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1039, 275, 'FLORIDA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1040, 306, 'GINEBRA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1041, 318, 'GUACARI', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1042, 364, 'JAMUNDI', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1043, 377, 'LA CUMBRE', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1044, 400, 'LA UNION', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1045, 403, 'LA VICTORIA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1046, 497, 'OBANDO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1047, 520, 'PALMIRA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1048, 530, 'PAVAS', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1049, 563, 'PRADERA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1050, 606, 'RESTREPO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1051, 616, 'RIOFRIO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1052, 622, 'ROLDANILLO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1053, 670, 'SAN PEDRO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1054, 736, 'SEVILLA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1055, 823, 'TORO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1056, 828, 'TRUJILLO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1057, 834, 'TULUA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1058, 845, 'ULLOA', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1059, 863, 'VERSALLES', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1060, 869, 'VIJES', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1061, 890, 'YOTOCO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1062, 892, 'YUMBO', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1063, 895, 'ZARZAL', 24);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1064, 1, 'ARAUCA', 25);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1065, 65, 'ARAUQUITA', 25);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1066, 220, 'CRAVO NORTE', 25);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1067, 300, 'FORTUL', 25);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1068, 591, 'PUERTO RONDON', 25);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1069, 736, 'SARAVENA', 25);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1070, 794, 'TAME', 25);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1071, 10, 'AGUAZUL', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1072, 15, 'CHAMEZA', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1073, 125, 'HATO COROZAL', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1074, 136, 'LA SALINA', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1075, 139, 'MANI', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1076, 162, 'MONTERREY', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1077, 225, 'NUNCHIA', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1078, 230, 'OROCUE', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1079, 250, 'PAZ DE ARIPORO', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1080, 263, 'PORE', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1081, 279, 'RECETOR', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1082, 300, 'SABANALARGA', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1083, 315, 'SACAMA', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1084, 325, 'SAN LUIS DE PALENQUE', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1085, 400, 'TAMARA', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1086, 410, 'TAURAMENA', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1087, 430, 'TRINIDAD', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1088, 440, 'VILLANUEVA', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1089, 1, 'YOPAL', 26);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1090, 219, 'COLON', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1091, 1, 'MOCOA', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1092, 320, 'ORITO', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1093, 568, 'PUERTO ASIS', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1094, 569, 'PUERTO CAICEDO', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1095, 571, 'PUERTO GUZMAN', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1096, 573, 'PUERTO LEGUIZAMO', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1097, 755, 'SAN FRANCISCO', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1098, 757, 'SAN MIGUEL', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1099, 760, 'SANTIAGO', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1100, 749, 'SIBUNDOY', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1101, 865, 'VALLE DEL GUAMEZ-HORMIGA', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1102, 885, 'VILLAGARZON', 27);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1103, 564, 'PROVIDENCIA', 28);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1104, 1, 'SAN ANDRES', 28);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1105, 263, 'EL ENCANTO', 29);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1106, 405, 'LA CHORRERA', 29);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1107, 407, 'LA PEDRERA', 29);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1108, 430, 'LA VICTORIA', 29);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1109, 1, 'LETICIA', 29);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1110, 460, 'MIRITI-PARANA', 29);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1111, 669, 'PTO SANTANDER', 29);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1112, 530, 'PUERTO ALEGRÍA', 29);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1113, 536, 'PUERTO ARICA', 29);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1114, 540, 'PUERTO NARIÑO', 29);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1115, 798, 'TARAPACA', 29);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1116, 886, 'CACAHUAL', 30);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1117, 885, 'GUADALUPE', 30);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1118, 343, 'GUAVIARE-BARRANCO MINAS', 30);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1119, 1, 'INIRIDA', 30);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1120, 663, 'MAPIRIPANA', 30);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1121, 888, 'MORICHAL NUEVO', 30);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1122, 887, 'PANA PANA', 30);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1123, 884, 'PUERTO COLOMBIA', 30);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1124, 883, 'SAN FELIPE', 30);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1125, 15, 'CALAMAR', 31);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1126, 25, 'EL RETORNO', 31);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1127, 200, 'MIRAFLORES', 31);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1128, 1, 'SAN JOSE DEL GUAVIARE', 31);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1129, 888, 'ACARICUARA', 32);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1130, 161, 'CARURU', 32);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1131, 1, 'MITU', 32);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1132, 511, 'PACOA', 32);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1133, 777, 'PAPUNAHUA', 32);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1134, 666, 'TARAIRA', 32);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1135, 555, 'VILLA FATIMA', 32);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1136, 889, 'YAVARATE', 32);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1137, 773, 'CUMARIBO', 33);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1138, 999, 'EL CEJAL', 33);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1139, 524, 'LA PRIMAVERA', 33);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1140, 1, 'PUERTO CARREÑO', 33);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1141, 760, 'SAN JOSE DE OCUNE', 33);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1142, 572, 'SANTA RITA', 33);
INSERT INTO public."Municipios" (id, codigo, nombre, departamento_id) VALUES (1143, 624, 'SANTA ROSALIA', 33);


--
-- Data for Name: Perfils; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (3, 'Desarrollo Frontend', 'Desarrollo de interfaces y experiencias de usuario para aplicaciones web.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (4, 'Desarrollo Backend', 'Desarrollo de lógica de negocio, servicios, APIs y procesamiento del lado del servidor.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (5, 'Desarrollo Full Stack', 'Desarrollo integral de aplicaciones web, tanto frontend como backend.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (6, 'Desarrollo Móvil', 'Desarrollo de aplicaciones para dispositivos móviles.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (7, 'Desarrollo de Software', 'Diseño, construcción y mantenimiento de soluciones de software.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (8, 'Bases de Datos', 'Diseño, administración, optimización y mantenimiento de bases de datos.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (9, 'Análisis de Datos', 'Procesamiento e interpretación de datos para apoyar la toma de decisiones.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (10, 'Ciencia de Datos', 'Aplicación de técnicas estadísticas y computacionales para extraer conocimiento de los datos.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (11, 'Inteligencia Artificial', 'Desarrollo de soluciones que simulan capacidades de inteligencia humana.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (12, 'Machine Learning', 'Desarrollo de modelos que aprenden patrones a partir de datos.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (13, 'Ciberseguridad', 'Protección de sistemas, redes y datos frente a amenazas y vulnerabilidades.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (14, 'Redes y Telecomunicaciones', 'Configuración, administración y mantenimiento de redes y sistemas de comunicación.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (15, 'Infraestructura TI', 'Administración y mantenimiento de la infraestructura tecnológica.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (16, 'DevOps', 'Automatización e integración de procesos de desarrollo y operaciones.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (17, 'Cloud Computing', 'Implementación y administración de servicios e infraestructura en la nube.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (18, 'Diseño UX/UI', 'Diseño de experiencias e interfaces de usuario para productos digitales.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (19, 'Aseguramiento de Calidad (QA)', 'Verificación y validación de la calidad de productos de software.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (20, 'Testing de Software', 'Diseño y ejecución de pruebas para identificar errores en aplicaciones.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (21, 'Gestión de Proyectos TI', 'Planificación, coordinación y seguimiento de proyectos tecnológicos.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (22, 'Soporte Técnico', 'Atención de incidentes y resolución de problemas técnicos.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (23, 'Administración de Sistemas', 'Instalación, configuración y administración de sistemas operativos y servidores.');
INSERT INTO public."Perfils" (id, nombre, descripcion) VALUES (24, 'Internet de las Cosas (IoT)', 'Desarrollo de soluciones que conectan dispositivos físicos a través de internet.');


--
-- Data for Name: Roles; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public."Roles" (id, nombre) VALUES (1, 'Administrador');
INSERT INTO public."Roles" (id, nombre) VALUES (2, 'Director de programa');
INSERT INTO public."Roles" (id, nombre) VALUES (3, 'Empresa');
INSERT INTO public."Roles" (id, nombre) VALUES (4, 'Practicante');
INSERT INTO public."Roles" (id, nombre) VALUES (5, 'Candidato');
INSERT INTO public."Roles" (id, nombre) VALUES (6, 'Tutor Docente');
INSERT INTO public."Roles" (id, nombre) VALUES (7, 'Tutor Empresarial');


--
-- Data for Name: TipoRequisitoDocumento; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public."TipoRequisitoDocumento" (id, nombre, descripcion, rol_id, archivo_id, obligatorio, estado, es_requisito_convenio, tipo_empresa) VALUES (14, 'Fotocopia de cédula de ciudadanía del jefe inmediato o supervisor', '', 3, NULL, true, true, true, NULL);
INSERT INTO public."TipoRequisitoDocumento" (id, nombre, descripcion, rol_id, archivo_id, obligatorio, estado, es_requisito_convenio, tipo_empresa) VALUES (13, 'Fotocopia de cédula de ciudadanía del representante legal ', '', 3, NULL, true, true, true, NULL);
INSERT INTO public."TipoRequisitoDocumento" (id, nombre, descripcion, rol_id, archivo_id, obligatorio, estado, es_requisito_convenio, tipo_empresa) VALUES (15, 'Cámara de Comercio ', '', 3, NULL, true, true, true, 'privada');
INSERT INTO public."TipoRequisitoDocumento" (id, nombre, descripcion, rol_id, archivo_id, obligatorio, estado, es_requisito_convenio, tipo_empresa) VALUES (16, 'Fotocopia del RUT', '', 3, NULL, true, true, true, 'privada');
INSERT INTO public."TipoRequisitoDocumento" (id, nombre, descripcion, rol_id, archivo_id, obligatorio, estado, es_requisito_convenio, tipo_empresa) VALUES (19, 'Carta de nombramiento', '', 3, NULL, true, true, true, 'publica');
INSERT INTO public."TipoRequisitoDocumento" (id, nombre, descripcion, rol_id, archivo_id, obligatorio, estado, es_requisito_convenio, tipo_empresa) VALUES (3, 'Acta Inicio y compromisos del practicante', 'Acta Inicial del practicante..', 4, 9, true, true, false, NULL);
INSERT INTO public."TipoRequisitoDocumento" (id, nombre, descripcion, rol_id, archivo_id, obligatorio, estado, es_requisito_convenio, tipo_empresa) VALUES (6, 'Informe Final', 'Informe con todas las evidencias de la practica realizada', 4, NULL, true, true, false, NULL);
INSERT INTO public."TipoRequisitoDocumento" (id, nombre, descripcion, rol_id, archivo_id, obligatorio, estado, es_requisito_convenio, tipo_empresa) VALUES (20, 'Resolución de nombramiento', '', 3, NULL, true, true, true, 'publica');
INSERT INTO public."TipoRequisitoDocumento" (id, nombre, descripcion, rol_id, archivo_id, obligatorio, estado, es_requisito_convenio, tipo_empresa) VALUES (1, 'Plan de Trabajo', 'Plan inicial de la practica donde se describen las cosas que se harán durante la practica ', 4, NULL, true, true, false, NULL);
INSERT INTO public."TipoRequisitoDocumento" (id, nombre, descripcion, rol_id, archivo_id, obligatorio, estado, es_requisito_convenio, tipo_empresa) VALUES (5, 'Informe Parcial', 'Informe donde se mostraran los avances del plan de trabajo ', 4, NULL, true, true, false, NULL);


--
-- Name: Departamentos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Departamentos_id_seq"', 33, true);


--
-- Name: HabilidadBlandas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."HabilidadBlandas_id_seq"', 19, true);


--
-- Name: Idiomas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Idiomas_id_seq"', 33, true);


--
-- Name: Municipios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Municipios_id_seq"', 1143, true);


--
-- Name: Perfils_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Perfils_id_seq"', 24, true);


--
-- Name: Roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."Roles_id_seq"', 7, true);


--
-- Name: TipoRequisitoDocumento_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."TipoRequisitoDocumento_id_seq"', 22, true);


--
-- PostgreSQL database dump complete
--


SET search_path TO public;
UPDATE "TipoRequisitoDocumento" SET archivo_id = NULL;
ALTER TABLE ONLY public."TipoRequisitoDocumento"
    ADD CONSTRAINT "TipoRequisitoDocumento_archivo_id_fkey" FOREIGN KEY (archivo_id) REFERENCES public."Archivos"(id) ON UPDATE CASCADE ON DELETE SET NULL;
COPY "Usuarios" FROM STDIN;
1	Carlos Alfredo	Linero Sepulveda	carlos.fotos2405@gmail.com	$2b$10$k.o1pdtK06moQ49BmPEzN.LdXDbIqHCfVlbBPh0WDWrfZBYsBWW2G	CC	1094044819	3133666404	ACTIVO	105250267864300478018
\.
COPY "Usuarios_roles" FROM STDIN;
1	1
1	2
\.
DO $$
DECLARE r record;
BEGIN
  FOR r IN
    SELECT c.table_name, c.column_name,
           pg_get_serial_sequence(format('%I.%I', c.table_schema, c.table_name), c.column_name) AS seq
    FROM information_schema.columns c
    WHERE c.table_schema = 'public'
  LOOP
    IF r.seq IS NOT NULL THEN
      EXECUTE format('SELECT setval(%L, COALESCE((SELECT MAX(%I) FROM %I), 1))',
                     r.seq, r.column_name, r.table_name);
    END IF;
  END LOOP;
END $$;
