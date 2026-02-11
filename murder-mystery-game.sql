-- Record your SQL detective process here!  Write down: 
--   1. The SQL queries you ran
--   2. Any notes or insights as SQL comments
--   3. Your final conclusion: who did it?

-- Using these SQL clauses will help you solve the mystery: 
--    SELECT, FROM, WHERE, AND, OR, ORDER BY, LIMIT, LIKE, DISTINCT, BETWEEN, AS

-- writing a comment like this

-- selecting all columns from the crime scene report
SELECT * FROM crime_scene_report;


-- filter by murder in SQL on January 15 2018

SELECT * FROM crime_scene_report
WHERE type = 'murder'
AND city = 'SQL City'
AND date = '20180115';

-- there are 2 witnesses
-- one lives at the last house on Nortwestern Dr
-- the other is name Annabel on Franklin AVe 

-- find witness 1 - last house = highest address number 

SELECT * FROM person 
WHERE address_street_name = 'Northwestern Dr'
ORDER BY address_number DESC 
LIMIT 1;
-- Morty Schapiro, id = 14887

-- find witness 2 

SELECT * FROM person 
WHERE name LIKE 'Annabel%'
 AND address_street_name = 'Franklin Ave';
 -- Annabel Miller, id = 16371

-- read their interviews
SELECT * FROM interview WHERE person_id = 14887;
-- killer had a Get Fit Now gym bag, membership starts with 48Z, gold member
-- car plate has H42W 

SELECT * FROM interview WHERE person_id = 16371;
-- she saw the killer at the gym on Jan 9th

-- search gym members- gold status, id starts with 48Z
SELECT * FROM get_fit_now_member
WHERE id LIKE '48Z%'
 AND membership_status = 'gold';
 -- two people: Joe Germuska(48Z7A, id 28819), Jeremy Bowers (48Z55, id 67318)

 -- check who was at the gym on Jan 9th
 SELECT * FROM get_fit_now_check_in 
 WHERE check_in_date = 20180109
 AND membership_id LIKE '48Z%';
 -- both of them were there so we need to check the plate

 --match the plate H42W
 SELECT * FROM drivers_license
 WHERE plate_number LIKE '%H42W%';
 -- give back a license id 

-- find who that license belongs to 
SELECT * FROM person 
WHERE license_id = 423327;
-- Jemery Bowers, id = 67318
-- he's one of our gym suspects so Jeremy Bowers is the Killer 

-- check Jereny's interview 
SELECT * FROM interview WHERE person_id = 67318;
--hired by a women, red hair, 5'5-5'7,drives Tesla Model S
-- went to SQL Symphony Concert 3 times on Dec 2017

-- find women with red hair, Tesla Model S,Height 65-67
SELECT * FROM drivers_license 
WHERE gender = 'female'
AND hair_color = 'red'
AND car_make = 'Tesla'
AND car_model = 'Model S'
ANd height BETWEEN 65 AND 67;
-- give back a few license ids

-- find who those license ids belong to 
SELECT * FROM person 
WHERE license_id IN (202298,291182,918773);
--give back a few person ids

--check who went to SQL Symphony Concert 3 times in Dec 2017
SELECT * FROM facebook_event_checkin
WHERE event_name = 'SQL Symphony Concert'
AND date LIKE '201712%'
AND person_id IN (78881,90700,99716);
-- Miranda Priestly show up 3 times !

-- CONCLUSION !!!!!!!
-- THE KILLER ISSSSSS : Jeremy Bowers 
-- THE MASTERMIND ISSSSS : Miranda Priestly 


