CREATE TYPE team_league as ENUM ('BAA', 'CBA', 'EuroCup', 'VTB United League', 'NBA', 'EuroLeague', 'Liga Nacional', 'NBB', 'LBA', 'NBL', 'Israeli Premier League', 'Liga ACB');

CREATE TABLE IF NOT EXISTS team (
  id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  team_id INTEGER,
  name varchar(128),
  name_abbrev varchar(16),
  city varchar(128),
  year_founded INTEGER CONSTRAINT check_season_founded CHECK (year_founded BETWEEN 1500 AND 2100),
  year_active_until INTEGER CONSTRAINT check_season_active_until CHECK (year_active_until BETWEEN 1500 AND 2100),
  league team_league,
  CONSTRAINT check_season_founded_smaller_than_active CHECK (year_founded <= year_active_until),
  CONSTRAINT check_team_era UNIQUE (team_id, city, name, year_founded)
);