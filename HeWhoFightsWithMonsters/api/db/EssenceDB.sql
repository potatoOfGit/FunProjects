CREATE TABLE Essences(
  id INTEGER PRIMARY KEY,
  name VARCHAR(200) NOT NULL,
  rarity VARCHAR(50) NOT NULL
);

CREATE TABLE Confluences(
  id INTEGER PRIMARY KEY,
  name VARCHAR(200) NOT NULL
);

CREATE TABLE Combinations(
  id INTEGER PRIMARY KEY,
  confluence_id INTEGER NOT NULL REFERENCES Confluences(id),
  essence_1 INTEGER NOT NULL REFERENCES Essences(id),
  essence_2 INTEGER NOT NULL REFERENCES Essences(id),
  essence_3 INTEGER NOT NULL REFERENCES Essences(id),
  UNIQUE (confluence_id, essence_1, essence_2, essence_3)
);

CREATE TABLE ConfluenceUsers(
  id INTEGER PRIMARY KEY,
  confluence_id INTEGER NOT NULL REFERENCES Confluences(id),
  name VARCHAR(50) NOT NULL
);


INSERT INTO Essences(id, name, rarity) VALUES
  -- One Star
  (1, 'Adept', 'Common'),
  (2, 'Ape', 'Common'),
  (3, 'Air', 'Common'),
  (4, 'Armour', 'Common'),
  (5, 'Axe', 'Common'),
  (6, 'Bat', 'Common'),
  (7, 'Bear', 'Common'),
  (8, 'Bee', 'Common'),
  (9, 'Bird', 'Common'),
  (10, 'Bow', 'Common'),
  (11, 'Cage', 'Common'),
  (12, 'Cat', 'Common'),
  (13, 'Cattle', 'Common'),
  (14, 'Chain', 'Common'),
  (15, 'Cloth', 'Common'),
  (16, 'Coral', 'Common'),
  (17, 'Crocodile', 'Common'),
  (18, 'Deer', 'Common'),
  (19, 'Dog', 'Common'),
  (20, 'Duck', 'Common'),
  (21, 'Earth', 'Common'),
  (22, 'Eye', 'Common'),
  (23, 'Feast', 'Common'),
  (24, 'Fire', 'Common'),
  (25, 'Fish', 'Common'),
  (26, 'Flea', 'Common'),
  (27, 'Foot', 'Common'),
  (28, 'Fork', 'Common'),
  (29, 'Fox', 'Common'),
  (30, 'Frog', 'Common'),
  (31, 'Fungus', 'Common'),
  (32, 'Goat', 'Common'),
  (33, 'Grazen', 'Common'),
  (34, 'Gun', 'Common'),
  (35, 'Hair', 'Common'),
  (36, 'Hammer', 'Common'),
  (37, 'Hand', 'Common'),
  (38, 'Heidel', 'Common'),
  (39, 'Hook', 'Common'),
  (40, 'Horse', 'Common'),
  (41, 'Hunt', 'Common'),
  (42, 'Iron', 'Common'),
  (43, 'Knife', 'Common'),
  (44, 'Lizard', 'Common'),
  (45, 'Locust', 'Common'),
  (46, 'Magic', 'Common'),
  (47, 'Manatee', 'Common'),
  (48, 'Might', 'Common'),
  (49, 'Monkey', 'Common'),
  (50, 'Mouse', 'Common'),
  (51, 'Needle', 'Common'),
  (52, 'Net', 'Common'),
  (53, 'Octopus', 'Common'),
  (54, 'Pangolin', 'Common'),
  (55, 'Paper', 'Common'),
  (56, 'Plant', 'Common'),
  (57, 'Rabbit', 'Common'),
  (58, 'Rake', 'Common'),
  (59, 'Rat', 'Common'),
  (60, 'Sceptre', 'Common'),
  (61, 'Shark', 'Common'),
  (62, 'Shield', 'Common'),
  (63, 'Ship', 'Common'),
  (64, 'Shovel', 'Common'),
  (65, 'Sickle', 'Common'),
  (66, 'Skunk', 'Common'),
  (67, 'Sloth', 'Common'),
  (68, 'Snake', 'Common'),
  (69, 'Spear', 'Common'),
  (70, 'Spider', 'Common'),
  (71, 'Spike', 'Common'),
  (72, 'Staff', 'Common'),
  (73, 'Swift', 'Common'),
  (74, 'Sword', 'Common'),
  (75, 'Technology', 'Common'),
  (76, 'Thread', 'Common'),
  (77, 'Tooth', 'Common'),
  (78, 'Trap', 'Common'),
  (79, 'Tree', 'Common'),
  (80, 'Trowel', 'Common'),
  (81, 'Turtle', 'Common'),
  (82, 'Vehicle', 'Common'),
  (83, 'Wasp', 'Common'),
  (84, 'Water', 'Common'),
  (85, 'Whale', 'Common'),
  (86, 'Wheel', 'Common'),
  (87, 'Whip', 'Common'),
  (88, 'Wind', 'Common'),
  (89, 'Wolf', 'Common'),
  -- Two Star
  (90, 'Balance', 'Uncommon'),
  (91, 'Blood', 'Uncommon'),
  (92, 'Bone', 'Uncommon'),
  (93, 'Claw', 'Uncommon'),
  (94, 'Cloud', 'Uncommon'),
  (95, 'Cold', 'Uncommon'),
  (96, 'Dance', 'Uncommon'),
  (97, 'Dark', 'Uncommon'),
  (98, 'Death', 'Uncommon'),
  (99, 'Dust', 'Uncommon'),
  (100, 'Flesh', 'Uncommon'),
  (101, 'Glass', 'Uncommon'),
  (102, 'Growth', 'Uncommon'),
  (103, 'Ice', 'Uncommon'),
  (104, 'Knowledge', 'Uncommon'),
  (105, 'Life', 'Uncommon'),
  (106, 'Light', 'Uncommon'),
  (107, 'Lightning', 'Uncommon'),
  (108, 'Mirror', 'Uncommon'),
  (109, 'Pure', 'Uncommon'),
  (110, 'Sand', 'Uncommon'),
  (111, 'Smoke', 'Uncommon'),
  (112, 'Song', 'Uncommon'),
  (113, 'Venom', 'Uncommon'),
  -- Three Star
  (114, 'Crystal', 'Rare'),
  (115, 'Deep', 'Rare'),
  (116, 'Echo', 'Rare'),
  (117, 'Gathering', 'Rare'),
  (118, 'Hunger', 'Rare'),
  (119, 'Moon', 'Rare'),
  (120, 'Resolute', 'Rare'),
  (121, 'Serene', 'Rare'),
  (122, 'Star', 'Rare'),
  (123, 'Sun', 'Rare'),
  (124, 'Zeal', 'Rare'),
  -- Four Star
  (125, 'Corrupt', 'Epic'),
  (126, 'Discord', 'Epic'),
  (127, 'Elemental', 'Epic'),
  (128, 'Harmonic', 'Epic'),
  (129, 'Malign', 'Epic'),
  (130, 'Omen', 'Epic'),
  (131, 'Potent', 'Epic'),
  (132, 'Renewal', 'Epic'),
  (133, 'Rune', 'Epic'),
  (134, 'Shimmer', 'Epic'),
  (135, 'Tentacle', 'Epic'),
  (136, 'Wing', 'Epic'),
  -- Five Star
  (137, 'Dimension', 'Legendary'),
  (138, 'Myriad', 'Legendary'),
  (139, 'Sin', 'Legendary'),
  (140, 'Vast', 'Legendary'),
  (141, 'Visage', 'Legendary'),
  (142, 'Void', 'Legendary'),
  -- Unranked
  (143, 'Blight', 'Unranked'),
  (144, 'Brush', 'Unranked'),
  (145, 'Feeble', 'Unranked'),
  (146, 'Lurker', 'Unranked'),
  (147, 'Wood', 'Unranked');


INSERT INTO Confluences(id, name) VALUES
  (1, 'Action'),
  (2, 'Alchemy'),
  (3, 'Ambush'),
  (4, 'Animate'),
  (5, 'Anzu'),
  (6, 'Arsenal'),
  (7, 'Avatar'),
  (8, 'Battlefield'),
  (9, 'Behemoth'),
  (10, 'Boundary'),
  (11, 'Bounty'),
  (12, 'Cataclysm'),
  (13, 'Chaotic'),
  (14, 'Charlatan'),
  (15, 'Chimera'),
  (16, 'Cyborg'),
  (17, 'Cycle'),
  (18, 'Dawn'),
  (19, 'Desolate'),
  (20, 'Discordant'),
  (21, 'Doom'),
  (22, 'Doppelganger'),
  (23, 'Dragon'),
  (24, 'Eclipse'),
  (25, 'Edifice'),
  (26, 'Effigy'),
  (27, 'Empower'),
  (28, 'Fertile'),
  (29, 'Fey'),
  (30, 'Firebird'),
  (31, 'Force'),
  (32, 'Forge'),
  (33, 'Fortress'),
  (34, 'Garuda'),
  (35, 'Gate'),
  (36, 'Glimeron'),
  (37, 'Gorgon'),
  (38, 'Griffin'),
  (39, 'Guardian'),
  (40, 'Harpy'),
  (41, 'Harvest'),
  (42, 'Hydra'),
  (43, 'Immortal'),
  (44, 'Juggernaut'),
  (45, 'Karmic'),
  (46, 'Kraken'),
  (47, 'Leviathan'),
  (48, 'Lotus'),
  (49, 'Magitech'),
  (50, 'Manticore'),
  (51, 'Master'),
  (52, 'Ministration'),
  (53, 'Minotaur'),
  (54, 'Mirage'),
  (55, 'Monolith'),
  (56, 'Mystic'),
  (57, 'Nebula'),
  (58, 'Nemesis'),
  (59, 'Network'),
  (60, 'Oasis'),
  (61, 'Ocean'),
  (62, 'Onslaught'),
  (63, 'Phantasmagoria'),
  (64, 'Phoenix'),
  (65, 'Predatory'),
  (66, 'Prison'),
  (67, 'Prosperity'),
  (68, 'Refracting'),
  (69, 'Resonating'),
  (70, 'Roc'),
  (71, 'Sacrifice'),
  (72, 'Scribe'),
  (73, 'Serpent'),
  (74, 'Simulacrum'),
  (75, 'Skirmish'),
  (76, 'Sky'),
  (77, 'Soaring'),
  (78, 'Sovereign'),
  (79, 'Stellar'),
  (80, 'Storm'),
  (81, 'Succubus'),
  (82, 'Swarm'),
  (83, 'Talisman'),
  (84, 'Thunderbird'),
  (85, 'Time'),
  (86, 'Tranquil'),
  (87, 'Transfiguration'),
  (88, 'Transgression'),
  (89, 'Troll'),
  (90, 'Twilight'),
  (91, 'Undeath'),
  (92, 'Unity'),
  (93, 'Verdant'),
  (94, 'Vessel'),
  (95, 'Vision'),
  (96, 'Volcano'),
  (97, 'Vortex'),
  (98, 'Weave'),
  (99, 'Wendigo'),
  (100, 'Wrath'),
  (101, 'Ziz');


INSERT INTO Combinations(id, confluence_id, essence_1, essence_2, essence_3) VALUES
  (1, 1, 34, 37, 82), -- Action: Gun, Hand, Vehicle
  (2, 2, 1, 113, 84), -- Alchemy: Adept, Venom, Water
  (3, 3, 21, 71, 78), -- Ambush: Earth, Spike, Trap
  (4, 3, 24, 70, 78), -- Ambush: Fire, Spider, Trap
  (5, 3, 42, 76, 78), -- Ambush: Iron, Thread, Trap
  (6, 3, 133, 70, 78), -- Ambush: Rune, Spider, Trap
  (7, 4, 31, 102, 124), -- Animate: Fungus, Growth, Zeal
  (8, 4, 92, 98, 46), -- Animate: Bone, Death, Magic
  (9, 4, 15, 96, 46), -- Animate: Cloth, Dance, Magic
  (10, 4, 96, 99, 116), -- Animate: Dance, Dust, Echo
  (11, 4, 96, 104, 108), -- Animate: Dance, Knowledge, Mirror
  (12, 5, 9, 12, 140), -- Anzu: Bird, Cat, Vast
  (13, 6, 138, 62, 74), -- Arsenal: Myriad, Shield, Sword
  (14, 7, 91, 92, 100), -- Avatar: Blood, Bone, Flesh
  (15, 7, 107, 48, 74), -- Avatar: Lightning, Might, Sword
  (16, 7, 91, 105, 123), -- Avatar: Blood, Life, Sun
  (17, 7, 125, 137, 46), -- Avatar: Corrupt, Dimension, Magic
  (18, 7, 125, 137, 48), -- Avatar: Corrupt, Dimension, Might
  (19, 7, 125, 137, 131), -- Avatar: Corrupt, Dimension, Potent
  (20, 7, 125, 46, 142), -- Avatar: Corrupt, Magic, Void
  (21, 7, 97, 135, 142), -- Avatar: Dark, Tentacle, Void
  (22, 7, 137, 106, 136), -- Avatar: Dimension, Light, Wing
  (23, 7, 137, 106, 124), -- Avatar: Dimension, Light, Zeal
  (24, 7, 137, 48, 132), -- Avatar: Dimension, Might, Renewal
  (25, 7, 137, 135, 142), -- Avatar: Dimension, Tentacle, Void
  (26, 7, 127, 128, 131), -- Avatar: Elemental, Harmonic, Potent
  (27, 7, 127, 48, 120), -- Avatar: Elemental, Might, Resolute
  (28, 7, 22, 24, 46), -- Avatar: Eye, Fire, Magic
  (29, 7, 36, 107, 48), -- Avatar: Hammer, Lightning, Might
  (30, 7, 46, 48, 131), -- Avatar: Magic, Might, Potent
  (31, 7, 131, 140, 84), -- Avatar: Potent, Vast, Water
  (32, 7, 133, 69, 79), -- Avatar: Rune, Spear, Tree
  (33, 8, 42, 71, 140), -- Battlefield: Iron, Spike, Vast
  (34, 9, 13, 21, 140), -- Behemoth: Cattle, Earth, Vast
  (35, 10, 90, 21, 62), -- Boundary: Balance, Earth, Shield
  (36, 11, 96, 23, 43), -- Bounty: Dance, Feast, Knife
  (37, 12, 24, 131, 84), -- Cataclysm: Fire, Potent, Water
  (38, 12, 137, 138, 139), -- Cataclysm: Dimension, Myriad, Sin
  (39, 12, 98, 138, 142), -- Cataclysm: Death, Myriad, Void
  (40, 12, 118, 140, 142), -- Cataclysm: Hunger, Vast, Void
  (41, 13, 90, 46, 131), -- Chaotic: Balance, Magic, Potent
  (42, 14, 1, 46, 78), -- Charlatan: Adept, Magic, Trap
  (43, 15, 12, 135, 142), -- Chimera: Cat, Tentacle, Void
  (44, 15, 21, 54, 61), -- Chimera: Earth, Pangolin, Shark
  (45, 15, 44, 70, 89), -- Chimera: Lizard, Spider, Wolf
  (46, 15, 59, 66, 68), -- Chimera: Rat, Skunk, Snake
  (47, 15, 68, 70, 113), -- Chimera: Snake, Spider, Venom
  (48, 16, 98, 100, 42), -- Cyborg: Death, Flesh, Iron
  (49, 16, 100, 42, 138), -- Cyborg: Flesh, Iron, Myriad
  (50, 16, 100, 138, 75), -- Cyborg: Flesh, Myriad, Technology
  (51, 16, 100, 42, 75), -- Cyborg: Flesh, Iron, Technology
  (52, 16, 100, 46, 84), -- Cyborg: Flesh, Magic, Water
  (53, 16, 100, 48, 75), -- Cyborg: Flesh, Might, Technology
  (54, 17, 90, 106, 132), -- Cycle: Balance, Light, Renewal
  (55, 17, 125, 109, 132), -- Cycle: Corrupt, Pure, Renewal
  (56, 17, 119, 132, 123), -- Cycle: Moon, Renewal, Sun
  (57, 18, 132, 123, 84), -- Dawn: Renewal, Sun, Water
  (58, 18, 97, 106, 123), -- Dawn: Dark, Light, Sun
  (59, 18, 24, 130, 123), -- Dawn: Fire, Omen, Sun
  (60, 19, 98, 118, 56), -- Desolate: Death, Hunger, Plant
  (61, 19, 110, 123, 88), -- Desolate: Sand, Sun, Wind
  (62, 19, 21, 103, 88), -- Desolate: Earth, Ice, Wind
  (63, 19, 118, 45, 56), -- Desolate: Hunger, Locust, Plant
  (64, 19, 91, 118, 45), -- Desolate: Blood, Hunger, Locust
  (65, 19, 92, 99, 123), -- Desolate: Bone, Dust, Sun
  (66, 19, 95, 36, 65), -- Desolate: Cold, Hammer, Sickle
  (67, 20, 10, 125, 112), -- Discordant: Bow, Corrupt, Song
  (68, 21, 90, 130, 139), -- Doom: Balance, Omen, Sin
  (69, 21, 143, 111, 113), -- Doom: Blight, Smoke, Venom
  (70, 21, 91, 125, 100), -- Doom: Blood, Corrupt, Flesh
  (71, 21, 91, 125, 131), -- Doom: Blood, Corrupt, Potent
  (72, 21, 91, 97, 139), -- Doom: Blood, Dark, Sin
  (73, 21, 91, 97, 130), -- Doom: Blood, Dark, Omen
  (74, 21, 125, 23, 102), -- Doom: Corrupt, Feast, Growth
  (75, 21, 97, 118, 142), -- Doom: Dark, Hunger, Void
  (76, 21, 98, 137, 124), -- Doom: Death, Dimension, Zeal
  (77, 21, 98, 137, 142), -- Doom: Death, Dimension, Void
  (78, 21, 98, 137, 140), -- Doom: Death, Dimension, Vast
  (79, 21, 102, 118, 142), -- Doom: Growth, Hunger, Void
  (80, 21, 119, 130, 123), -- Doom: Moon, Omen, Sun
  (81, 22, 100, 46, 108), -- Doppelganger: Flesh, Magic, Mirror
  (82, 22, 118, 46, 108), -- Doppelganger: Hunger, Magic, Mirror
  (83, 22, 1, 46, 108), -- Doppelganger: Adept, Magic, Mirror
  (84, 23, 46, 48, 136), -- Dragon: Magic, Might, Wing
  (85, 23, 46, 131, 136), -- Dragon: Magic, Potent, Wing
  (86, 24, 90, 97, 106), -- Eclipse: Balance, Dark, Light
  (87, 24, 90, 98, 105), -- Eclipse: Balance, Death, Life
  (88, 24, 90, 119, 123), -- Eclipse: Balance, Moon, Sun
  (89, 24, 90, 130, 124), -- Eclipse: Balance, Omen, Zeal
  (90, 24, 137, 119, 123), -- Eclipse: Dimension, Moon, Sun
  (91, 25, 21, 80, 140), -- Edifice: Earth, Trowel, Vast
  (92, 26, 91, 97, 134), -- Effigy: Blood, Dark, Shimmer
  (93, 26, 96, 101, 141), -- Effigy: Dance, Glass, Visage
  (94, 26, 133, 122, 79), -- Effigy: Rune, Star, Tree
  (95, 27, 90, 91, 133), -- Empower: Balance, Blood, Rune
  (96, 27, 90, 118, 46), -- Empower: Balance, Hunger, Magic
  (97, 27, 91, 102, 118), -- Empower: Blood, Growth, Hunger
  (98, 27, 91, 118, 48), -- Empower: Blood, Hunger, Might
  (99, 27, 12, 46, 123), -- Empower: Cat, Magic, Sun
  (100, 27, 114, 46, 74), -- Empower: Crystal, Magic, Sword
  (101, 27, 127, 118, 131), -- Empower: Elemental, Hunger, Potent
  (102, 27, 127, 107, 74), -- Empower: Elemental, Lightning, Sword
  (103, 27, 100, 102, 131), -- Empower: Flesh, Growth, Potent
  (104, 27, 30, 118, 142), -- Empower: Frog, Hunger, Void
  (105, 27, 107, 73, 74), -- Empower: Lightning, Swift, Sword
  (106, 27, 46, 48, 73), -- Empower: Magic, Might, Swift
  (107, 27, 48, 132, 139), -- Empower: Might, Renewal, Sin
  (108, 28, 12, 31, 132), -- Fertile: Cat, Fungus, Renewal
  (109, 29, 46, 109, 141), -- Fey: Magic, Pure, Visage
  (110, 30, 9, 24, 88), -- Firebird: Bird, Fire, Wind
  (111, 31, 1, 46, 48), -- Force: Adept, Magic, Might
  (112, 31, 90, 48, 131), -- Force: Balance, Might, Potent
  (113, 31, 46, 131, 62), -- Force: Magic, Potent, Shield
  (114, 32, 9, 24, 42), -- Forge: Bird, Fire, Iron
  (115, 32, 24, 36, 42), -- Forge: Fire, Hammer, Iron
  (116, 32, 24, 42, 75), -- Forge: Fire, Iron, Technology
  (117, 32, 24, 42, 84), -- Forge: Fire, Iron, Water
  (118, 32, 42, 107, 75), -- Forge: Iron, Lightning, Technology
  (119, 33, 21, 42, 62), -- Fortress: Earth, Iron, Shield
  (120, 34, 48, 73, 136), -- Garuda: Might, Swift, Wing
  (121, 34, 9, 48, 73), -- Garuda: Bird, Might, Swift
  (122, 35, 137, 46, 133), -- Gate: Dimension, Magic, Rune
  (123, 35, 137, 46, 142), -- Gate: Dimension, Magic, Void
  (124, 35, 137, 138, 133), -- Gate: Dimension, Myriad, Rune
  (125, 36, 24, 108, 113), -- Glimeron: Fire, Mirror, Venom
  (126, 37, 21, 35, 68), -- Gorgon: Earth, Hair, Snake
  (127, 38, 9, 12, 48), -- Griffin: Bird, Cat, Might
  (128, 39, 104, 47, 110), -- Guardian: Knowledge, Manatee, Sand
  (129, 39, 46, 62, 142), -- Guardian: Magic, Shield, Void
  (130, 39, 62, 78, 142), -- Guardian: Shield, Trap, Void
  (131, 40, 9, 126, 112), -- Harpy: Bird, Discord, Song
  (132, 40, 93, 129, 112), -- Harpy: Claw, Malign, Song
  (133, 40, 126, 112, 136), -- Harpy: Discord, Song, Wing
  (134, 41, 21, 56, 65), -- Harvest: Earth, Plant, Sickle
  (135, 41, 5, 41, 56), -- Harvest: Axe, Hunt, Plant
  (136, 42, 115, 138, 131), -- Hydra: Deep, Myriad, Potent
  (137, 42, 138, 132, 68), -- Hydra: Myriad, Renewal, Snake
  (138, 43, 91, 131, 132), -- Immortal: Blood, Potent, Renewal
  (139, 43, 102, 48, 132), -- Immortal: Growth, Might, Renewal
  (140, 43, 105, 46, 132), -- Immortal: Life, Magic, Renewal
  (141, 44, 42, 48, 73), -- Juggernaut: Iron, Might, Swift
  (142, 44, 48, 73, 82), -- Juggernaut: Might, Swift, Vehicle
  (143, 45, 90, 46, 133), -- Karmic: Balance, Magic, Rune
  (144, 45, 130, 133, 122), -- Karmic: Omen, Rune, Star
  (145, 46, 48, 53, 140), -- Kraken: Might, Octopus, Vast
  (146, 46, 115, 48, 53), -- Kraken: Deep, Might, Octopus
  (147, 46, 115, 138, 131), -- Kraken: Deep, Myriad, Potent
  (148, 47, 115, 48, 140), -- Leviathan: Deep, Might, Vast
  (149, 47, 25, 140, 84), -- Leviathan: Fish, Vast, Water
  (150, 48, 128, 56, 84), -- Lotus: Harmonic, Plant, Water
  (151, 48, 56, 74, 84), -- Lotus: Plant, Sword, Water
  (152, 49, 4, 46, 75), -- Magitech: Armour, Magic, Technology
  (153, 49, 107, 46, 75), -- Magitech: Lightning, Magic, Technology
  (154, 50, 12, 71, 113), -- Manticore: Cat, Spike, Venom
  (155, 51, 1, 73, 74), -- Master: Adept, Swift, Sword
  (156, 51, 1, 10, 73), -- Master: Adept, Bow, Swift
  (157, 51, 1, 15, 51), -- Master: Adept, Cloth, Needle
  (158, 51, 1, 96, 74), -- Master: Adept, Dance, Sword
  (159, 51, 1, 96, 87), -- Master: Adept, Dance, Whip
  (160, 51, 1, 24, 36), -- Master: Adept, Fire, Hammer
  (161, 51, 1, 24, 42), -- Master: Adept, Fire, Iron
  (162, 51, 1, 27, 37), -- Master: Adept, Foot, Hand
  (163, 51, 1, 34, 37), -- Master: Adept, Gun, Hand
  (164, 51, 1, 42, 75), -- Master: Adept, Iron, Technology
  (165, 51, 1, 43, 111), -- Master: Adept, Knife, Smoke
  (166, 51, 1, 46, 131), -- Master: Adept, Magic, Potent
  (167, 51, 1, 46, 74), -- Master: Adept, Magic, Sword
  (168, 51, 1, 51, 76), -- Master: Adept, Needle, Thread
  (169, 51, 1, 76, 87), -- Master: Adept, Thread, Whip
  (170, 51, 1, 117, 34), -- Master: Adept, Gathering, Gun
  (171, 51, 1, 138, 74), -- Master: Adept, Myriad, Sword
  (172, 51, 15, 51, 76), -- Master: Cloth, Needle, Thread
  (173, 51, 96, 112, 74), -- Master: Dance, Song, Sword
  (174, 51, 96, 74, 76), -- Master: Dance, Sword, Thread
  (175, 51, 27, 43, 73), -- Master: Foot, Knife, Swift
  (176, 52, 105, 109, 132), -- Ministration: Life, Pure, Renewal
  (177, 53, 13, 41, 48), -- Minotaur: Cattle, Hunt, Might
  (178, 53, 13, 48, 78), -- Minotaur: Cattle, Might, Trap
  (179, 54, 137, 134, 140), -- Mirage: Dimension, Shimmer, Vast
  (180, 54, 24, 106, 84), -- Mirage: Fire, Light, Water
  (181, 54, 110, 123, 141), -- Mirage: Sand, Sun, Visage
  (182, 54, 123, 140, 141), -- Mirage: Sun, Vast, Visage
  (183, 55, 21, 102, 48), -- Monolith: Earth, Growth, Might
  (184, 56, 1, 84, 88), -- Mystic: Adept, Water, Wind
  (185, 56, 90, 137, 128), -- Mystic: Balance, Dimension, Harmonic
  (186, 56, 90, 37, 42), -- Mystic: Balance, Hand, Iron
  (187, 56, 90, 73, 88), -- Mystic: Balance, Swift, Wind
  (188, 56, 90, 73, 74), -- Mystic: Balance, Swift, Sword
  (189, 56, 91, 132, 74), -- Mystic: Blood, Renewal, Sword
  (190, 56, 97, 104, 109), -- Mystic: Dark, Knowledge, Pure
  (191, 56, 97, 112, 140), -- Mystic: Dark, Song, Vast
  (192, 56, 128, 104, 109), -- Mystic: Harmonic, Knowledge, Pure
  (193, 56, 46, 48, 72), -- Mystic: Magic, Might, Staff
  (194, 56, 46, 130, 140), -- Mystic: Magic, Omen, Vast
  (195, 56, 46, 74, 88), -- Mystic: Magic, Sword, Wind
  (196, 56, 42, 48, 121), -- Mystic: Iron, Might, Serene
  (197, 57, 94, 140, 142), -- Nebula: Cloud, Vast, Void
  (198, 58, 90, 108, 142), -- Nemesis: Balance, Mirror, Void
  (199, 59, 138, 75, 140), -- Network: Myriad, Technology, Vast
  (200, 60, 21, 110, 84), -- Oasis: Earth, Sand, Water
  (201, 61, 140, 82, 84), -- Ocean: Vast, Vehicle, Water
  (202, 62, 1, 48, 131), -- Onslaught: Adept, Might, Potent
  (203, 62, 1, 48, 73), -- Onslaught: Adept, Might, Swift
  (204, 62, 10, 117, 138), -- Onslaught: Bow, Gathering, Myriad
  (205, 62, 24, 34, 82), -- Onslaught: Fire, Gun, Vehicle
  (206, 62, 102, 48, 132), -- Onslaught: Growth, Might, Renewal
  (207, 62, 102, 48, 124), -- Onslaught: Growth, Might, Zeal
  (208, 62, 34, 48, 131), -- Onslaught: Gun, Might, Potent
  (209, 62, 34, 48, 82), -- Onslaught: Gun, Might, Vehicle
  (210, 62, 34, 82, 88), -- Onslaught: Gun, Vehicle, Wind
  (211, 62, 37, 48, 73), -- Onslaught: Hand, Might, Swift
  (212, 62, 48, 131, 73), -- Onslaught: Might, Potent, Swift
  (213, 62, 48, 131, 140), -- Onslaught: Might, Potent, Vast
  (214, 62, 48, 73, 88), -- Onslaught: Might, Swift, Wind
  (215, 63, 138, 140, 141), -- Phantasmagoria: Myriad, Vast, Visage
  (216, 64, 24, 132, 136), -- Phoenix: Fire, Renewal, Wing
  (217, 65, 10, 97, 41), -- Predatory: Bow, Dark, Hunt
  (218, 65, 10, 41, 78), -- Predatory: Bow, Hunt, Trap
  (219, 65, 10, 70, 78), -- Predatory: Bow, Spider, Trap
  (220, 65, 41, 138, 89), -- Predatory: Hunt, Myriad, Wolf
  (221, 65, 69, 70, 136), -- Predatory: Spear, Spider, Wing
  (222, 66, 11, 107, 138), -- Prison: Cage, Lightning, Myriad
  (223, 66, 11, 133, 78), -- Prison: Cage, Rune, Trap
  (224, 66, 14, 42, 138), -- Prison: Chain, Iron, Myriad
  (225, 66, 117, 42, 48), -- Prison: Gathering, Iron, Might
  (226, 66, 62, 78, 140), -- Prison: Shield, Trap, Vast
  (227, 67, 1, 90, 132), -- Prosperity: Adept, Balance, Renewal
  (228, 67, 90, 132, 133), -- Prosperity: Balance, Renewal, Rune
  (229, 67, 23, 27, 57), -- Prosperity: Feast, Foot, Rabbit
  (230, 67, 102, 130, 123), -- Prosperity: Growth, Omen, Sun
  (231, 67, 102, 132, 62), -- Prosperity: Growth, Renewal, Shield
  (232, 67, 46, 133, 140), -- Prosperity: Magic, Rune, Vast
  (233, 68, 90, 116, 103), -- Refracting: Balance, Echo, Ice
  (234, 69, 9, 51, 112), -- Resonating: Bird, Needle, Song
  (235, 69, 114, 128, 121), -- Resonating: Crystal, Harmonic, Serene
  (236, 69, 116, 73, 88), -- Resonating: Echo, Swift, Wind
  (237, 70, 9, 48, 140), -- Roc: Bird, Might, Vast
  (238, 71, 91, 137, 32), -- Sacrifice: Blood, Dimension, Goat
  (239, 71, 137, 43, 139), -- Sacrifice: Dimension, Knife, Sin
  (240, 71, 118, 43, 123), -- Sacrifice: Hunger, Knife, Sun
  (241, 72, 37, 55, 133), -- Scribe: Hand, Paper, Rune
  (242, 72, 104, 55, 121), -- Scribe: Knowledge, Paper, Serene
  (243, 72, 104, 55, 133), -- Scribe: Knowledge, Paper, Rune
  (244, 73, 24, 42, 68), -- Serpent: Fire, Iron, Snake
  (245, 73, 24, 68, 84), -- Serpent: Fire, Snake, Water
  (246, 73, 24, 68, 88), -- Serpent: Fire, Snake, Wind
  (247, 74, 55, 74, 141), -- Simulacrum: Paper, Sword, Visage
  (248, 75, 1, 10, 41), -- Skirmish: Adept, Bow, Hunt
  (249, 76, 94, 73, 88), -- Sky: Cloud, Swift, Wind
  (250, 76, 119, 122, 123), -- Sky: Moon, Star, Sun
  (251, 76, 122, 123, 140), -- Sky: Star, Sun, Vast
  (252, 77, 9, 73, 88), -- Soaring: Bird, Swift, Wind
  (253, 77, 63, 84, 88), -- Soaring: Ship, Water, Wind
  (254, 77, 73, 82, 88), -- Soaring: Swift, Vehicle, Wind
  (255, 78, 1, 90, 131), -- Sovereign: Adept, Balance, Potent
  (256, 78, 1, 131, 60), -- Sovereign: Adept, Potent, Sceptre
  (257, 78, 97, 139, 84), -- Sovereign: Dark, Sin, Water
  (258, 78, 100, 46, 76), -- Sovereign: Flesh, Magic, Thread
  (259, 79, 97, 122, 123), -- Stellar: Dark, Star, Sun
  (260, 80, 94, 114, 88), -- Storm: Cloud, Crystal, Wind
  (261, 80, 115, 140, 88), -- Storm: Deep, Vast, Wind
  (262, 80, 99, 103, 88), -- Storm: Dust, Ice, Wind
  (263, 80, 21, 24, 88), -- Storm: Earth, Fire, Wind
  (264, 80, 24, 34, 107), -- Storm: Fire, Gun, Lightning
  (265, 80, 24, 131, 88), -- Storm: Fire, Potent, Wind
  (266, 80, 36, 107, 133), -- Storm: Hammer, Lightning, Rune
  (267, 80, 107, 46, 88), -- Storm: Lightning, Magic, Wind
  (268, 80, 107, 131, 88), -- Storm: Lightning, Potent, Wind
  (269, 80, 110, 140, 88), -- Storm: Sand, Vast, Wind
  (270, 81, 100, 139, 141), -- Succubus: Flesh, Sin, Visage
  (271, 81, 118, 46, 139), -- Succubus: Hunger, Magic, Sin
  (272, 82, 6, 57, 59), -- Swarm: Bat, Rabbit, Rat
  (273, 82, 91, 138, 136), -- Swarm: Blood, Myriad, Wing
  (274, 82, 97, 24, 59), -- Swarm: Dark, Fire, Rat
  (275, 82, 20, 26, 27), -- Swarm: Duck, Flea, Foot
  (276, 82, 24, 113, 83), -- Swarm: Fire, Venom, Wasp
  (277, 82, 131, 113, 83), -- Swarm: Potent, Venom, Wasp
  (278, 83, 46, 55, 133), -- Talisman: Magic, Paper, Rune
  (279, 84, 9, 107, 140), -- Thunderbird: Bird, Lightning, Vast
  (280, 85, 90, 137, 73), -- Time: Balance, Dimension, Swift
  (281, 85, 137, 140, 142), -- Time: Dimension, Vast, Void
  (282, 86, 90, 119, 84), -- Tranquil: Balance, Moon, Water
  (283, 86, 125, 98, 121), -- Tranquil: Corrupt, Death, Serene
  (284, 86, 121, 79, 140), -- Tranquil: Serene, Tree, Vast
  (285, 87, 1, 127, 46), -- Transfiguration: Adept, Elemental, Magic
  (286, 87, 5, 7, 119), -- Transfiguration: Axe, Bear, Moon
  (287, 87, 90, 21, 42), -- Transfiguration: Balance, Earth, Iron
  (288, 87, 90, 24, 103), -- Transfiguration: Balance, Fire, Ice
  (289, 87, 7, 102, 37), -- Transfiguration: Bear, Growth, Hand
  (290, 87, 9, 50, 85), -- Transfiguration: Bird, Mouse, Whale
  (291, 87, 91, 24, 42), -- Transfiguration: Blood, Fire, Iron
  (292, 87, 18, 21, 36), -- Transfiguration: Deer, Earth, Hammer
  (293, 87, 100, 102, 84), -- Transfiguration: Flesh, Growth, Water
  (294, 87, 118, 119, 89), -- Transfiguration: Hunger, Moon, Wolf
  (295, 87, 41, 119, 89), -- Transfiguration: Hunt, Moon, Wolf
  (296, 88, 9, 84, 88), -- Transgression: Bird, Water, Wind
  (297, 88, 25, 84, 88), -- Transgression: Fish, Water, Wind
  (298, 88, 125, 109, 139), -- Transgression: Corrupt, Pure, Sin
  (299, 88, 98, 137, 46), -- Transgression: Death, Dimension, Magic
  (300, 88, 98, 105, 139), -- Transgression: Death, Life, Sin
  (301, 88, 119, 138, 123), -- Transgression: Moon, Myriad, Sun
  (302, 89, 91, 48, 132), -- Troll: Blood, Might, Renewal
  (303, 90, 97, 106, 119), -- Twilight: Dark, Light, Moon
  (304, 90, 119, 130, 88), -- Twilight: Moon, Omen, Wind
  (305, 91, 6, 91, 98), -- Undeath: Bat, Blood, Death
  (306, 91, 91, 92, 125), -- Undeath: Blood, Bone, Corrupt
  (307, 91, 91, 125, 97), -- Undeath: Blood, Corrupt, Dark
  (308, 91, 91, 97, 98), -- Undeath: Blood, Dark, Death
  (309, 91, 91, 98, 20), -- Undeath: Blood, Death, Duck
  (310, 91, 91, 98, 118), -- Undeath: Blood, Death, Hunger
  (311, 91, 91, 98, 41), -- Undeath: Blood, Death, Hunt
  (312, 91, 91, 98, 119), -- Undeath: Blood, Death, Moon
  (313, 91, 91, 98, 139), -- Undeath: Blood, Death, Sin
  (314, 91, 91, 98, 68), -- Undeath: Blood, Death, Snake
  (315, 91, 91, 98, 70), -- Undeath: Blood, Death, Spider
  (316, 91, 91, 98, 141), -- Undeath: Blood, Death, Visage
  (317, 91, 91, 98, 89), -- Undeath: Blood, Death, Wolf
  (318, 91, 92, 125, 96), -- Undeath: Bone, Corrupt, Dance
  (319, 91, 92, 125, 100), -- Undeath: Bone, Corrupt, Flesh
  (320, 91, 125, 96, 100), -- Undeath: Corrupt, Dance, Flesh
  (321, 91, 98, 100, 118), -- Undeath: Death, Flesh, Hunger
  (322, 91, 98, 46, 110), -- Undeath: Death, Magic, Sand
  (323, 92, 108, 138, 75), -- Unity: Mirror, Myriad, Technology
  (324, 92, 128, 138, 140), -- Unity: Harmonic, Myriad, Vast
  (325, 93, 21, 56, 58), -- Verdant: Earth, Plant, Rake
  (326, 93, 21, 56, 140), -- Verdant: Earth, Plant, Vast
  (327, 93, 21, 64, 84), -- Verdant: Earth, Shovel, Water
  (328, 94, 90, 91, 114), -- Vessel: Balance, Blood, Crystal
  (329, 94, 90, 91, 118), -- Vessel: Balance, Blood, Hunger
  (330, 94, 90, 105, 51), -- Vessel: Balance, Life, Needle
  (331, 94, 94, 102, 82), -- Vessel: Cloud, Growth, Vehicle
  (332, 94, 114, 46, 131), -- Vessel: Crystal, Magic, Potent
  (333, 94, 98, 82, 84), -- Vessel: Death, Vehicle, Water
  (334, 94, 137, 140, 82), -- Vessel: Dimension, Vast, Vehicle
  (335, 94, 20, 42, 140), -- Vessel: Duck, Iron, Vast
  (336, 94, 20, 42, 141), -- Vessel: Duck, Iron, Visage
  (337, 94, 117, 46, 122), -- Vessel: Gathering, Magic, Star
  (338, 94, 42, 139, 88), -- Vessel: Iron, Sin, Wind
  (339, 94, 104, 75, 140), -- Vessel: Knowledge, Technology, Vast
  (340, 94, 59, 73, 84), -- Vessel: Rat, Swift, Water
  (341, 94, 75, 82, 88), -- Vessel: Technology, Vehicle, Wind
  (342, 95, 97, 130, 121), -- Vision: Dark, Omen, Serene
  (343, 95, 22, 46, 108), -- Vision: Eye, Magic, Mirror
  (344, 96, 21, 24, 131), -- Volcano: Earth, Fire, Potent
  (345, 96, 21, 24, 140), -- Volcano: Earth, Fire, Vast
  (346, 97, 125, 137, 142), -- Vortex: Corrupt, Dimension, Void
  (347, 97, 97, 142, 88), -- Vortex: Dark, Void, Wind
  (348, 97, 115, 140, 142), -- Vortex: Deep, Vast, Void
  (349, 97, 137, 118, 142), -- Vortex: Dimension, Hunger, Void
  (350, 97, 23, 46, 142), -- Vortex: Feast, Magic, Void
  (351, 97, 61, 84, 88), -- Vortex: Shark, Water, Wind
  (352, 97, 78, 142, 88), -- Vortex: Trap, Void, Wind
  (353, 98, 96, 138, 76), -- Weave: Dance, Myriad, Thread
  (354, 98, 96, 51, 76), -- Weave: Dance, Needle, Thread
  (355, 98, 128, 138, 130), -- Weave: Harmonic, Myriad, Omen
  (356, 99, 100, 118, 48), -- Wendigo: Flesh, Hunger, Might
  (357, 100, 90, 48, 124), -- Wrath: Balance, Might, Zeal
  (358, 100, 90, 131, 124), -- Wrath: Balance, Potent, Zeal
  (359, 100, 48, 131, 124), -- Wrath: Might, Potent, Zeal
  (360, 100, 91, 48, 131), -- Wrath: Blood, Might, Potent
  (361, 100, 90, 91, 48), -- Wrath: Balance, Blood, Might
  (362, 100, 24, 106, 124), -- Wrath: Fire, Light, Zeal
  (363, 100, 24, 106, 131), -- Wrath: Fire, Light, Potent
  (364, 100, 137, 106, 131), -- Wrath: Dimension, Light, Potent
  (365, 100, 1, 24, 124), -- Wrath: Adept, Fire, Zeal
  (366, 101, 9, 140, 88); -- Ziz: Bird, Vast, Wind


INSERT INTO ConfluenceUsers(id, confluence_id, name) VALUES
  (1, 7, 'Yumi Asano, the storm king'),
  (2, 11, 'Erika Asano'),
  (3, 14, 'Belinda Callahan'),
  (4, 21, 'Jason Asano'),
  (5, 21, 'Itsuki Tiwari'),
  (6, 23, 'Humphrey Geller'),
  (7, 24, 'Rufus Remore'),
  (8, 32, 'Gareth Xandier'),
  (9, 33, 'Hudson Kettering'),
  (10, 34, 'Taika Williams'),
  (11, 45, 'Clive Standish'),
  (12, 47, 'Amos Pensinata'),
  (13, 48, 'Beth Cavendish'),
  (14, 48, 'Cheryl Asano'),
  (15, 49, 'Greg'),
  (16, 51, 'Valdis Volaire'),
  (17, 51, 'Woolzy'),
  (18, 51, 'Akari Asano'),
  (19, 51, 'Asya Karadeniz'),
  (20, 51, 'Lance'),
  (21, 52, 'Ian Evans'),
  (22, 56, 'Sophie Wexler'),
  (23, 56, 'Emir Bahadir'),
  (24, 59, 'Nik Asano'),
  (25, 62, 'Thalia Mercer'),
  (26, 62, 'Emily'),
  (27, 62, 'Ruth'),
  (28, 62, 'Jack Gerling'),
  (29, 64, 'Henrietta Geller'),
  (30, 66, 'Henry Xeller'),
  (31, 67, 'Neil Davone'),
  (32, 67, 'Hiro Asano'),
  (33, 72, 'Miles Cotezee'),
  (34, 77, 'Kaito Asano'),
  (35, 80, 'Thadwick Mercer'),
  (36, 85, 'Danielle Geller'),
  (37, 87, 'Jory Tillman'),
  (38, 95, 'Kylie Chen'),
  (39, 96, 'Farrah Hurin');
