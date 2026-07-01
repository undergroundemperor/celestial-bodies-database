--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    star_id integer NOT NULL,
    name character varying(20) NOT NULL,
    description text,
    distance_from_earth numeric,
    age integer,
    area integer,
    is_spherical boolean,
    has_life boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    description text,
    distance_from_earth numeric,
    age integer,
    area integer,
    is_spherical boolean,
    has_life boolean
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    star_id integer NOT NULL,
    moon_id integer NOT NULL,
    name character varying(20) NOT NULL,
    description text,
    distance_from_earth numeric,
    age integer,
    area integer,
    is_spherical boolean,
    has_life boolean
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    galaxy_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    description text,
    distance_from_earth numeric,
    age integer,
    area integer,
    is_spherical boolean,
    has_life boolean
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: sun; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.sun (
    sun_id integer NOT NULL,
    name character varying(20) NOT NULL,
    description text,
    distance_from_earth numeric,
    age integer,
    area integer,
    is_spherical boolean,
    has_life boolean
);


ALTER TABLE public.sun OWNER TO freecodecamp;

--
-- Name: sun_sun_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.sun_sun_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.sun_sun_id_seq OWNER TO freecodecamp;

--
-- Name: sun_sun_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.sun_sun_id_seq OWNED BY public.sun.sun_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: sun sun_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun ALTER COLUMN sun_id SET DEFAULT nextval('public.sun_sun_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 1, 'Octune1', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.galaxy VALUES (2, 2, 'Octune2', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.galaxy VALUES (3, 3, 'Octune3', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.galaxy VALUES (4, 4, 'Octune4', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.galaxy VALUES (5, 5, 'Octune5', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.galaxy VALUES (6, 6, 'Octune6', 'vast', 1000000.92, 3000000, 100000, true, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1, 'Luna1', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (2, 2, 'Luna2', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (3, 3, 'Luna3', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (4, 4, 'Luna4', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (5, 5, 'Luna5', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (6, 6, 'Luna6', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (7, 7, 'Luna7', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (8, 8, 'Luna8', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (9, 9, 'Luna9', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (10, 10, 'Luna10', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (11, 11, 'Luna11', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (12, 12, 'Luna12', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (13, 13, 'Luna13', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (14, 8, 'Luna14', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (15, 8, 'Luna15', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (16, 8, 'Luna16', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (17, 8, 'Luna17', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (18, 8, 'Luna18', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (19, 8, 'Luna19', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (20, 8, 'Luna20', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.moon VALUES (21, 8, 'Luna21', 'vast', 1000000.92, 3000000, 100000, false, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 1, 'Aureon9', 'vast', 1000000.92, 3000000, 100000, false, false);
INSERT INTO public.planet VALUES (2, 2, 2, 'Xylar', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.planet VALUES (3, 3, 3, 'Vantus', 'Dry', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.planet VALUES (4, 4, 4, 'Kaelis', 'vast', 1000000.92, 3000000, 100000, false, true);
INSERT INTO public.planet VALUES (5, 5, 5, 'Ignis', 'Rocky', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.planet VALUES (6, 6, 6, 'Xolotl', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.planet VALUES (7, 4, 7, 'Hydrus', 'vast', 1000000.92, 3000000, 100000, true, false);
INSERT INTO public.planet VALUES (8, 4, 8, 'Seridia', 'volcanic', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.planet VALUES (9, 4, 9, 'Nivea', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.planet VALUES (10, 4, 10, 'Vanaheim', 'vast', 1000000.92, 3000000, 100000, false, true);
INSERT INTO public.planet VALUES (11, 4, 11, 'Inanna', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.planet VALUES (12, 4, 12, 'Athelgrad', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.planet VALUES (13, 4, 13, 'Locker', 'vast', 1000000.92, 3000000, 100000, true, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 1, 'Nova1', 'vast', 1000000.92, 3000000, 100000, true, false);
INSERT INTO public.star VALUES (2, 2, 2, 'Nova2', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.star VALUES (3, 3, 3, 'Nova3', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.star VALUES (4, 4, 4, 'Nova4', 'vast', 1000000.92, 3000000, 100000, false, true);
INSERT INTO public.star VALUES (5, 5, 5, 'Nova5', 'vast', 1000000.92, 3000000, 100000, true, true);
INSERT INTO public.star VALUES (6, 6, 6, 'Nova6', 'vast', 1000000.92, 3000000, 100000, true, false);


--
-- Data for Name: sun; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.sun VALUES (1, 'Daylight Engine1', 'Hot', 250000.933, 5000, 9000, true, false);
INSERT INTO public.sun VALUES (2, 'Daylight Engine2', 'Hot', 250000.933, 5000, 9000, true, false);
INSERT INTO public.sun VALUES (3, 'Daylight Engine3', 'Hot', 250000.933, 5000, 9000, true, false);
INSERT INTO public.sun VALUES (4, 'Daylight Engine4', 'Hot', 250000.933, 5000, 9000, true, false);
INSERT INTO public.sun VALUES (5, 'Daylight Engine5', 'Hot', 250000.933, 5000, 9000, true, false);
INSERT INTO public.sun VALUES (6, 'Daylight Engine6', 'Hot', 250000.933, 5000, 9000, true, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: sun_sun_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.sun_sun_id_seq', 1, false);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: sun sun_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun
    ADD CONSTRAINT sun_name_key UNIQUE (name);


--
-- Name: sun sun_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun
    ADD CONSTRAINT sun_pkey PRIMARY KEY (sun_id);


--
-- Name: galaxy galaxy_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star star_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- PostgreSQL database dump complete
--

