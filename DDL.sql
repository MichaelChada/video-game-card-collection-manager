-- Michael Chada
-- Group #: 68
-- VIDEO GAME CARD COLLECTION DATABASE

-- A Video Game Card Collection Manager database that allows users to manage their 
-- collections, track cards by game, rarity, and value, and keep track of their favorite games.

DROP TABLE IF EXISTS CardCollections;
DROP TABLE IF EXISTS Collections;
DROP TABLE IF EXISTS Cards;
DROP TABLE IF EXISTS Users;
DROP TABLE IF EXISTS Games;

-- create tables

-- Stores information about the video games associated with cards.
CREATE TABLE Games (
    gameID          INT NOT NULL AUTO_INCREMENT,
    gameName        VARCHAR(100) NOT NULL,
    developer       VARCHAR(100) NOT NULL,
    releaseDate     DATE NOT NULL,
    PRIMARY KEY (gameID)
);

-- Stores user account information and their optional favorite game.
CREATE TABLE Users (
    userID          INT NOT NULL AUTO_INCREMENT,
    username        VARCHAR(50) NOT NULL UNIQUE,
    password        VARCHAR(255) NOT NULL,
    email           VARCHAR(255) NOT NULL UNIQUE,
    phoneNumber     VARCHAR(15),
    favoriteGameID  INT,
    PRIMARY KEY (userID),
    FOREIGN KEY (favoriteGameID) REFERENCES Games(gameID) ON DELETE SET NULL
);

-- Stores each individual card and the game it references
CREATE TABLE Cards (
    cardID      INT NOT NULL AUTO_INCREMENT,
    cardName    VARCHAR(255) NOT NULL,
    rarity      VARCHAR(50) NOT NULL,
    value       DECIMAL(10,2) NOT NULL,
    gameID      INT NOT NULL,
    PRIMARY KEY (cardID),
    FOREIGN KEY (gameID) REFERENCES Games(gameID) ON DELETE RESTRICT
);

-- Stores each user's card collection.
CREATE TABLE Collections (
    collectionID        INT NOT NULL AUTO_INCREMENT,
    collectionName      VARCHAR(100) NOT NULL,
    userID              INT NOT NULL UNIQUE,
    PRIMARY KEY (collectionID),
    FOREIGN KEY (userID) REFERENCES Users(userID) ON DELETE CASCADE
);

-- Connects collections to cards and tracks the quantity owned.
CREATE TABLE CardCollections (
    cardCollectionID    INT NOT NULL AUTO_INCREMENT,
    collectionID        INT NOT NULL,
    cardID              INT NOT NULL,
    quantity            INT NOT NULL DEFAULT 1,
    PRIMARY KEY (cardCollectionID),
    UNIQUE (collectionID, cardID),
    CHECK (quantity > 0),
    FOREIGN KEY (collectionID) REFERENCES Collections(collectionID) ON DELETE CASCADE,
    FOREIGN KEY (cardID) REFERENCES Cards(cardID) ON DELETE CASCADE
);

-- sample data
INSERT INTO Games (gameName, developer, releaseDate) VALUES
('Pokemon TCG', 'The Pokemon Company', '1996-11-12'),
('Magic: The Gathering', 'Wizards of the Coast', '1993-01-02'),
('Yu-Gi-Oh!', 'Konami', '1996-09-10');

INSERT INTO Users (username, password, email, phoneNumber, favoriteGameID) VALUES
('michaelc', 'password1', 'michaelc@example.com', '111-567-0101',
    (SELECT gameID FROM Games WHERE gameName = 'Pokemon TCG')),
('exuser', 'examplepassword', 'exuser@example.com', '222-456-0102',
    (SELECT gameID FROM Games WHERE gameName = 'Magic: The Gathering')),
('cardguy', 'anotherpassword', 'cardguy@example.com', NULL,
    (SELECT gameID FROM Games WHERE gameName = 'Yu-Gi-Oh!'));

INSERT INTO Cards (cardName, rarity, value, gameID) VALUES
('Pikachu', 'Rare', 12.50,
    (SELECT gameID FROM Games WHERE gameName = 'Pokemon TCG')),
('Charizard', 'Ultra Rare', 85.00,
    (SELECT gameID FROM Games WHERE gameName = 'Pokemon TCG')),
('Black Lotus', 'Mythic', 250.00,
    (SELECT gameID FROM Games WHERE gameName = 'Magic: The Gathering')),
('Lightning Bolt', 'Common', 1.50,
    (SELECT gameID FROM Games WHERE gameName = 'Magic: The Gathering')),
('Exodia the Forbidden One', 'Mythic', 25.00,
    (SELECT gameID FROM Games WHERE gameName = 'Yu-Gi-Oh!'));

INSERT INTO Collections (collectionName, userID) VALUES
('michaelc''s Collection',
    (SELECT userID FROM Users WHERE username = 'michaelc')),
('exuser''s Collection',
    (SELECT userID FROM Users WHERE username = 'exuser')),
('cardguy''s Collection',
    (SELECT userID FROM Users WHERE username = 'cardguy'));

INSERT INTO CardCollections (collectionID, cardID, quantity) VALUES
((SELECT collectionID FROM Collections WHERE collectionName = 'michaelc''s Collection'),
 (SELECT cardID FROM Cards WHERE cardName = 'Pikachu'), 4),

((SELECT collectionID FROM Collections WHERE collectionName = 'michaelc''s Collection'),
 (SELECT cardID FROM Cards WHERE cardName = 'Charizard'), 1),

((SELECT collectionID FROM Collections WHERE collectionName = 'exuser''s Collection'),
 (SELECT cardID FROM Cards WHERE cardName = 'Black Lotus'), 1),

((SELECT collectionID FROM Collections WHERE collectionName = 'exuser''s Collection'),
 (SELECT cardID FROM Cards WHERE cardName = 'Lightning Bolt'), 6),

((SELECT collectionID FROM Collections WHERE collectionName = 'cardguy''s Collection'),
 (SELECT cardID FROM Cards WHERE cardName = 'Exodia the Forbidden One'), 1),
 
((SELECT collectionID FROM Collections WHERE collectionName = 'exuser''s Collection'),
 (SELECT cardID FROM Cards WHERE cardName = 'Pikachu'), 2);




