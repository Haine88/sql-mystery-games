-- Record your SQL detective process here!  Write down: 
  -- 1. The SQL queries you ran
  -- 2. Any notes or insights as SQL comments
  -- 3. Your final conclusion: who did it?

--Find the crime scene clue
SELECT * FROM crime_scene
WHERE ddescription LIKE '%trench coat%';

-- Clue: Blue Note Lounge, 1985
-- Suspect is a man in a trench coat with a scar on this left cheek 

-- Find matching suspects

SELECT * FROM suspects
WHERE attire LIKE '%trench coat%'
AND scar LIKE '%left cheek%';

-- two matches: Frankie Lombardi (id: 3) and Vincent Malone (id: 183)

-- Check interview transcripts 
SELECT * FROM interviews WHERE suspect_id = 3;
-- Result: NULL 

SELECT * FROM interviews WHERE suspect_id = 183;
-- Result: "I wasn't going to steal it, but i did." 

-- TUNDATADADA ~  The culprit isss Vincent Malone. 
-- He matched the witness description and confessed in this transcript.