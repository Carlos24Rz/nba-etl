CREATE TYPE player_position as ENUM ('guard', 'forward', 'center');

CREATE TABLE IF NOT EXISTS player (
  id integer PRIMARY KEY,
  first_name varchar(128),
  last_name varchar(128),
  birth_date date,
  school varchar(128),
  country varchar(128),
  height_inches numeric(3, 1),
  bodyweight_lbs numeric(4,1),
  position player_position,
  draft_year SMALLINT CONSTRAINT check_draft_year CHECK (draft_year BETWEEN 1945 and 2100),
  draft_round SMALLINT CONSTRAINT check_draft_round CHECK (draft_round BETWEEN 1 and 120),
  draft_number SMALLINT CONSTRAINT check_draft_number CHECK (draft_number BETWEEN 1 AND 250),
  is_drafted boolean, 
  CONSTRAINT check_draft_integrity CHECK (
    -- Case #1: Unknown player draft status (Everthing NULL)
    (is_drafted IS NULL AND draft_year IS NULL AND draft_round is NULL and draft_number is NULL)
    OR
    -- Case #2: Player is drafted (Must have at least the year)
    (is_drafted is TRUE AND draft_year is NOT NULL)
    OR
    -- Case #3: Player is not drafted (Everything NULL)
    (is_drafted is FALSE AND draft_year IS NULL AND draft_round is NULL and draft_number is NULL)

  )
);