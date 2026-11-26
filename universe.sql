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
-- Name: explorer_log; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.explorer_log (
    explorer_log_id integer NOT NULL,
    name character varying NOT NULL,
    target_sector character varying NOT NULL,
    priority_level integer NOT NULL,
    verified boolean NOT NULL,
    notes text
);


ALTER TABLE public.explorer_log OWNER TO freecodecamp;

--
-- Name: explorer_log_explorer_log_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.explorer_log_explorer_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.explorer_log_explorer_log_id_seq OWNER TO freecodecamp;

--
-- Name: explorer_log_explorer_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.explorer_log_explorer_log_id_seq OWNED BY public.explorer_log.explorer_log_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    galaxy_type character varying NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric(12,2),
    has_active_nucleus boolean NOT NULL,
    description text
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
    name character varying NOT NULL,
    planet_id integer NOT NULL,
    radius_km integer NOT NULL,
    orbital_distance_km numeric(12,2),
    is_tidally_locked boolean NOT NULL,
    has_atmosphere boolean NOT NULL,
    description text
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
    name character varying NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying NOT NULL,
    orbital_period_days integer NOT NULL,
    mass_earth numeric(10,4),
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    description text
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
    name character varying NOT NULL,
    galaxy_id integer NOT NULL,
    temperature_kelvin integer NOT NULL,
    mass_solar numeric(10,3),
    is_main_sequence boolean NOT NULL,
    description text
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
-- Name: explorer_log explorer_log_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.explorer_log ALTER COLUMN explorer_log_id SET DEFAULT nextval('public.explorer_log_explorer_log_id_seq'::regclass);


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
-- Data for Name: explorer_log; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.explorer_log VALUES (1, 'Sector Alpha', 'Milky Way Core', 1, true, 'Initial telemetry baseline');
INSERT INTO public.explorer_log VALUES (2, 'Sector Beta', 'Andromeda Halo', 2, true, 'Deep-space optical survey');
INSERT INTO public.explorer_log VALUES (3, 'Sector Gamma', 'Outer Rim', 3, false, 'Pending calibration');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred Spiral', 13600, 0.00, false, 'Our home spiral galaxy');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10000, 2537000.00, false, 'Nearest major spiral galaxy');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 12000, 2730000.00, false, 'Third-largest member of the Local Group');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Lenticular', 13250, 29350000.00, true, 'Bright nucleus and large dust ring');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 400, 23000000.00, true, 'Interacting grand-design spiral galaxy');
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Elliptical', 13240, 53500000.00, true, 'Supergiant elliptical galaxy with relativistic jet');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 1737, 384400.00, true, false, 'Earth natural satellite');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 11, 9376.00, true, false, 'Inner moon of Mars');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 6, 23463.00, true, false, 'Outer moon of Mars');
INSERT INTO public.moon VALUES (4, 'Io', 5, 1821, 421700.00, true, true, 'Volcanically active Galilean moon');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 1560, 671034.00, true, true, 'Subsurface ocean candidate');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 2634, 1070412.00, true, false, 'Largest moon in the Solar System');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 2410, 1882709.00, true, false, 'Heavily cratered outer moon');
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 83, 181366.00, true, false, 'Irregular inner moon of Jupiter');
INSERT INTO public.moon VALUES (9, 'Titan', 6, 2575, 1221870.00, true, true, 'Dense nitrogen atmosphere and lakes');
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, 252, 237948.00, true, true, 'Cryovolcanic plumes at south pole');
INSERT INTO public.moon VALUES (11, 'Mimas', 6, 198, 185539.00, true, false, 'Large Herschel impact crater');
INSERT INTO public.moon VALUES (12, 'Rhea', 6, 764, 527108.00, true, false, 'Second-largest moon of Saturn');
INSERT INTO public.moon VALUES (13, 'Iapetus', 6, 734, 3560820.00, true, false, 'Two-tone coloration');
INSERT INTO public.moon VALUES (14, 'Dione', 6, 561, 377396.00, true, false, 'Icy moon of Saturn');
INSERT INTO public.moon VALUES (15, 'Tethys', 6, 531, 294619.00, true, false, 'Odysseus crater and Ithaca Chasma');
INSERT INTO public.moon VALUES (16, 'Titania', 7, 788, 435910.00, true, false, 'Largest moon of Uranus');
INSERT INTO public.moon VALUES (17, 'Oberon', 7, 761, 583520.00, true, false, 'Outermost major moon of Uranus');
INSERT INTO public.moon VALUES (18, 'Miranda', 7, 235, 129390.00, true, false, 'Extreme canyons and cliffs');
INSERT INTO public.moon VALUES (19, 'Triton', 8, 1353, 354759.00, true, true, 'Retrograde orbit around Neptune');
INSERT INTO public.moon VALUES (20, 'Proteus', 8, 210, 117647.00, true, false, 'Irregular icy moon of Neptune');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 88, 0.0553, false, true, 'Innermost rocky planet');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 225, 0.8150, false, true, 'Dense carbon dioxide atmosphere');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 365, 1.0000, true, true, 'Only known harbor of life');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 687, 0.1070, false, true, 'Iron-oxide surface');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', 4333, 317.8000, false, true, 'Largest planet in the Solar System');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', 10759, 95.1590, false, true, 'Prominent ring system');
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', 30688, 14.5360, false, true, 'Extreme axial tilt');
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', 60195, 17.1470, false, true, 'Strong supersonic winds');
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 'Exoplanet', 11, 1.0700, false, true, 'Orbits within habitable zone');
INSERT INTO public.planet VALUES (10, 'Proxima c', 2, 'Super-Earth', 1928, 7.0000, false, true, 'Distant companion of Proxima Centauri');
INSERT INTO public.planet VALUES (11, 'Sirius Ab-1', 3, 'Gas Giant', 410, 120.4000, false, true, 'Modeled outer giant');
INSERT INTO public.planet VALUES (12, 'Andromeda I', 4, 'Super-Earth', 95, 4.2500, false, true, 'Rocky exoplanet near Alpheratz');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 5778, 1.000, true, 'G-type main-sequence star');
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 3042, 0.122, true, 'Closest known star to the Sun');
INSERT INTO public.star VALUES (3, 'Sirius A', 1, 9940, 2.063, true, 'Brightest star in the night sky');
INSERT INTO public.star VALUES (4, 'Alpheratz', 2, 13800, 3.800, true, 'Brightest star in Andromeda');
INSERT INTO public.star VALUES (5, 'Mirach', 2, 3842, 3.500, false, 'Red giant in Andromeda');
INSERT INTO public.star VALUES (6, 'M33 X-7', 3, 35000, 70.000, false, 'Massive star in Triangulum');


--
-- Name: explorer_log_explorer_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.explorer_log_explorer_log_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: explorer_log explorer_log_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.explorer_log
    ADD CONSTRAINT explorer_log_name_key UNIQUE (name);


--
-- Name: explorer_log explorer_log_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.explorer_log
    ADD CONSTRAINT explorer_log_pkey PRIMARY KEY (explorer_log_id);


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

