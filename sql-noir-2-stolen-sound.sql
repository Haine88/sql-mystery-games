-- Record your SQL detective process here!  Write down: 
  -- 1. The SQL queries you ran
  -- 2. Any notes or insights as SQL comments
  -- 3. Your final conclusion: who did it?


-- Find the crime scene using known date and location 

SELECT * FROM crime_scene
WHERE date = 19830715
AND location LIKE '%West Hollywood Records%';

-- Result: crime scene id = 65

-- Get witness clues linked to the crime scene 
SELECT * FROM witnesses 
WHERE crime_scene_id = 65;

-- Clues: red bandana, gold watch 

-- Find suspecct matching witness descriptions 
SELECT * FROM suspects 
WHERE bandana_color = 'red'
AND accessory = 'gold watch';

-- Three matches: Tony Ramirez(35), Mickey Rivera(44), Rico Delgado(97)

SELECT * FROM interviews WHERE suspect_id = 35;
-- Result: Claims he wasn't there 

SELECT * FROM interviews WHERE suspect_id = 44;
-- Result: Claims he was busy with music career

SELECT * FROM interviews WHERE suspect_id = 97;
-- Result: "I couldn't help it. I snapped and took the record."

-- The culprit isssss Rico Delgado 
-- Matched both witness clues and confessed in his transcripts.
