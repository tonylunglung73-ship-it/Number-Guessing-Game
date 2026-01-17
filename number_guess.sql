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
    game_id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL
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
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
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

INSERT INTO public.games VALUES (1, 25, 558);
INSERT INTO public.games VALUES (2, 25, 736);
INSERT INTO public.games VALUES (3, 26, 826);
INSERT INTO public.games VALUES (4, 26, 44);
INSERT INTO public.games VALUES (5, 25, 863);
INSERT INTO public.games VALUES (6, 25, 496);
INSERT INTO public.games VALUES (7, 25, 306);
INSERT INTO public.games VALUES (8, 27, 381);
INSERT INTO public.games VALUES (9, 27, 494);
INSERT INTO public.games VALUES (10, 28, 715);
INSERT INTO public.games VALUES (11, 28, 991);
INSERT INTO public.games VALUES (12, 27, 72);
INSERT INTO public.games VALUES (13, 27, 955);
INSERT INTO public.games VALUES (14, 27, 272);
INSERT INTO public.games VALUES (15, 29, 365);
INSERT INTO public.games VALUES (16, 29, 230);
INSERT INTO public.games VALUES (17, 30, 578);
INSERT INTO public.games VALUES (18, 30, 461);
INSERT INTO public.games VALUES (19, 29, 7);
INSERT INTO public.games VALUES (20, 29, 629);
INSERT INTO public.games VALUES (21, 29, 636);
INSERT INTO public.games VALUES (22, 31, 111);
INSERT INTO public.games VALUES (23, 31, 489);
INSERT INTO public.games VALUES (24, 32, 142);
INSERT INTO public.games VALUES (25, 32, 380);
INSERT INTO public.games VALUES (26, 31, 684);
INSERT INTO public.games VALUES (27, 31, 524);
INSERT INTO public.games VALUES (28, 31, 15);
INSERT INTO public.games VALUES (29, 33, 128);
INSERT INTO public.games VALUES (30, 33, 76);
INSERT INTO public.games VALUES (31, 34, 999);
INSERT INTO public.games VALUES (32, 34, 354);
INSERT INTO public.games VALUES (33, 33, 689);
INSERT INTO public.games VALUES (34, 33, 939);
INSERT INTO public.games VALUES (35, 33, 847);
INSERT INTO public.games VALUES (36, 35, 243);
INSERT INTO public.games VALUES (37, 35, 338);
INSERT INTO public.games VALUES (38, 36, 898);
INSERT INTO public.games VALUES (39, 36, 75);
INSERT INTO public.games VALUES (40, 35, 193);
INSERT INTO public.games VALUES (41, 35, 897);
INSERT INTO public.games VALUES (42, 35, 407);
INSERT INTO public.games VALUES (43, 37, 266);
INSERT INTO public.games VALUES (44, 37, 751);
INSERT INTO public.games VALUES (45, 38, 529);
INSERT INTO public.games VALUES (46, 38, 629);
INSERT INTO public.games VALUES (47, 37, 873);
INSERT INTO public.games VALUES (48, 37, 241);
INSERT INTO public.games VALUES (49, 37, 367);
INSERT INTO public.games VALUES (50, 39, 384);
INSERT INTO public.games VALUES (51, 39, 549);
INSERT INTO public.games VALUES (52, 40, 451);
INSERT INTO public.games VALUES (53, 40, 970);
INSERT INTO public.games VALUES (54, 39, 430);
INSERT INTO public.games VALUES (55, 39, 710);
INSERT INTO public.games VALUES (56, 39, 186);
INSERT INTO public.games VALUES (57, 41, 11);
INSERT INTO public.games VALUES (58, 41, 516);
INSERT INTO public.games VALUES (59, 42, 170);
INSERT INTO public.games VALUES (60, 42, 474);
INSERT INTO public.games VALUES (61, 41, 685);
INSERT INTO public.games VALUES (62, 41, 130);
INSERT INTO public.games VALUES (63, 41, 165);
INSERT INTO public.games VALUES (64, 43, 942);
INSERT INTO public.games VALUES (65, 43, 641);
INSERT INTO public.games VALUES (66, 44, 788);
INSERT INTO public.games VALUES (67, 44, 613);
INSERT INTO public.games VALUES (68, 43, 294);
INSERT INTO public.games VALUES (69, 43, 62);
INSERT INTO public.games VALUES (70, 43, 454);
INSERT INTO public.games VALUES (71, 45, 71);
INSERT INTO public.games VALUES (72, 45, 629);
INSERT INTO public.games VALUES (73, 46, 73);
INSERT INTO public.games VALUES (74, 46, 782);
INSERT INTO public.games VALUES (75, 45, 867);
INSERT INTO public.games VALUES (76, 45, 587);
INSERT INTO public.games VALUES (77, 45, 233);
INSERT INTO public.games VALUES (78, 47, 314);
INSERT INTO public.games VALUES (79, 47, 801);
INSERT INTO public.games VALUES (80, 48, 301);
INSERT INTO public.games VALUES (81, 48, 92);
INSERT INTO public.games VALUES (82, 47, 632);
INSERT INTO public.games VALUES (83, 47, 455);
INSERT INTO public.games VALUES (84, 47, 325);
INSERT INTO public.games VALUES (85, 49, 566);
INSERT INTO public.games VALUES (86, 49, 878);
INSERT INTO public.games VALUES (87, 50, 639);
INSERT INTO public.games VALUES (88, 50, 481);
INSERT INTO public.games VALUES (89, 49, 955);
INSERT INTO public.games VALUES (90, 49, 81);
INSERT INTO public.games VALUES (91, 49, 283);
INSERT INTO public.games VALUES (92, 51, 65);
INSERT INTO public.games VALUES (93, 51, 930);
INSERT INTO public.games VALUES (94, 52, 930);
INSERT INTO public.games VALUES (95, 52, 199);
INSERT INTO public.games VALUES (96, 51, 883);
INSERT INTO public.games VALUES (97, 51, 442);
INSERT INTO public.games VALUES (98, 51, 850);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'alung', 0, NULL);
INSERT INTO public.users VALUES (2, 'user_1768647655104', 0, NULL);
INSERT INTO public.users VALUES (3, 'user_1768647655103', 0, NULL);
INSERT INTO public.users VALUES (4, 'user_1768647672953', 0, NULL);
INSERT INTO public.users VALUES (5, 'user_1768647672952', 0, NULL);
INSERT INTO public.users VALUES (6, 'user_1768647684427', 0, NULL);
INSERT INTO public.users VALUES (7, 'user_1768647684426', 0, NULL);
INSERT INTO public.users VALUES (8, 'user_1768647910372', 0, NULL);
INSERT INTO public.users VALUES (9, 'user_1768647910371', 0, NULL);
INSERT INTO public.users VALUES (10, 'user_1768648293915', 0, NULL);
INSERT INTO public.users VALUES (11, 'user_1768648293914', 0, NULL);
INSERT INTO public.users VALUES (12, 'user_1768648307998', 0, NULL);
INSERT INTO public.users VALUES (13, 'user_1768648307997', 0, NULL);
INSERT INTO public.users VALUES (14, 'as', 0, NULL);
INSERT INTO public.users VALUES (15, 'user_1768648419131', 0, NULL);
INSERT INTO public.users VALUES (16, 'user_1768648419130', 0, NULL);
INSERT INTO public.users VALUES (17, 'user_1768648421538', 0, NULL);
INSERT INTO public.users VALUES (18, 'user_1768648421537', 0, NULL);
INSERT INTO public.users VALUES (19, 'user_1768648424197', 0, NULL);
INSERT INTO public.users VALUES (20, 'user_1768648424196', 0, NULL);
INSERT INTO public.users VALUES (21, 'user_1768648513514', 0, NULL);
INSERT INTO public.users VALUES (22, 'user_1768648513513', 0, NULL);
INSERT INTO public.users VALUES (23, 'user_1768648520361', 0, NULL);
INSERT INTO public.users VALUES (24, 'user_1768648520360', 0, NULL);
INSERT INTO public.users VALUES (25, 'user_1768648646255', 0, NULL);
INSERT INTO public.users VALUES (26, 'user_1768648646254', 0, NULL);
INSERT INTO public.users VALUES (27, 'user_1768649055980', 0, NULL);
INSERT INTO public.users VALUES (28, 'user_1768649055979', 0, NULL);
INSERT INTO public.users VALUES (29, 'user_1768649068889', 0, NULL);
INSERT INTO public.users VALUES (30, 'user_1768649068888', 0, NULL);
INSERT INTO public.users VALUES (31, 'user_1768649075537', 0, NULL);
INSERT INTO public.users VALUES (32, 'user_1768649075536', 0, NULL);
INSERT INTO public.users VALUES (33, 'user_1768649299643', 0, NULL);
INSERT INTO public.users VALUES (34, 'user_1768649299642', 0, NULL);
INSERT INTO public.users VALUES (35, 'user_1768649635109', 0, NULL);
INSERT INTO public.users VALUES (36, 'user_1768649635108', 0, NULL);
INSERT INTO public.users VALUES (37, 'user_1768649877449', 0, NULL);
INSERT INTO public.users VALUES (38, 'user_1768649877448', 0, NULL);
INSERT INTO public.users VALUES (39, 'user_1768649895155', 0, NULL);
INSERT INTO public.users VALUES (40, 'user_1768649895154', 0, NULL);
INSERT INTO public.users VALUES (41, 'user_1768650266782', 0, NULL);
INSERT INTO public.users VALUES (42, 'user_1768650266781', 0, NULL);
INSERT INTO public.users VALUES (43, 'user_1768650467984', 0, NULL);
INSERT INTO public.users VALUES (44, 'user_1768650467983', 0, NULL);
INSERT INTO public.users VALUES (45, 'user_1768650652623', 0, NULL);
INSERT INTO public.users VALUES (46, 'user_1768650652622', 0, NULL);
INSERT INTO public.users VALUES (47, 'user_1768650993074', 0, NULL);
INSERT INTO public.users VALUES (48, 'user_1768650993073', 0, NULL);
INSERT INTO public.users VALUES (49, 'user_1768651158056', 0, NULL);
INSERT INTO public.users VALUES (50, 'user_1768651158055', 0, NULL);
INSERT INTO public.users VALUES (51, 'user_1768651231086', 0, NULL);
INSERT INTO public.users VALUES (52, 'user_1768651231085', 0, NULL);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 98, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 52, true);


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
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

