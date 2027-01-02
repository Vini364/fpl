import requests
import psycopg
import os
from dotenv import load_dotenv

load_dotenv()
password = os.getenv('PASSWORD')
host = os.getenv('FPL_HOST')
port = os.getenv('FPL_PORT')

resp = (requests.get("https://fantasy.premierleague.com/api/bootstrap-static/"))
resp.raise_for_status()
  
res = resp.json()

teams = res['teams']
gameweeks = res['events']
players = res['elements']


fix = (requests.get("https://fantasy.premierleague.com/api/fixtures/"))
fix.raise_for_status()
fixtures = fix.json()



with psycopg.connect(f"dbname = fpl user = postgres password = {password} host = {host} port = {port}") as conn:
  with conn.cursor() as cur:
    for i in range(len(teams)):
      cur.execute("""
      INSERT INTO teams (name, team_id)
      VALUES (%(name)s, %(id)s)
      ON CONFLICT (team_id) DO NOTHING;
      """,
      {'name': teams[i]['name'], 'id': teams[i]['id']})

    for i in gameweeks:
      cur.execute("""
      INSERT INTO gameweeks (gameweek_id, deadline_time, finished)
      VALUES (%(id)s, %(time)s, %(finished)s)
      ON CONFLICT(gameweek_id) DO UPDATE 
      SET finished = EXCLUDED.finished, 
      deadline_time = EXCLUDED.deadline_time
      ;
      """,
      {'id': i['id'], 'time': i['deadline_time'], 'finished': i['finished']})

    for i in fixtures:
      cur.execute("""
      INSERT INTO fixtures (fixture_id, gameweek_id, 
      home_team, away_team, kickoff, 
      home_score, away_score)
      VALUES (%(fixture_id)s, %(gameweek_id)s, 
      %(home_team)s, %(away_team)s,
      %(kickoff)s,%(home_score)s, 
      %(away_score)s)
      ON CONFLICT(fixture_id) DO UPDATE SET kickoff = EXCLUDED.kickoff, 
      gameweek_id = EXCLUDED.gameweek_id,
      away_score = EXCLUDED.away_score, 
      home_score = EXCLUDED.home_score;
      """,
      {'fixture_id': i['id'], 'gameweek_id': i['event'], 
       'home_team': i['team_h'], 'away_team': i['team_a'], 
       'kickoff': i['kickoff_time'], 'home_score': i['team_h_score'], 
       'away_score': i['team_a_score']})

    for i in players:
      cur.execute("""
      INSERT INTO players (price, name, team_id, status, player_id, position)
      VALUES(%(price)s, %(name)s, %(team_id)s, 
      %(status)s, %(player_id)s, %(position)s)
      ON CONFLICT(player_id) DO UPDATE SET
      team_id = EXCLUDED.team_id,
      position = EXCLUDED.position,
      status = EXCLUDED.status, 
      price = EXCLUDED.price;
      """,
      {'price': i['now_cost'], 'name': (i['first_name'] + " " + i['second_name']), 
       'team_id': i['team'], 'status': i['status'], 
       'player_id': i['id'], 'position': i['element_type']})
    
    for i in players:
      get_match = requests.get(f"https://fantasy.premierleague.com/api/element-summary/{i['id']}/")
      get_match.raise_for_status()
      matches = get_match.json()
      for match in matches['history']:
        cur.execute("""
                      INSERT INTO match_stats (fixture_id, player_id, goals, 
                      assists, points, minutes, was_home)
                      VALUES(%(fixture_id)s, %(player_id)s, %(goals)s, 
                      %(assists)s, %(points)s, %(minutes)s, %(was_home)s)
                      ON CONFLICT(fixture_id, player_id) DO UPDATE SET 
                      minutes = EXCLUDED.minutes,
                      goals = EXCLUDED.goals,
                      assists = EXCLUDED.assists, 
                      was_home = EXCLUDED.was_home,
                      points = EXCLUDED.points
                      """,
                      {'fixture_id': match['fixture'], 'minutes': match['minutes'], 
                       'was_home': match['was_home'], 'goals': match['goals_scored'],
                       'assists': match['assists'], 'points': match['total_points'], 
                       'player_id': i['id']})
  conn.commit()