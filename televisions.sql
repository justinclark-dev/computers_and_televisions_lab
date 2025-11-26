-- Open up psql and create a sql_lab database if you haven't already done so. 
-- If you already have a sql_lab database, no need to create it again.

-- Write SQL commands under the prompts below, and run the file to get results.

-- In case there is already a televisions table, drop it
DROP TABLE IF EXISTS televisions;

-- Create a televisions table
--  The table should have id, model_name, screen_size, resolution,
--  price, release_date, photo_url
CREATE TABLE televisions (
  id SERIAL PRIMARY KEY,
  model_name VARCHAR(255), 
  screen_size VARCHAR(255), 
  resolution VARCHAR(255),
  price FLOAT, 
  release_date DATE, 
  photo_url VARCHAR(255)
);

-- Insert 4 televisions into the tv_models table
INSERT INTO televisions (
  model_name, 
  screen_size, 
  resolution,
  price, 
  release_date, 
  photo_url
)
VALUES (
  'BIG TV', 
  '65inch', 
  '4K',
  1000, 
  '2025-11-25', 
  'https://sammysung.com'
),(
  'SUPER BIG TV', 
  '85inch', 
  '8K',
  5000, 
  '2025-11-25', 
  'https://sonny.com'
),(
  'SUPER-DUPER BIG TV', 
  '100inch', 
  '16K',
  10000, 
  '2025-11-25', 
  'https://lifesgood.com'
),(
  'I AM BETTER THAN YOU TV', 
  '500inch', 
  '256K',
  10000000, 
  '2025-11-25', 
  'https://lifesgreatwhenyourerich.com/'
);

-- Select all entries from the tv_models table
SELECT * FROM televisions;

-- HUNGRY FOR MORE? 
-- Look at this afternoon's instructor notes and read on altering tables before attempting below

-- Alter the tv_models, removing the resolution column
--  and add vertical_resolution and horizontal_resolution columns
ALTER TABLE televisions
DROP COLUMN resolution,
ADD COLUMN vertical_resolution VARCHAR(255),
ADD COLUMN horizontal_resolution VARCHAR(255);
