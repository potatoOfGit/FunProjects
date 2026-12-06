--One Star
CREATE TABLE Common (
  id INTEGER PRIMARY KEY,
  name VARCHAR(200) NOT NULL
);

INSERT INTO Common(id, name) VALUES
  (1, 'Adept'),
  (2, 'Ape'),
  (3, 'Air'),
  (4, 'Armour'),
  (5, 'Axe'),
  (6, 'Bat'),
  (7, 'Bear'),
  (8, 'Bee'),
  (9, 'Bird'),
  (10, 'Bow'),
  (11, 'Cage'),
  (12, 'Cat'),
  (13, 'Cattle'),
  (14, 'Chain'),
  (15, 'Cloth'),
  (16, 'Coral'),
  (17, 'Crocodile'),
  (18, 'Deer'),
  (19, 'Dog'),
  (20, 'Duck'),
  (21, 'Earth'),
  (22, 'Eye'),
  (23, 'Feast'),
  (24, 'Fire'),
  (25, 'Fish'),
  (26, 'Flea'),
  (27, 'Foot'),
  (28, 'Fork'),
  (29, 'Fox'),
  (30, 'Frog'),
  (31, 'Fungus'),
  (32, 'Goat'),
  (33, 'Grazen'),
  (34, 'Gun'),
  (35, 'Hair'),
  (36, 'Hammer'),
  (37, 'Hand'),
  (38, 'Heidel'),
  (39, 'Hook'),
  (40, 'Horse'),
  (41, 'Hunt'),
  (42, 'Iron'),
  (43, 'Knife'),
  (44, 'Lizard'),
  (45, 'Locust'),
  (46, 'Magic'),
  (47, 'Manatee'),
  (48, 'Might'),
  (49, 'Monkey'),
  (50, 'Mouse'),
  (51, 'Needle'),
  (52, 'Net'),
  (53, 'Octopus'),
  (54, 'Pangolin'),
  (55, 'Paper'),
  (56, 'Plant'),
  (57, 'Rabbit'),
  (58, 'Rake'),
  (59, 'Rat'),
  (60, 'Sceptre'),
  (61, 'Shark'),
  (62, 'Shield'),
  (63, 'Ship'),
  (64, 'Shovel'),
  (65, 'Sickle'),
  (66, 'Skunk'),
  (67, 'Sloth'),
  (68, 'Snake'),
  (69, 'Spear'),
  (70, 'Spider'),
  (71, 'Spike'),
  (72, 'Staff'),
  (73, 'Swift'),
  (74, 'Sword'),
  (75, 'Technology'),
  (76, 'Thread'),
  (77, 'Tooth'),
  (78, 'Trap'),
  (79, 'Tree'),
  (80, 'Trowel'),
  (81, 'Turtle'),
  (82, 'Vehicle'),
  (83, 'Wasp'),
  (84, 'Water'),
  (85, 'Whale'),
  (86, 'Wheel'),
  (87, 'Whip'),
  (88, 'Wind'),
  (89, 'Wolf');

--Two Star
CREATE TABLE Uncommon(
  id INTEGER PRIMARY KEY,
  name VARCHAR(200) NOT NULL
);

INSERT INTO Uncommon(id, name) VALUES
  (1, 'Balance'),
  (2, 'Blood'),
  (3, 'Bone'),
  (4, 'Claw'),
  (5, 'Cloud'),
  (6, 'Cold'),
  (7, 'Dance'),
  (8, 'Dark'),
  (9, 'Death'),
  (10, 'Dust'),
  (11, 'Flesh'),
  (12, 'Glass'),
  (13, 'Growth'),
  (14, 'Ice'),
  (15, 'Knowledge'),
  (16, 'Life'),
  (17, 'Light'),
  (18, 'Lightning'),
  (19, 'Mirror'),
  (20, 'Pure'),
  (21, 'Sand'),
  (22, 'Smoke'),
  (23, 'Song'),
  (24, 'Venom');

--Three Star
CREATE TABLE Rare(
  id INTEGER PRIMARY KEY,
  name VARCHAR(200) NOT NULL
);

INSERT INTO Rare(id, name) VALUES
  (1, 'Cyrstal'),
  (2, 'Deep'),
  (3, 'Echo'),
  (4, 'Gathering'),
  (5, 'Hunger'),
  (6, 'Moon'),
  (7, 'Resolute'),
  (8, 'Serene'),
  (9, 'Star'),
  (10, 'Sun'),
  (11, 'Zeal');

--Four Star
CREATE TABLE Epic(
  id INTEGER PRIMARY KEY,
  name VARCHAR(200) NOT NULL
);

INSERT INTO Epic(id, name) VALUES
  (1, 'Corrupt'),
  (2, 'Discord'),
  (3, 'Elemental'),
  (4, 'Harmonic'),
  (5, 'Malign'),
  (6, 'Omen'),
  (7, 'Potent'),
  (8, 'Renewel'),
  (9, 'Rune'),
  (10, 'Shimmer'),
  (11, 'Tentacle'),
  (12, 'Wing');

--Five Star
CREATE TABLE Legendary(
  id INTEGER PRIMARY KEY,
  name VARCHAR(200) NOT NULL
);

INSERT INTO Legendary(id, name) VALUES
  (1, 'Dimension'),
  (2, 'Myraid'),
  (3, 'Sin'),
  (4, 'Vast'),
  (5, 'Visage'),
  (6, 'Void');

--Unranked
CREATE TABLE Unranked(
  id INTEGER PRIMARY KEY,
  name VARCHAR(200) NOT NULL
);

INSERT INTO Unranked(id, name) VALUES
  (1, 'Blight'),
  (2, 'Brush'),
  (3, 'Feeble'),
  (4, 'Lurker'),
  (5, 'Wood');