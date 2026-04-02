CREATE TYPE game_type AS ENUM ('Regular Season', 'Preseason', 'Play-in Tournament', 'All-Star Game', 'Playoffs', 'Play-In Tournament');

CREATE TABLE IF NOT EXISTS game (
  id INTEGER PRIMARY KEY,
  date date,
  home_team_city varchar(128),
  home_team_name varchar(128),
  home_team_id INTEGER REFERENCES team (id),
  away_team_city varchar(128),
  away_team_name varchar(128),
  away_team_id INTEGER REFERENCES team (id),
  home_team_score INTEGER CONSTRAINT check_home_team_score CHECK (home_team_score >= 0),
  away_team_score INTEGER CONSTRAINT check_away_team_score CHECK (away_team_score >= 0),
  winner_team_id INTEGER REFERENCES team (id) CONSTRAINT check_winner_team CHECK ((winner_team_id = home_team_id) OR (winner_team_id = away_team_id)),
  type game_type,
  subtype varchar(128),
  label varchar(128),
  sublabel varchar(128),
  series_number INTEGER CONSTRAINT check_series_number CHECK (series_number BETWEEN 1 AND 7)
);