-- Record your SQL detective process here!  Write down: 
  -- 1. The SQL queries you ran
  -- 2. Any notes or insights as SQL comments
  -- 3. Your final conclusion: who did it?


-- Find the crime scene using known date and location
SELECT * FROM crime_scene
WHERE date = 19860814
AND location LIKE '%Coral Bay Marina%';
-- Result: crime scene id = 43
-- Clues: someone on 300ish Ocean Drive & someone whose first name ends in ul, last name ends in ez

---Find suspects from person table 
SELECT * FROM person 
WHERE address LIKE '%Ocean Drives%'
AND address LIKE '%3%';
-- Result: Carlos Mendez (id 101)

SELECT * FROM person 
WHERE name LIKE '%ul %ez';
-- Result: Raul Gutierrez (id 102)

-- Check interviews for more clues
SELECT * FROM interviews WHERE person_id = 102;
-- Raul's clue: someone checked into a hotel with sunset in the name

--Find suspicious activity at sunset hotels 
SELECT * 
FROM surveillance_records
JOIN hotel_checkins ON surveillance_records.hotel_checkin_id = hotel_checkins.id
WHERE hotel_checkins.hotel_name LIKE '%Sunset%'
AND hotel_checkins.check_in_date = 1986081

-- Identify the suspicious person 
SELECT * FROM person WHERE id = 8;
--Result: Thomas Brown, alias "The Fox", Dock Worker

--Check confession 
SELECT * FROM confessions WHERE person_id = 8;
--Result: "I did it. I was paid to make sure he never left the marina alive."

-- The culprit isss ~ Thomas Browm 
-- Dock worker, left hotel at 3 AM the night before the murder, and fully confessed.