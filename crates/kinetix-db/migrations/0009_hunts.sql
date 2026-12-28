-- Monsters killed, by race, for the bestiary and the bosstiary.
CREATE TABLE character_hunts (
    character_id INT UNSIGNED NOT NULL,
    race SMALLINT UNSIGNED NOT NULL,
    kills INT UNSIGNED NOT NULL,
    -- Shown in the tracker of the client.
    tracked TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- Whether the soul of the race was defeated in the soulpit. There is a row
    -- for it even with no kills.
    mastered TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- Whether the character helped to defeat an echo warden of the race.
    warden TINYINT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (character_id, race),
    CONSTRAINT character_hunts_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE character_charms (
    character_id INT UNSIGNED NOT NULL,
    -- As the client numbers them.
    charm TINYINT UNSIGNED NOT NULL,
    -- From 1 to 3; 0 for one given back.
    tier TINYINT UNSIGNED NOT NULL,
    -- The race it works against; 0 for none.
    race SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (character_id, charm),
    CONSTRAINT character_charms_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE character_preys (
    character_id INT UNSIGNED NOT NULL,
    slot TINYINT UNSIGNED NOT NULL,
    -- The monster hunted; 0 for none.
    race SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    -- 0 damage, 1 defense, 2 experience, 3 loot. Without stars there is none.
    bonus TINYINT UNSIGNED NOT NULL DEFAULT 0,
    stars TINYINT UNSIGNED NOT NULL DEFAULT 0,
    seconds SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    -- 0 nothing, 1 another bonus, 2 the same one, when the time is over.
    renewal TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- Paid to choose any monster.
    any_race TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- Unix time from which another list costs nothing.
    free_at BIGINT UNSIGNED NOT NULL DEFAULT 0,
    -- Races to choose from, two bytes each.
    choices VARBINARY(64) NOT NULL,
    PRIMARY KEY (character_id, slot),
    CONSTRAINT character_preys_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;
