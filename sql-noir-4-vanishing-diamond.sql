-- Record your SQL detective process here!  Write down: 
  -- 1. The SQL queries you ran
  -- 2. Any notes or insights as SQL comments
  -- 3. Your final conclusion: who did it?


-- Find the crime scene 
SELECT * FROM crime_scene
WHERE location LIKE '%Fontainebleau%';
--Result: id = 48, date = 19870520
--Clues: famous actor & female consultant whose first name ends in an.

--Find the two witnesses
SELECT * FROM guest 
WHERE occupation LIKE '%act%';
--Result: multiple actors found

SELECT * FROM guest 
WHERE occupation LIKE '%consultant%'
AND name LIKE '%an %';
--REsult: Vian Nair (id: 116, VIP-R)

--Find guests with navy suit and white tie
SELECT * FROM attire_registry
WHERE note LIKE '%navy suit%'
AND note LIKE '%white tie%';
--Result: guest ids 156,105,112,190,189,167

--Cross check with VIP-R invitation 
SELECT * FROM guest
WHERE id IN (156,145,105,112,190,189,167)
-- only Mike Manning (id: 105) has VIP-R

-- Check final interview
SELECT * FROM final_interviews WHERE gues_id = 105;
--REsult: "I was the one who toook the crystal. I guess i need a lawyer now?"

-- The culpritt isssss Mike MAnning 
-- only VIP-R guest wearing navy suit and white tie and confessed 

