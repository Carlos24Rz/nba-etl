-- Create NBA dev role
CREATE ROLE nba_dev LOGIN PASSWORD 'welcome1';

-- Create NBA schema
CREATE SCHEMA nba_data AUTHORIZATION nba_dev;

-- Add nba_data schema to nba_dev search path;
ALTER ROLE nba_dev SET search_path TO nba_data;