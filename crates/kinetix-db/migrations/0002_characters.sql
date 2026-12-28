-- Only what cannot be worked out: the level comes from the experience; the
-- maximum health, mana and capacity, from the level and the vocation. What
-- belongs to one system (bank, blessings, prey...) goes in a table of its own.
CREATE TABLE characters (
    -- Given by the website and unique in all worlds.
    id INT UNSIGNED NOT NULL PRIMARY KEY,
    -- Accounts belong to the website and may have characters in many worlds.
    account_id INT UNSIGNED NOT NULL,
    name VARCHAR(29) NOT NULL,
    -- 0 female, 1 male.
    sex TINYINT UNSIGNED NOT NULL,
    vocation TINYINT UNSIGNED NOT NULL,
    -- What only monks have: 0 none, 1 harmony, 2 justice, 3 sustain.
    virtue TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- Where the character returns to after death.
    town_id INT UNSIGNED NOT NULL,
    experience BIGINT UNSIGNED NOT NULL,
    health INT UNSIGNED NOT NULL,
    mana INT UNSIGNED NOT NULL,
    soul TINYINT UNSIGNED NOT NULL,
    stamina_minutes SMALLINT UNSIGNED NOT NULL,
    offline_training_seconds SMALLINT UNSIGNED NOT NULL,
    x SMALLINT UNSIGNED NOT NULL,
    y SMALLINT UNSIGNED NOT NULL,
    z TINYINT UNSIGNED NOT NULL,
    look SMALLINT UNSIGNED NOT NULL,
    look_head TINYINT UNSIGNED NOT NULL,
    look_body TINYINT UNSIGNED NOT NULL,
    look_legs TINYINT UNSIGNED NOT NULL,
    look_feet TINYINT UNSIGNED NOT NULL,
    look_addons TINYINT UNSIGNED NOT NULL,
    created_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    -- Time away gives back stamina and trains skills.
    last_login_at DATETIME NULL,
    last_logout_at DATETIME NULL,
    -- The mount ridden last, by number, with its colors, and the look of the
    -- familiar. Zeros for none.
    mount SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    mount_head TINYINT UNSIGNED NOT NULL DEFAULT 0,
    mount_body TINYINT UNSIGNED NOT NULL DEFAULT 0,
    mount_legs TINYINT UNSIGNED NOT NULL DEFAULT 0,
    mount_feet TINYINT UNSIGNED NOT NULL DEFAULT 0,
    any_mount TINYINT UNSIGNED NOT NULL DEFAULT 0,
    familiar SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    -- Charm points earned, spent or not, and echoes not given by charms. What
    -- was spent is what the charms cost.
    charm_points INT UNSIGNED NOT NULL DEFAULT 0,
    charm_echoes INT UNSIGNED NOT NULL DEFAULT 0,
    charm_expansion TINYINT UNSIGNED NOT NULL DEFAULT 0,
    prey_cards INT UNSIGNED NOT NULL DEFAULT 0,
    -- Preys that were bought.
    third_prey TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- The bosses chosen to get more from and how often one was taken out.
    boss_one SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    boss_two SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    boss_removals TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- Whether loot without a place of its own goes to the backpack.
    loot_to_backpack TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- Staff plays but does not compete.
    is_staff TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- Dust for the forge and the most of it a character can have.
    dust SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    dust_limit SMALLINT UNSIGNED NOT NULL DEFAULT 100,
    -- The wheel of destiny: one bit for each scroll read, whether the first
    -- gems were given, and seconds of fighting until the gift of life works
    -- again.
    wheel_scrolls TINYINT UNSIGNED NOT NULL DEFAULT 0,
    wheel_began TINYINT UNSIGNED NOT NULL DEFAULT 0,
    gift_left INT UNSIGNED NOT NULL DEFAULT 0,
    -- Who has no premium time may buy the second prey too.
    second_prey TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- The first time all charms are given back is free.
    charms_reset TINYINT UNSIGNED NOT NULL DEFAULT 0,
    UNIQUE KEY characters_name (name),
    KEY characters_account (account_id),
    -- For the rankings, which read the best ones only.
    KEY characters_experience (experience),
    CONSTRAINT characters_sex CHECK (sex <= 1)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE character_skills (
    character_id INT UNSIGNED NOT NULL,
    -- 0 magic, 1 fist, 2 club, 3 sword, 4 axe, 5 distance, 6 shielding, 7 fishing.
    skill TINYINT UNSIGNED NOT NULL,
    level SMALLINT UNSIGNED NOT NULL,
    tries BIGINT UNSIGNED NOT NULL,
    PRIMARY KEY (character_id, skill),
    -- For the rankings, which read the best ones only.
    KEY character_skills_ranking (skill, level, tries),
    CONSTRAINT character_skills_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE character_blessings (
    character_id INT UNSIGNED NOT NULL,
    -- From 1, twist of fate, to 8.
    blessing TINYINT UNSIGNED NOT NULL,
    amount TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (character_id, blessing),
    CONSTRAINT character_blessings_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- Only for characters with a skull that lasts.
CREATE TABLE character_skulls (
    character_id INT UNSIGNED NOT NULL PRIMARY KEY,
    -- 4 red, 5 black.
    skull TINYINT UNSIGNED NOT NULL,
    -- Unix time.
    ends_at BIGINT UNSIGNED NOT NULL,
    CONSTRAINT character_skulls_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- Unjustified kills that still count for a skull.
CREATE TABLE character_kills (
    character_id INT UNSIGNED NOT NULL,
    -- Only tells apart kills of the same second.
    position SMALLINT UNSIGNED NOT NULL,
    -- Unix time.
    killed_at BIGINT UNSIGNED NOT NULL,
    -- In open worlds, several players answer for the same death, each for a
    -- part of it, in hundredths.
    part TINYINT UNSIGNED NOT NULL DEFAULT 100,
    PRIMARY KEY (character_id, position),
    CONSTRAINT character_kills_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- What stays on a character for a while. The game reads it whole and nobody
-- searches in it, so it is kept as the game writes it.
CREATE TABLE character_conditions (
    character_id INT UNSIGNED NOT NULL PRIMARY KEY,
    conditions JSON NOT NULL,
    CONSTRAINT character_conditions_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE character_spell_waits (
    character_id INT UNSIGNED NOT NULL,
    spell SMALLINT UNSIGNED NOT NULL,
    -- Unix time.
    ready_at BIGINT UNSIGNED NOT NULL,
    PRIMARY KEY (character_id, spell),
    CONSTRAINT character_spell_waits_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- Gold in the bank. Only who has some has a row.
CREATE TABLE character_banks (
    character_id INT UNSIGNED NOT NULL,
    balance BIGINT UNSIGNED NOT NULL,
    PRIMARY KEY (character_id),
    CONSTRAINT character_banks_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;
