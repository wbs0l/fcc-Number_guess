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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    user_id integer NOT NULL,
    game_id integer NOT NULL,
    guesses integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (31, 1, 779);
INSERT INTO public.games VALUES (31, 2, 486);
INSERT INTO public.games VALUES (32, 3, 147);
INSERT INTO public.games VALUES (32, 4, 906);
INSERT INTO public.games VALUES (31, 5, 100);
INSERT INTO public.games VALUES (31, 6, 478);
INSERT INTO public.games VALUES (31, 7, 123);
INSERT INTO public.games VALUES (33, 8, 869);
INSERT INTO public.games VALUES (33, 9, 947);
INSERT INTO public.games VALUES (34, 10, 632);
INSERT INTO public.games VALUES (34, 11, 561);
INSERT INTO public.games VALUES (33, 12, 570);
INSERT INTO public.games VALUES (33, 13, 268);
INSERT INTO public.games VALUES (33, 14, 379);
INSERT INTO public.games VALUES (35, 15, 714);
INSERT INTO public.games VALUES (35, 16, 146);
INSERT INTO public.games VALUES (36, 17, 960);
INSERT INTO public.games VALUES (36, 18, 979);
INSERT INTO public.games VALUES (35, 19, 739);
INSERT INTO public.games VALUES (35, 20, 242);
INSERT INTO public.games VALUES (35, 21, 558);
INSERT INTO public.games VALUES (37, 22, 840);
INSERT INTO public.games VALUES (37, 23, 244);
INSERT INTO public.games VALUES (38, 24, 221);
INSERT INTO public.games VALUES (38, 25, 797);
INSERT INTO public.games VALUES (37, 26, 442);
INSERT INTO public.games VALUES (37, 27, 255);
INSERT INTO public.games VALUES (37, 28, 605);
INSERT INTO public.games VALUES (39, 29, 620);
INSERT INTO public.games VALUES (39, 30, 190);
INSERT INTO public.games VALUES (40, 31, 111);
INSERT INTO public.games VALUES (40, 32, 669);
INSERT INTO public.games VALUES (39, 33, 36);
INSERT INTO public.games VALUES (39, 34, 603);
INSERT INTO public.games VALUES (39, 35, 201);
INSERT INTO public.games VALUES (48, 36, 133);
INSERT INTO public.games VALUES (48, 37, 895);
INSERT INTO public.games VALUES (49, 38, 545);
INSERT INTO public.games VALUES (49, 39, 241);
INSERT INTO public.games VALUES (48, 40, 350);
INSERT INTO public.games VALUES (48, 41, 9);
INSERT INTO public.games VALUES (48, 42, 866);
INSERT INTO public.games VALUES (50, 43, 264);
INSERT INTO public.games VALUES (50, 44, 109);
INSERT INTO public.games VALUES (51, 45, 984);
INSERT INTO public.games VALUES (51, 46, 410);
INSERT INTO public.games VALUES (50, 47, 409);
INSERT INTO public.games VALUES (50, 48, 344);
INSERT INTO public.games VALUES (50, 49, 394);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1770446946692');
INSERT INTO public.users VALUES (3, 'user_1770446946691');
INSERT INTO public.users VALUES (8, 'user_1770447056656');
INSERT INTO public.users VALUES (10, 'user_1770447056655');
INSERT INTO public.users VALUES (15, 'maria');
INSERT INTO public.users VALUES (19, 'user_1770448397557');
INSERT INTO public.users VALUES (20, 'user_1770448397556');
INSERT INTO public.users VALUES (21, 'user_1770451507304');
INSERT INTO public.users VALUES (22, 'user_1770451507303');
INSERT INTO public.users VALUES (23, 'user_1770451625529');
INSERT INTO public.users VALUES (24, 'user_1770451625528');
INSERT INTO public.users VALUES (25, 'user_1770451956542');
INSERT INTO public.users VALUES (26, 'user_1770451956541');
INSERT INTO public.users VALUES (27, 'user_1770452460954');
INSERT INTO public.users VALUES (28, 'user_1770452460953');
INSERT INTO public.users VALUES (29, 'user_1770452608680');
INSERT INTO public.users VALUES (30, 'user_1770452608679');
INSERT INTO public.users VALUES (31, 'user_1770452785220');
INSERT INTO public.users VALUES (32, 'user_1770452785219');
INSERT INTO public.users VALUES (33, 'user_1770452837895');
INSERT INTO public.users VALUES (34, 'user_1770452837894');
INSERT INTO public.users VALUES (35, 'user_1770453308367');
INSERT INTO public.users VALUES (36, 'user_1770453308366');
INSERT INTO public.users VALUES (37, 'user_1770453350651');
INSERT INTO public.users VALUES (38, 'user_1770453350650');
INSERT INTO public.users VALUES (39, 'user_1770453507952');
INSERT INTO public.users VALUES (40, 'user_1770453507951');
INSERT INTO public.users VALUES (41, 'user_1770453524540');
INSERT INTO public.users VALUES (43, 'user_1770453524539');
INSERT INTO public.users VALUES (48, 'user_1770453605765');
INSERT INTO public.users VALUES (49, 'user_1770453605764');
INSERT INTO public.users VALUES (50, 'user_1770453639491');
INSERT INTO public.users VALUES (51, 'user_1770453639490');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 49, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 51, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games fk_user_games; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT fk_user_games FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

