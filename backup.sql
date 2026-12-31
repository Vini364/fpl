--
-- PostgreSQL database dump
--

\restrict OKv8p3khf9EHqEnvA9ybZld27rcu13P0xZhEuoIhtn9h6G5y3lFNU5ueRPRUdAl

-- Dumped from database version 19.0 (Debian 19.0-2.pgdg13+1)
-- Dumped by pg_dump version 19.0 (Debian 19.0-2.pgdg13+1)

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
-- Name: fixtures; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fixtures (
    fixture_id integer NOT NULL,
    gameweek_id integer,
    home_team integer NOT NULL,
    away_team integer NOT NULL,
    kickoff timestamp with time zone,
    home_score integer,
    away_score integer
);


ALTER TABLE public.fixtures OWNER TO postgres;

--
-- Name: gameweeks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.gameweeks (
    gameweek_id integer NOT NULL,
    deadline_time timestamp with time zone NOT NULL,
    finished boolean NOT NULL
);


ALTER TABLE public.gameweeks OWNER TO postgres;

--
-- Name: match_stats; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.match_stats (
    fixture_id integer NOT NULL,
    player_id integer NOT NULL,
    goals integer NOT NULL,
    assists integer NOT NULL,
    points integer NOT NULL,
    minutes integer NOT NULL,
    was_home boolean NOT NULL
);


ALTER TABLE public.match_stats OWNER TO postgres;

--
-- Name: players; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.players (
    price integer NOT NULL,
    name text NOT NULL,
    team_id integer,
    status text NOT NULL,
    player_id integer NOT NULL,
    "position" integer NOT NULL
);


ALTER TABLE public.players OWNER TO postgres;

--
-- Name: teams; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teams (
    name text NOT NULL,
    team_id integer NOT NULL
);


ALTER TABLE public.teams OWNER TO postgres;

--
-- Data for Name: fixtures; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fixtures (fixture_id, gameweek_id, home_team, away_team, kickoff, home_score, away_score) FROM stdin;
\.


--
-- Data for Name: gameweeks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.gameweeks (gameweek_id, deadline_time, finished) FROM stdin;
\.


--
-- Data for Name: match_stats; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.match_stats (fixture_id, player_id, goals, assists, points, minutes, was_home) FROM stdin;
\.


--
-- Data for Name: players; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.players (price, name, team_id, status, player_id, "position") FROM stdin;
\.


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teams (name, team_id) FROM stdin;
\.


--
-- Name: fixtures fixtures_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fixtures
    ADD CONSTRAINT fixtures_pkey PRIMARY KEY (fixture_id);


--
-- Name: gameweeks gameweeks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.gameweeks
    ADD CONSTRAINT gameweeks_pkey PRIMARY KEY (gameweek_id);


--
-- Name: match_stats match_stats_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.match_stats
    ADD CONSTRAINT match_stats_pkey PRIMARY KEY (fixture_id, player_id);


--
-- Name: players players_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.players
    ADD CONSTRAINT players_pkey PRIMARY KEY (player_id);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: fixtures fixtures_away_team_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fixtures
    ADD CONSTRAINT fixtures_away_team_fkey FOREIGN KEY (away_team) REFERENCES public.teams(team_id);


--
-- Name: fixtures fixtures_gameweek_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fixtures
    ADD CONSTRAINT fixtures_gameweek_id_fkey FOREIGN KEY (gameweek_id) REFERENCES public.gameweeks(gameweek_id);


--
-- Name: fixtures fixtures_home_team_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fixtures
    ADD CONSTRAINT fixtures_home_team_fkey FOREIGN KEY (home_team) REFERENCES public.teams(team_id);


--
-- Name: match_stats match_stats_fixture_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.match_stats
    ADD CONSTRAINT match_stats_fixture_id_fkey FOREIGN KEY (fixture_id) REFERENCES public.fixtures(fixture_id);


--
-- Name: match_stats match_stats_player_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.match_stats
    ADD CONSTRAINT match_stats_player_id_fkey FOREIGN KEY (player_id) REFERENCES public.players(player_id);


--
-- Name: players players_team_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.players
    ADD CONSTRAINT players_team_id_fkey FOREIGN KEY (team_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

\unrestrict OKv8p3khf9EHqEnvA9ybZld27rcu13P0xZhEuoIhtn9h6G5y3lFNU5ueRPRUdAl

