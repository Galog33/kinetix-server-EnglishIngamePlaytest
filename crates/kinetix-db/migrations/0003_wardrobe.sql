CREATE TABLE character_outfits (
    character_id INT UNSIGNED NOT NULL,
    look SMALLINT UNSIGNED NOT NULL,
    -- One bit for each.
    addons TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (character_id, look),
    CONSTRAINT character_outfits_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE character_companions (
    character_id INT UNSIGNED NOT NULL,
    -- 1 mounts, by number; 2 familiars, by look.
    kind TINYINT UNSIGNED NOT NULL,
    companion SMALLINT UNSIGNED NOT NULL,
    PRIMARY KEY (character_id, kind, companion),
    CONSTRAINT character_companions_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;
