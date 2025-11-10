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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
    opponent_goals integer NOT NULL,
    winner_goals integer NOT NULL,
    year integer NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    round character varying(50) NOT NULL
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
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (33, 2, 4, 2018, 236, 237, 'Final');
INSERT INTO public.games VALUES (34, 0, 2, 2018, 238, 239, 'Third Place');
INSERT INTO public.games VALUES (35, 1, 2, 2018, 237, 239, 'Semi-Final');
INSERT INTO public.games VALUES (36, 0, 1, 2018, 236, 238, 'Semi-Final');
INSERT INTO public.games VALUES (37, 2, 3, 2018, 237, 240, 'Quarter-Final');
INSERT INTO public.games VALUES (38, 0, 2, 2018, 239, 241, 'Quarter-Final');
INSERT INTO public.games VALUES (39, 1, 2, 2018, 238, 242, 'Quarter-Final');
INSERT INTO public.games VALUES (40, 0, 2, 2018, 236, 243, 'Quarter-Final');
INSERT INTO public.games VALUES (41, 1, 2, 2018, 239, 244, 'Eighth-Final');
INSERT INTO public.games VALUES (42, 0, 1, 2018, 241, 245, 'Eighth-Final');
INSERT INTO public.games VALUES (43, 2, 3, 2018, 238, 246, 'Eighth-Final');
INSERT INTO public.games VALUES (44, 0, 2, 2018, 242, 247, 'Eighth-Final');
INSERT INTO public.games VALUES (45, 1, 2, 2018, 237, 248, 'Eighth-Final');
INSERT INTO public.games VALUES (46, 1, 2, 2018, 240, 249, 'Eighth-Final');
INSERT INTO public.games VALUES (47, 1, 2, 2018, 243, 250, 'Eighth-Final');
INSERT INTO public.games VALUES (48, 3, 4, 2018, 236, 251, 'Eighth-Final');
INSERT INTO public.games VALUES (49, 0, 1, 2014, 252, 251, 'Final');
INSERT INTO public.games VALUES (50, 0, 3, 2014, 253, 242, 'Third Place');
INSERT INTO public.games VALUES (51, 0, 1, 2014, 251, 253, 'Semi-Final');
INSERT INTO public.games VALUES (52, 1, 7, 2014, 252, 242, 'Semi-Final');
INSERT INTO public.games VALUES (53, 0, 1, 2014, 253, 254, 'Quarter-Final');
INSERT INTO public.games VALUES (54, 0, 1, 2014, 251, 238, 'Quarter-Final');
INSERT INTO public.games VALUES (55, 1, 2, 2014, 242, 244, 'Quarter-Final');
INSERT INTO public.games VALUES (56, 0, 1, 2014, 252, 236, 'Quarter-Final');
INSERT INTO public.games VALUES (57, 1, 2, 2014, 242, 255, 'Eighth-Final');
INSERT INTO public.games VALUES (58, 0, 2, 2014, 244, 243, 'Eighth-Final');
INSERT INTO public.games VALUES (59, 0, 2, 2014, 236, 256, 'Eighth-Final');
INSERT INTO public.games VALUES (60, 1, 2, 2014, 252, 257, 'Eighth-Final');
INSERT INTO public.games VALUES (61, 1, 2, 2014, 253, 247, 'Eighth-Final');
INSERT INTO public.games VALUES (62, 1, 2, 2014, 254, 258, 'Eighth-Final');
INSERT INTO public.games VALUES (63, 0, 1, 2014, 251, 245, 'Eighth-Final');
INSERT INTO public.games VALUES (64, 1, 2, 2014, 238, 259, 'Eighth-Final');


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (236, 'France');
INSERT INTO public.teams VALUES (237, 'Croatia');
INSERT INTO public.teams VALUES (238, 'Belgium');
INSERT INTO public.teams VALUES (239, 'England');
INSERT INTO public.teams VALUES (240, 'Russia');
INSERT INTO public.teams VALUES (241, 'Sweden');
INSERT INTO public.teams VALUES (242, 'Brazil');
INSERT INTO public.teams VALUES (243, 'Uruguay');
INSERT INTO public.teams VALUES (244, 'Colombia');
INSERT INTO public.teams VALUES (245, 'Switzerland');
INSERT INTO public.teams VALUES (246, 'Japan');
INSERT INTO public.teams VALUES (247, 'Mexico');
INSERT INTO public.teams VALUES (248, 'Denmark');
INSERT INTO public.teams VALUES (249, 'Spain');
INSERT INTO public.teams VALUES (250, 'Portugal');
INSERT INTO public.teams VALUES (251, 'Argentina');
INSERT INTO public.teams VALUES (252, 'Germany');
INSERT INTO public.teams VALUES (253, 'Netherlands');
INSERT INTO public.teams VALUES (254, 'Costa Rica');
INSERT INTO public.teams VALUES (255, 'Chile');
INSERT INTO public.teams VALUES (256, 'Nigeria');
INSERT INTO public.teams VALUES (257, 'Algeria');
INSERT INTO public.teams VALUES (258, 'Greece');
INSERT INTO public.teams VALUES (259, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 64, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 259, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games games_opponent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games games_winner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

