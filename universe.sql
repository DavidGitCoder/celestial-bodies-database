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
    description text,
    galaxy_type_id integer NOT NULL,
    distance_from_earth integer,
    number_of_stars integer,
    mass numeric,
    diameter numeric,
    has_supermassive_black_hole boolean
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
-- Name: galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_type (
    galaxy_type_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(50)
);


ALTER TABLE public.galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_type_galaxy_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_type_galaxy_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_type_galaxy_type_id_seq OWNED BY public.galaxy_type.galaxy_type_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer,
    mass numeric,
    orbital_period integer,
    distance_from_planet integer,
    has_atmosphere boolean,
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
    name character varying(30) NOT NULL,
    star_id integer,
    mass numeric,
    orbital_period integer,
    distance_from_star integer,
    has_rings boolean,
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
    name character varying(30) NOT NULL,
    galaxy_id integer,
    mass numeric,
    temperature integer,
    luminosity integer,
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy_type galaxy_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type ALTER COLUMN galaxy_type_id SET DEFAULT nextval('public.galaxy_type_galaxy_type_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (2, 'Andromeda (M31)', 'Large nearby spiral on collision course with Milky Way.', 1, 2537000, 1000000, 1500000000000, 220000, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum (M33)', 'Third-largest Local Group spiral, flocculent arms.', 1, 3000000, 40000, 50000000000, 60000, false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool (M51)', 'Classic grand-design spiral interacting with a companion.', 1, 23000000, 160000, 1000000000000, 60000, true);
INSERT INTO public.galaxy VALUES (5, 'Pinwheel (M101)', 'Large face-on spiral with loosely wound arms.', 1, 21000000, 100000, 1000000000000, 170000, true);
INSERT INTO public.galaxy VALUES (6, 'Sombrero (M104)', 'Prominent bulge and dust lane; often classed lenticular/spiral.', 1, 29000000, 80000, 800000000000, 49000, true);
INSERT INTO public.galaxy VALUES (7, 'NGC 6744', 'Large spiral resembling a stretched Milky Way.', 1, 30000000, 200000, 1000000000000, 200000, true);
INSERT INTO public.galaxy VALUES (8, 'NGC 300', 'Face-on spiral in Sculptor Group, relatively nearby.', 1, 6000000, 40000, 20000000000, 60000, NULL);
INSERT INTO public.galaxy VALUES (9, 'NGC 6742', 'Small spiral galaxy (less commonly referenced).', 1, 100000000, 2000, 10000000000, 30000, NULL);
INSERT INTO public.galaxy VALUES (10, 'NGC 1300', 'Well-known barred-spiral with prominent bar and grand-design arms.', 1, 70000000, 100000, 100000000000, 110000, true);
INSERT INTO public.galaxy VALUES (11, 'NGC 1300 (barred entry)', 'Grand-design barred spiral with a strong central bar.', 2, 70000000, 100000, 100000000000, 110000, true);
INSERT INTO public.galaxy VALUES (12, 'Milky Way (barred entry)', 'Barred spiral containing the Solar System.', 2, 0, 250000, 1500000000000, 105700, true);
INSERT INTO public.galaxy VALUES (13, 'NGC 1365', 'Large barred spiral in Fornax with pronounced bar and dust lanes.', 2, 56000000, 100000, 1000000000000, 110000, true);
INSERT INTO public.galaxy VALUES (14, 'NGC 1097', 'Barred spiral with central active nucleus and ring structure.', 2, 45000000, 50000, 500000000000, 90000, true);
INSERT INTO public.galaxy VALUES (15, 'NGC 1672', 'Barred spiral with strong star-forming regions.', 2, 60000000, 70000, 600000000000, 70000, true);
INSERT INTO public.galaxy VALUES (16, 'NGC 1512', 'Barred spiral with inner ring and extended arms.', 2, 32000000, 30000, 300000000000, 60000, true);
INSERT INTO public.galaxy VALUES (17, 'NGC 2535', 'Interacting barred spiral with distorted arms.', 2, 100000000, 20000, 200000000000, 80000, NULL);
INSERT INTO public.galaxy VALUES (18, 'NGC 1398', 'Large barred spiral in Fornax cluster with bright ring.', 2, 65000000, 80000, 800000000000, 90000, true);
INSERT INTO public.galaxy VALUES (19, 'NGC 1309', 'Barred spiral used in distance ladder studies.', 2, 100000000, 40000, 400000000000, 70000, NULL);
INSERT INTO public.galaxy VALUES (20, 'NGC 2903', 'Barred spiral with active star formation in arms.', 2, 3000000, 200000, 100000000000, 80000, true);
INSERT INTO public.galaxy VALUES (21, 'M87 (NGC 4486)', 'Giant elliptical at Virgo cluster center with prominent jet.', 3, 53000000, 2000000, 6000000000000, 120000, true);
INSERT INTO public.galaxy VALUES (22, 'M49 (NGC 4472)', 'Massive elliptical in Virgo cluster.', 3, 56000000, 500000, 2000000000000, 150000, true);
INSERT INTO public.galaxy VALUES (23, 'M32 (NGC 221)', 'Compact elliptical satellite of Andromeda.', 3, 2537000, 3000, 3000000000, 6500, true);
INSERT INTO public.galaxy VALUES (24, 'M60 (NGC 4649)', 'Large elliptical in Virgo with X-ray halo.', 3, 54000000, 1000000, 2000000000000, 120000, true);
INSERT INTO public.galaxy VALUES (25, 'M59 (NGC 4621)', 'Elliptical galaxy in Virgo cluster.', 3, 54000000, 200000, 800000000000, 60000, true);
INSERT INTO public.galaxy VALUES (26, 'NGC 5128 (Centaurus A)', 'Peculiar elliptical/lenticular with dust lane and radio lobes.', 3, 13000000, 100000, 1000000000000, 60000, true);
INSERT INTO public.galaxy VALUES (27, 'NGC 1407', 'Massive elliptical in Eridanus group.', 3, 80000000, 300000, 1000000000000, 200000, true);
INSERT INTO public.galaxy VALUES (28, 'NGC 1344', 'Elliptical galaxy in Fornax region.', 3, 70000000, 50000, 500000000000, 60000, NULL);
INSERT INTO public.galaxy VALUES (29, 'NGC 3414', 'Peculiar elliptical with shell structures.', 3, 125000000, 100000, 800000000000, 100000, NULL);
INSERT INTO public.galaxy VALUES (30, 'IC 1101', 'One of the largest known elliptical galaxies in a cluster.', 3, 2147483647, 10000000, 40000000000000, 600000, true);
INSERT INTO public.galaxy VALUES (31, 'Large Magellanic Cloud (LMC)', 'Satellite irregular galaxy of the Milky Way, rich in star formation.', 4, 163000, 10000, 15000000000, 14000, NULL);
INSERT INTO public.galaxy VALUES (32, 'Small Magellanic Cloud (SMC)', 'Smaller satellite irregular of the Milky Way.', 4, 200000, 7000, 7000000000, 7000, NULL);
INSERT INTO public.galaxy VALUES (33, 'IC 10', 'Starburst irregular in Local Group; high star-formation.', 4, 2500000, 50, 800000000, 5000, NULL);
INSERT INTO public.galaxy VALUES (34, 'NGC 6822 (Barnard''s Galaxy)', 'Isolated Local Group irregular with H II regions.', 4, 1600000, 1000, 1000000000, 7000, NULL);
INSERT INTO public.galaxy VALUES (35, 'NGC 4449', 'Magellanic-type irregular with active star formation.', 4, 12500000, 2000, 5000000000, 30000, NULL);
INSERT INTO public.galaxy VALUES (36, 'IC 1613', 'Dwarf irregular in Local Group with low metallicity.', 4, 750000, 50, 100000000, 10000, NULL);
INSERT INTO public.galaxy VALUES (37, 'M82 (Cigar Galaxy)', 'Starburst galaxy distorted by interaction with M81; irregular/peculiar.', 4, 12000000, 30000, 100000000000, 37000, true);
INSERT INTO public.galaxy VALUES (38, 'Holmberg II', 'Dwarf irregular in M81 group with large HI holes.', 4, 11200000, 100, 1000000000, 10000, NULL);
INSERT INTO public.galaxy VALUES (39, 'Sextans A', 'Isolated dwarf irregular with young stellar populations.', 4, 4400000, 10, 100000000, 5000, NULL);
INSERT INTO public.galaxy VALUES (40, 'DDO 210', 'Dwarf irregular (Aquarius Dwarf) in Local Group.', 4, 3300000, 20, 30000000, 1700, NULL);
INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy; a barred spiral containing the Solar System.', 1, 0, 250000, 1500000000000, 105700, true);


--
-- Data for Name: galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_type VALUES (1, 'Spiral', NULL);
INSERT INTO public.galaxy_type VALUES (2, 'Elliptical', NULL);
INSERT INTO public.galaxy_type VALUES (3, 'Barred Spiral', NULL);
INSERT INTO public.galaxy_type VALUES (4, 'Irregular', NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'Moon', 3, 0.0123, 27, 384400, false, 'Earth''s natural satellite.');
INSERT INTO public.moon VALUES (22, 'Phobos', 4, 0.000000010659, 0, 9377, false, 'Inner small moon of Mars.');
INSERT INTO public.moon VALUES (23, 'Deimos', 4, 0.000000001476, 1, 23460, false, 'Outer small moon of Mars.');
INSERT INTO public.moon VALUES (24, 'Io', 5, 0.015, 1, 421700, false, 'Volcanically active Galilean moon.');
INSERT INTO public.moon VALUES (25, 'Europa', 5, 0.008, 3, 670900, false, 'Icy Galilean moon with subsurface ocean.');
INSERT INTO public.moon VALUES (26, 'Ganymede', 5, 0.025, 7, 1070400, false, 'Largest moon in the Solar System.');
INSERT INTO public.moon VALUES (27, 'Callisto', 5, 0.018, 16, 1882700, false, 'Heavily cratered icy moon.');
INSERT INTO public.moon VALUES (28, 'Titan', 6, 0.0225, 16, 1221870, true, 'Large moon with thick nitrogen-rich atmosphere.');
INSERT INTO public.moon VALUES (29, 'Enceladus', 6, 0.0000108, 1, 237948, false, 'Cryovolcanic moon with plume activity.');
INSERT INTO public.moon VALUES (30, 'Mimas', 6, 0.00000375, 1, 185540, false, 'Small cratered moon (''Death Star''-like).');
INSERT INTO public.moon VALUES (31, 'Triton', 8, 0.0036, -5, 354760, true, 'Large retrograde moon with thin atmosphere.');
INSERT INTO public.moon VALUES (32, 'Proteus', 8, 0.0000044, 1, 117646, false, 'Irregular inner moon of Neptune.');
INSERT INTO public.moon VALUES (33, 'Miranda', 7, 0.000066, 34, 129390, false, 'Small, geologically varied moon of Uranus.');
INSERT INTO public.moon VALUES (34, 'Charon', 20, 0.012, NULL, 19571, false, 'Large moon of Pluto (if Pluto exists as planet_id 21).');
INSERT INTO public.moon VALUES (35, 'Proxima b Moon A', 9, 0.001, 10, 500000, false, 'Hypothetical moon orbiting Proxima b.');
INSERT INTO public.moon VALUES (36, 'Kepler-186f Moon A', 11, 0.002, 20, 384000, false, 'Hypothetical moon of Kepler-186f.');
INSERT INTO public.moon VALUES (37, 'TRAPPIST-1e Moon A', 12, 0.0015, 8, 300000, false, 'Representative moon for TRAPPIST-1e.');
INSERT INTO public.moon VALUES (38, 'HD 209458 b Moon A', 13, 0.01, 3, 200000, false, 'Hypothetical moon of HD 209458 b.');
INSERT INTO public.moon VALUES (39, 'GJ 1214 b Moon A', 14, 0.005, 10, 250000, false, 'Representative moon for GJ 1214 b.');
INSERT INTO public.moon VALUES (40, 'Planet X Moon 1', 20, 0.0007, 60, 400000, false, 'Representative moon orbiting Planet X in NGC 1300.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 0.055, 88, 57900000, false, 'Small rocky planet in the inner system.');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 0.815, 225, 108200000, false, 'Thick CO2 atmosphere and extreme greenhouse effect.');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 1.00, 365, 149600000, false, 'Habitable rocky planet with liquid water.');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 0.107, 687, 227900000, false, 'Rust-red rocky planet with thin atmosphere.');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 317.8, 4333, 778500000, true, 'Gas giant with strong magnetic field and many moons.');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 95.2, 10759, 1433500000, true, 'Gas giant famous for prominent rings.');
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 14.5, 30687, 2147483647, true, 'Ice giant with extreme axial tilt. (distance clamped)');
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 17.1, 60190, 2147483647, true, 'Ice giant with strong winds and Triton moon. (distance clamped)');
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 1.27, 11, 7000000, false, 'Possible rocky exoplanet orbiting Proxima Centauri.');
INSERT INTO public.planet VALUES (10, 'Sirius b Planet A', 3, 0.8, 250, 500000000, false, 'Hypothetical planet orbiting Sirius A (representative).');
INSERT INTO public.planet VALUES (20, 'Planet X (NGC 1300 Star A b)', 10, 0.9, 400, 120000000, false, 'Representative exoplanet orbiting a star in NGC 1300.');
INSERT INTO public.planet VALUES (11, 'Kepler-186f', 10, 1.4, 130, 220000000, false, 'Earth-size exoplanet in habitable zone (representative).');
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1e', 10, 0.62, 6, 6100000, false, 'Rocky exoplanet in TRAPPIST-1 habitable zone (representative).');
INSERT INTO public.planet VALUES (13, 'HD 209458 b (Osiris)', 10, 220.0, 3, 7400000, false, 'Hot Jupiter with evaporating atmosphere (representative).');
INSERT INTO public.planet VALUES (14, 'GJ 1214 b', 10, 6.6, 38, 14000000, false, 'Mini-Neptune / water-world candidate (representative).');
INSERT INTO public.planet VALUES (15, 'Kepler-22b', 10, 36, 290, 150000000, false, 'Super-Earth / mini-Neptune in habitable zone (representative).');
INSERT INTO public.planet VALUES (16, 'Gliese 581d', 10, 7.1, 66, 72000000, false, 'Super-Earth candidate in habitable zone (representative).');
INSERT INTO public.planet VALUES (17, 'WASP-12b', 10, 450.0, 1, 4000000, false, 'Extremely hot, tidally distorted hot Jupiter (representative).');
INSERT INTO public.planet VALUES (18, 'Kepler-10b', 10, 3.3, 1, 2600000, false, 'Rocky ultra-short-period exoplanet (representative).');
INSERT INTO public.planet VALUES (19, 'HD 189733 b', 10, 365, 2, 6000000, false, 'Well-studied hot Jupiter with haze in atmosphere (representative).');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 1, 1.00, 5778, 1, 'G-type main-sequence star; the Sun.');
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 0.12, 3042, 0, 'Red dwarf in the Alpha Centauri system; nearest star to the Sun.');
INSERT INTO public.star VALUES (3, 'Sirius A', 1, 2.06, 9940, 25, 'Bright A-type main-sequence star in the Milky Way.');
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 11.6, 3500, 126000, 'Red supergiant in the Milky Way (variable).');
INSERT INTO public.star VALUES (5, 'Rigel', 1, 21.0, 12100, 120000, 'Blue supergiant in the Milky Way.');
INSERT INTO public.star VALUES (6, 'R136a1', 7, 315, 53000, 8200000, 'One of the most massive known stars (in R136 cluster, NGC 6744 entry used as proxy).');
INSERT INTO public.star VALUES (7, 'Vega', 1, 2.14, 9602, 40, 'A-type main-sequence star in the Milky Way.');
INSERT INTO public.star VALUES (8, 'Antares', 1, 12.4, 3500, 75000, 'Red supergiant in the Milky Way.');
INSERT INTO public.star VALUES (9, 'Mira (Omicron Ceti)', 1, 1.18, 2918, 10, 'Pulsating red giant in the Milky Way.');
INSERT INTO public.star VALUES (10, 'NGC 1300 Star A', 10, 1.5, 6000, 5, 'Representative bright star within NGC 1300.');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 40, true);


--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_type_galaxy_type_id_seq', 4, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 10, true);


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
-- Name: galaxy_type galaxy_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_name_key UNIQUE (name);


--
-- Name: galaxy_type galaxy_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_pkey PRIMARY KEY (galaxy_type_id);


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
-- Name: galaxy galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_type_id_fkey FOREIGN KEY (galaxy_type_id) REFERENCES public.galaxy_type(galaxy_type_id);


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

