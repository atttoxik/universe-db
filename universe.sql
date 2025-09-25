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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(60) NOT NULL,
    orbital_period_days numeric(10,2),
    mass numeric(12,2),
    description text,
    star_id integer NOT NULL
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60) NOT NULL,
    distance_from_earth integer NOT NULL,
    diameter_in_light_years integer,
    mass_in_billions numeric(12,2),
    description text,
    has_black_hole boolean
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
    name character varying(60) NOT NULL,
    diameter_km integer,
    discovery_year integer,
    orbital_period_days numeric(6,2),
    description text,
    has_atmosphere boolean,
    planet_id integer NOT NULL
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
    name character varying(60) NOT NULL,
    diameter_km integer,
    average_temperature_c integer,
    gravity numeric(4,2),
    description text,
    has_life boolean,
    star_id integer NOT NULL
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
    name character varying(60) NOT NULL,
    diameter_km integer,
    distance_from_earth_ly integer,
    luminosity numeric(10,4),
    description text,
    is_visible_from_earth boolean,
    galaxy_id integer NOT NULL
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 27740.00, 24.00, 'Famous periodic comet visible from Earth every 76 years.', 1);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 924545.00, 40.00, 'Bright comet observed in 1997 with a long tail.', 2);
INSERT INTO public.comet VALUES (3, 'Encke', 1095.00, 15.00, 'Short-period comet that orbits the Sun every 3 years.', 3);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 0, 105700, 1500.00, 'Our galaxy, home of the Solar System.', true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 2537000, 220000, 1230.50, 'The nearest spiral galaxy to the Milky Way.', true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 3000000, 60000, 500.75, 'A small spiral galaxy in the Triangulum constellation.', false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 23000000, 76000, 300.50, 'A grand-design spiral galaxy in the constellation Canes Venatici.', true);
INSERT INTO public.galaxy VALUES (5, 'Messier 87', 53000000, 120000, 2100.75, 'A supergiant elliptical galaxy in the Virgo Cluster.', true);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 29000000, 49000, 800.25, 'A spiral galaxy with a bright nucleus and large central bulge.', true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3474, -1000, 27.32, 'Earth''s only natural satellite.', false, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 22, 1877, 0.32, 'One of Mars'' two moons, irregularly shaped.', false, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 12, 1877, 1.26, 'Smaller moon of Mars, very distant from the planet.', false, 2);
INSERT INTO public.moon VALUES (4, 'Europa', 3122, 1610, 3.55, 'One of Jupiter''s largest moons, potentially has a subsurface ocean.', false, 3);
INSERT INTO public.moon VALUES (5, 'Ganymede', 5268, 1610, 7.15, 'The largest moon in the Solar System, orbiting Jupiter.', false, 3);
INSERT INTO public.moon VALUES (6, 'Callisto', 4820, 1610, 16.69, 'Heavily cratered moon of Jupiter.', false, 3);
INSERT INTO public.moon VALUES (7, 'Io', 3643, 1610, 1.77, 'Most volcanically active body in the Solar System.', false, 3);
INSERT INTO public.moon VALUES (8, 'Titan', 5150, 1655, 15.95, 'Largest moon of Saturn, has a thick atmosphere.', true, 4);
INSERT INTO public.moon VALUES (9, 'Rhea', 1528, 1672, 4.52, 'Second-largest moon of Saturn.', false, 4);
INSERT INTO public.moon VALUES (10, 'Iapetus', 1469, 1671, 79.32, 'Moon of Saturn with a unique two-tone coloration.', false, 4);
INSERT INTO public.moon VALUES (11, 'Dione', 1123, 1684, 2.74, 'A moon of Saturn with a mix of craters and ice cliffs.', false, 4);
INSERT INTO public.moon VALUES (12, 'Tethys', 1060, 1684, 1.89, 'Icy moon of Saturn with large impact craters.', false, 4);
INSERT INTO public.moon VALUES (13, 'Miranda', 471, 1948, 1.41, 'Moon of Uranus with a very varied surface.', false, 5);
INSERT INTO public.moon VALUES (14, 'Ariel', 1158, 1851, 2.52, 'Fourth-largest moon of Uranus.', false, 5);
INSERT INTO public.moon VALUES (15, 'Umbriel', 1169, 1851, 4.14, 'Dark moon of Uranus.', false, 5);
INSERT INTO public.moon VALUES (16, 'Titania', 1578, 1787, 8.71, 'Largest moon of Uranus.', false, 5);
INSERT INTO public.moon VALUES (17, 'Oberon', 1523, 1787, 13.46, 'Second-largest moon of Uranus.', false, 5);
INSERT INTO public.moon VALUES (18, 'Triton', 2706, 1846, -5.88, 'Largest moon of Neptune, orbits retrograde.', false, 6);
INSERT INTO public.moon VALUES (19, 'Nereid', 340, 1949, 360.14, 'Moon of Neptune with a highly eccentric orbit.', false, 6);
INSERT INTO public.moon VALUES (20, 'Proteus', 420, 1989, 1.12, 'Second-largest moon of Neptune, irregularly shaped.', false, 6);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 12742, 15, 9.81, 'The only planet known to support life.', true, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 6779, -63, 3.71, 'The red planet, potential candidate for future colonization.', false, 1);
INSERT INTO public.planet VALUES (3, 'Proxima b', 11400, -39, 11.00, 'A potentially habitable exoplanet orbiting Proxima Centauri.', false, 2);
INSERT INTO public.planet VALUES (4, 'Venus', 12104, 464, 8.87, 'Second planet from the Sun, with a thick toxic atmosphere.', false, 1);
INSERT INTO public.planet VALUES (5, 'Mercury', 4879, 167, 3.70, 'The smallest planet in the Solar System and closest to the Sun.', false, 1);
INSERT INTO public.planet VALUES (6, 'Jupiter', 139820, -108, 24.79, 'The largest planet in the Solar System.', false, 1);
INSERT INTO public.planet VALUES (7, 'Saturn', 116460, -139, 10.44, 'Known for its extensive ring system.', false, 1);
INSERT INTO public.planet VALUES (8, 'Uranus', 50724, -197, 8.69, 'An ice giant with a unique tilted rotation.', false, 1);
INSERT INTO public.planet VALUES (9, 'Neptune', 49244, -201, 11.15, 'The farthest planet from the Sun in our Solar System.', false, 1);
INSERT INTO public.planet VALUES (10, 'Kepler-22b', 25000, -11, 15.00, 'An exoplanet located in the habitable zone of its star.', false, 2);
INSERT INTO public.planet VALUES (11, 'Kepler-186f', 13000, -30, 10.00, 'An Earth-size exoplanet orbiting within the habitable zone.', false, 2);
INSERT INTO public.planet VALUES (12, 'Gliese 667 Cc', 15100, -20, 12.00, 'A potentially habitable exoplanet orbiting Gliese 667 C.', false, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1392000, 0, 1.0000, 'The star at the center of the Solar System.', true, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 200000, 4, 0.0017, 'The closest star to the Solar System.', false, 1);
INSERT INTO public.star VALUES (3, 'Rigel', 780000, 860, 120000.0000, 'A blue supergiant star in the Orion constellation.', true, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 950000, 642, 126000.0000, 'A red supergiant star in the Orion constellation.', true, 1);
INSERT INTO public.star VALUES (5, 'Sirius', 1200000, 8, 25.4000, 'The brightest star in the night sky, part of Canis Major.', true, 1);
INSERT INTO public.star VALUES (6, 'Vega', 1200000, 25, 40.1200, 'A bright star in the Lyra constellation.', true, 2);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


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
-- Name: comet comet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_unique UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: comet comet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

