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
    name character varying(30) NOT NULL,
    radius integer NOT NULL,
    age integer NOT NULL,
    surface numeric NOT NULL,
    description text,
    is_visible boolean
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
    name character varying(30) NOT NULL,
    radius integer NOT NULL,
    age integer NOT NULL,
    surface numeric NOT NULL,
    description text,
    is_visible boolean,
    planet_id integer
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
-- Name: moon_of_planets; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon_of_planets (
    moon_id integer NOT NULL,
    name character varying(30),
    radius integer,
    age integer,
    surface numeric,
    description text,
    is_visible boolean,
    planet_id integer,
    moon_of_planets_id integer NOT NULL,
    fine character varying(30)
);


ALTER TABLE public.moon_of_planets OWNER TO freecodecamp;

--
-- Name: moon_of_planets_moon_of_planets_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_of_planets_moon_of_planets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_of_planets_moon_of_planets_id_seq OWNER TO freecodecamp;

--
-- Name: moon_of_planets_moon_of_planets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_of_planets_moon_of_planets_id_seq OWNED BY public.moon_of_planets.moon_of_planets_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    radius integer NOT NULL,
    age integer NOT NULL,
    surface numeric NOT NULL,
    description text,
    is_visible boolean,
    star_id integer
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
    name character varying(30) NOT NULL,
    radius integer NOT NULL,
    age integer NOT NULL,
    surface numeric NOT NULL,
    description text,
    is_visible boolean,
    galaxy_id integer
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: moon_of_planets moon_of_planets_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_of_planets ALTER COLUMN moon_of_planets_id SET DEFAULT nextval('public.moon_of_planets_moon_of_planets_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via Lattea', 52850, 13600, 8800000000, NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 110000, 10000, 38000000000, NULL, NULL);
INSERT INTO public.galaxy VALUES (3, 'Galassia del Triangolo', 30000, 12000, 2800000000, NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'Grande Nube di Magellano', 7000, 13000, 150000000, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Piccola Nube di Magellano', 3500, 12000, 38000000, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Sombrero Galaxy', 24500, 13250, 1900000000, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 1737, 4530, 37930000, NULL, NULL, 1);
INSERT INTO public.moon VALUES (2, 'Selene Minor', 850, 4400, 9079000, NULL, NULL, 1);
INSERT INTO public.moon VALUES (3, 'Phobos', 11, 4500, 1520, NULL, NULL, 2);
INSERT INTO public.moon VALUES (4, 'Deimos', 6, 4500, 452, NULL, NULL, 2);
INSERT INTO public.moon VALUES (5, 'Andro 1', 3000, 5000, 113097000, NULL, NULL, 3);
INSERT INTO public.moon VALUES (6, 'Andro 2', 1500, 5000, 28274000, NULL, NULL, 3);
INSERT INTO public.moon VALUES (7, 'Andro 3', 1000, 5000, 12566000, NULL, NULL, 4);
INSERT INTO public.moon VALUES (8, 'Andro 4', 600, 5000, 4523000, NULL, NULL, 4);
INSERT INTO public.moon VALUES (9, 'Romano Moon I', 2500, 4, 78539000, NULL, NULL, 5);
INSERT INTO public.moon VALUES (10, 'Romano Moon II', 1200, 4, 18095000, NULL, NULL, 5);
INSERT INTO public.moon VALUES (11, 'Romano Moon III', 700, 4, 6157000, NULL, NULL, 6);
INSERT INTO public.moon VALUES (12, 'Romano Moon IV', 400, 4, 2010000, NULL, NULL, 6);
INSERT INTO public.moon VALUES (13, 'Doradus I', 4000, 5, 201062000, NULL, NULL, 7);
INSERT INTO public.moon VALUES (14, 'Doradus II', 2200, 5, 60821000, NULL, NULL, 7);
INSERT INTO public.moon VALUES (15, 'Doradus III', 1100, 5, 15205000, NULL, NULL, 8);
INSERT INTO public.moon VALUES (16, 'Doradus IV', 500, 5, 3141000, NULL, NULL, 8);
INSERT INTO public.moon VALUES (17, 'SMC Moon I', 2800, 6, 98520000, NULL, NULL, 9);
INSERT INTO public.moon VALUES (18, 'SMC Moon II', 1300, 6, 21237000, NULL, NULL, 9);
INSERT INTO public.moon VALUES (19, 'SMC Moon III', 900, 6, 10178000, NULL, NULL, 10);
INSERT INTO public.moon VALUES (20, 'SMC Moon IV', 450, 6, 2544000, NULL, NULL, 10);
INSERT INTO public.moon VALUES (21, 'Sombrero I', 3500, 8000, 153938000, NULL, NULL, 11);
INSERT INTO public.moon VALUES (22, 'Sombrero II', 1800, 8000, 40715000, NULL, NULL, 11);
INSERT INTO public.moon VALUES (23, 'Sombrero III', 950, 8000, 11341000, NULL, NULL, 12);
INSERT INTO public.moon VALUES (24, 'Sombrero IV', 500, 8000, 3141000, NULL, NULL, 12);


--
-- Data for Name: moon_of_planets; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon_of_planets VALUES (1, 'Luna', 1737, 4530, 37930000, NULL, NULL, 1, 1, NULL);
INSERT INTO public.moon_of_planets VALUES (2, 'Selene Minor', 850, 4400, 9079000, NULL, NULL, 1, 2, NULL);
INSERT INTO public.moon_of_planets VALUES (3, 'Phobos', 11, 4500, 1520, NULL, NULL, 2, 3, NULL);
INSERT INTO public.moon_of_planets VALUES (4, 'Deimos', 6, 4500, 452, NULL, NULL, 2, 4, NULL);
INSERT INTO public.moon_of_planets VALUES (5, 'Andro 1', 3000, 5000, 113097000, NULL, NULL, 3, 5, NULL);
INSERT INTO public.moon_of_planets VALUES (6, 'Andro 2', 1500, 5000, 28274000, NULL, NULL, 3, 6, NULL);
INSERT INTO public.moon_of_planets VALUES (7, 'Andro 3', 1000, 5000, 12566000, NULL, NULL, 4, 7, NULL);
INSERT INTO public.moon_of_planets VALUES (8, 'Andro 4', 600, 5000, 4523000, NULL, NULL, 4, 8, NULL);
INSERT INTO public.moon_of_planets VALUES (9, 'Romano Moon I', 2500, 4, 78539000, NULL, NULL, 5, 9, NULL);
INSERT INTO public.moon_of_planets VALUES (10, 'Romano Moon II', 1200, 4, 18095000, NULL, NULL, 5, 10, NULL);
INSERT INTO public.moon_of_planets VALUES (11, 'Romano Moon III', 700, 4, 6157000, NULL, NULL, 6, 11, NULL);
INSERT INTO public.moon_of_planets VALUES (12, 'Romano Moon IV', 400, 4, 2010000, NULL, NULL, 6, 12, NULL);
INSERT INTO public.moon_of_planets VALUES (13, 'Doradus I', 4000, 5, 201062000, NULL, NULL, 7, 13, NULL);
INSERT INTO public.moon_of_planets VALUES (14, 'Doradus II', 2200, 5, 60821000, NULL, NULL, 7, 14, NULL);
INSERT INTO public.moon_of_planets VALUES (15, 'Doradus III', 1100, 5, 15205000, NULL, NULL, 8, 15, NULL);
INSERT INTO public.moon_of_planets VALUES (16, 'Doradus IV', 500, 5, 3141000, NULL, NULL, 8, 16, NULL);
INSERT INTO public.moon_of_planets VALUES (17, 'SMC Moon I', 2800, 6, 98520000, NULL, NULL, 9, 17, NULL);
INSERT INTO public.moon_of_planets VALUES (18, 'SMC Moon II', 1300, 6, 21237000, NULL, NULL, 9, 18, NULL);
INSERT INTO public.moon_of_planets VALUES (19, 'SMC Moon III', 900, 6, 10178000, NULL, NULL, 10, 19, NULL);
INSERT INTO public.moon_of_planets VALUES (20, 'SMC Moon IV', 450, 6, 2544000, NULL, NULL, 10, 20, NULL);
INSERT INTO public.moon_of_planets VALUES (21, 'Sombrero I', 3500, 8000, 153938000, NULL, NULL, 11, 21, NULL);
INSERT INTO public.moon_of_planets VALUES (22, 'Sombrero II', 1800, 8000, 40715000, NULL, NULL, 11, 22, NULL);
INSERT INTO public.moon_of_planets VALUES (23, 'Sombrero III', 950, 8000, 11341000, NULL, NULL, 12, 23, NULL);
INSERT INTO public.moon_of_planets VALUES (24, 'Sombrero IV', 500, 8000, 3141000, NULL, NULL, 12, 24, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Terra', 6471, 4540, 510064472, NULL, NULL, 1);
INSERT INTO public.planet VALUES (2, 'Marte', 3390, 4500, 144371391, NULL, NULL, 1);
INSERT INTO public.planet VALUES (3, 'M31 RV b', 71492, 5000, 64251000000, NULL, NULL, 2);
INSERT INTO public.planet VALUES (4, 'M31 RV c', 24600, 5000, 7605000000, NULL, NULL, 2);
INSERT INTO public.planet VALUES (5, 'Romanos Star b', 60000, 4, 45239000000, NULL, NULL, 3);
INSERT INTO public.planet VALUES (6, 'Romanos Star c', 12000, 4, 1810000000, NULL, NULL, 3);
INSERT INTO public.planet VALUES (7, 'S Dor b', 70000, 5, 61575000000, NULL, NULL, 4);
INSERT INTO public.planet VALUES (8, 'S Dor c', 25000, 5, 7854000000, NULL, NULL, 4);
INSERT INTO public.planet VALUES (9, 'SMC AB 6 b', 50000, 6, 31416000000, NULL, NULL, 5);
INSERT INTO public.planet VALUES (10, 'SMC AB 6 c', 15000, 6, 2827000000, NULL, NULL, 5);
INSERT INTO public.planet VALUES (11, 'M104 b', 65000, 8000, 53093000000, NULL, NULL, 6);
INSERT INTO public.planet VALUES (12, 'M104 c', 18000, 8000, 4072000000, NULL, NULL, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sole', 696340, 4600, 6090000000000, NULL, NULL, 1);
INSERT INTO public.star VALUES (2, 'M31 RV', 278000000, 10000, 971000000000000000, NULL, NULL, 2);
INSERT INTO public.star VALUES (3, 'Romanos Star', 69600000, 4, 60900000000000000, NULL, NULL, 3);
INSERT INTO public.star VALUES (4, 'S Doradus', 266000000, 5, 889000000000000000, NULL, NULL, 4);
INSERT INTO public.star VALUES (5, 'SMC AB 6', 10000000, 6, 1260000000000000, NULL, NULL, 5);
INSERT INTO public.star VALUES (6, 'M104*', 34800000, 8000, 15200000000000000, NULL, NULL, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: moon_of_planets_moon_of_planets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_of_planets_moon_of_planets_id_seq', 24, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: moon_of_planets moon_of_planets_fine_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_of_planets
    ADD CONSTRAINT moon_of_planets_fine_key UNIQUE (fine);


--
-- Name: moon_of_planets moon_of_planets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_of_planets
    ADD CONSTRAINT moon_of_planets_pkey PRIMARY KEY (moon_of_planets_id);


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
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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
-- PostgreSQL database dump complete
--

