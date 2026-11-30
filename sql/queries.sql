-- Question 1

INSERT INTO cd.facilities
VALUES (9, 'Spa', 20, 30, 100000, 800);


-- Question 2

INSERT INTO cd.facilities
SELECT
    (SELECT MAX(facid) FROM cd.facilities) + 1,
    'Spa',
    20,
    30,
    100000,
    800;


-- Question 3

UPDATE cd.facilities
SET initialoutlay = 10000
WHERE facid = 1;


-- Question 4

UPDATE cd.facilities AS facs
SET
    membercost = (
        SELECT membercost * 1.1
        FROM cd.facilities
        WHERE facid = 0
    ),
    guestcost = (
        SELECT guestcost * 1.1
        FROM cd.facilities
        WHERE facid = 0
    )
WHERE facs.facid = 1;


-- Question 5

DELETE FROM cd.bookings;


-- Question 6

DELETE FROM cd.members
WHERE memid = 37;


-- Question 7

SELECT
    facid,
    name,
    membercost,
    monthlymaintenance
FROM cd.facilities
WHERE membercost > 0
  AND membercost < monthlymaintenance / 50.0;


-- Question 8

SELECT *
FROM cd.facilities
WHERE name LIKE '%Tennis%';


-- Question 9

SELECT *
FROM cd.facilities
WHERE facid IN (1, 5);


-- Question 10

SELECT
    memid,
    surname,
    firstname,
    joindate
FROM cd.members
WHERE joindate >= DATE '2012-09-01';


-- Question 11

SELECT surname
FROM cd.members

UNION

SELECT name
FROM cd.facilities;


-- Question 12

SELECT bks.starttime
FROM cd.bookings AS bks
INNER JOIN cd.members AS mems
    ON mems.memid = bks.memid
WHERE mems.firstname = 'David'
  AND mems.surname = 'Farrell';


-- Question 13

SELECT
    bks.starttime AS start,
    facs.name
FROM cd.facilities AS facs
INNER JOIN cd.bookings AS bks
    ON facs.facid = bks.facid
WHERE facs.name IN ('Tennis Court 1', 'Tennis Court 2')
  AND bks.starttime >= TIMESTAMP '2012-09-21 00:00:00'
  AND bks.starttime < TIMESTAMP '2012-09-22 00:00:00'
ORDER BY bks.starttime;


-- Question 14

SELECT
    mems.firstname AS memfname,
    mems.surname AS memsname,
    recs.firstname AS recfname,
    recs.surname AS recsname
FROM cd.members AS mems
LEFT JOIN cd.members AS recs
    ON recs.memid = mems.recommendedby
ORDER BY mems.surname, mems.firstname;


-- Question 15

SELECT DISTINCT
    recs.firstname,
    recs.surname
FROM cd.members AS mems
INNER JOIN cd.members AS recs
    ON recs.memid = mems.recommendedby
ORDER BY recs.surname, recs.firstname;


-- Question 16

SELECT DISTINCT
    mems.firstname || ' ' || mems.surname AS member,
    (
        SELECT recs.firstname || ' ' || recs.surname
        FROM cd.members AS recs
        WHERE recs.memid = mems.recommendedby
    ) AS recommender
FROM cd.members AS mems
ORDER BY member;


-- Question 17

SELECT
    recommendedby,
    COUNT(*) AS recommendation_count
FROM cd.members
WHERE recommendedby IS NOT NULL
GROUP BY recommendedby
ORDER BY recommendedby;


-- Question 18

SELECT
    facid,
    SUM(slots) AS "Total Slots"
FROM cd.bookings
GROUP BY facid
ORDER BY facid;


-- Question 19

SELECT
    facid,
    SUM(slots) AS "Total Slots"
FROM cd.bookings
WHERE starttime >= TIMESTAMP '2012-09-01 00:00:00'
  AND starttime < TIMESTAMP '2012-10-01 00:00:00'
GROUP BY facid
ORDER BY SUM(slots);


-- Question 20

SELECT
    facid,
    EXTRACT(MONTH FROM starttime) AS month,
    SUM(slots) AS "Total Slots"
FROM cd.bookings
WHERE starttime >= TIMESTAMP '2012-01-01 00:00:00'
  AND starttime < TIMESTAMP '2013-01-01 00:00:00'
GROUP BY
    facid,
    EXTRACT(MONTH FROM starttime)
ORDER BY facid, month;


-- Question 21

SELECT COUNT(DISTINCT memid) AS member_count
FROM cd.bookings;


-- Question 22

SELECT
    mems.surname,
    mems.firstname,
    mems.memid,
    MIN(bks.starttime) AS starttime
FROM cd.bookings AS bks
INNER JOIN cd.members AS mems
    ON mems.memid = bks.memid
WHERE bks.starttime >= TIMESTAMP '2012-09-01 00:00:00'
GROUP BY
    mems.surname,
    mems.firstname,
    mems.memid
ORDER BY mems.memid;


-- Question 23

SELECT
    COUNT(*) OVER () AS member_count,
    firstname,
    surname
FROM cd.members
ORDER BY joindate;


-- Question 24

SELECT
    ROW_NUMBER() OVER (ORDER BY joindate, memid) AS row_number,
    firstname,
    surname
FROM cd.members
ORDER BY joindate, memid;


-- Question 25

SELECT
    facid,
    total
FROM (
    SELECT
        facid,
        SUM(slots) AS total,
        RANK() OVER (ORDER BY SUM(slots) DESC) AS slot_rank
    FROM cd.bookings
    GROUP BY facid
) AS ranked_facilities
WHERE slot_rank = 1;


-- Question 26

SELECT
    surname || ', ' || firstname AS name
FROM cd.members;


-- Question 27

SELECT
    memid,
    telephone
FROM cd.members
WHERE telephone ~ '[()]'
ORDER BY memid;


-- Question 28

SELECT
    SUBSTRING(surname FROM 1 FOR 1) AS letter,
    COUNT(*) AS member_count
FROM cd.members
GROUP BY letter
ORDER BY letter;
