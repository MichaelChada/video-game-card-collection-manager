-- Group 68 - Michael Chada
--CRUD OPERATIONS

-- Select Queries
-- retrieves all users
SELECT * FROM Users;

-- retrieves all games
SELECT * FROM Games;

-- retrieves all cards
SELECT * FROM Cards;

-- retrieves all collections
SELECT * FROM Collections;

-- retrieves all card collections
SELECT * FROM CardCollections;

-- CUD QUERIES
-- These queries are now executed through stored procedures
-- in PLSQL.sql by the Python application.

-- -- INSERT query
-- INSERT INTO CardCollections (collectionID, cardID, quantity)
-- VALUES (@collectionID, @cardID, @quantity);

-- -- UPDATE query
-- UPDATE CardCollections
-- SET quantity = @quantity
-- WHERE cardCollectionID = @cardCollectionID;

-- -- DELETE query
-- DELETE FROM CardCollections
-- WHERE cardCollectionID = @cardCollectionID;


