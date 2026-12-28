-- Items of characters and those on the floor of a house are in the same table,
-- so the number of an item cannot be in both.
CREATE TABLE items (
    -- Given once and never reused: the same item cannot be in two places.
    id BIGINT UNSIGNED NOT NULL PRIMARY KEY,
    character_id INT UNSIGNED NULL,
    house_id INT UNSIGNED NULL,
    -- The item it is inside of; NULL for the outermost.
    container_id BIGINT UNSIGNED NULL,
    -- What is not on the body: 1 to 20 for a box of the depot and 100 for the
    -- inbox. NULL when worn or inside an item, which goes with its container.
    kept_in TINYINT UNSIGNED NULL,
    -- Body slot when worn; otherwise only the order inside the container.
    position INT NOT NULL,
    type_id SMALLINT UNSIGNED NOT NULL,
    -- Amount, fluid or charges, depending on the type.
    count SMALLINT UNSIGNED NOT NULL,
    attributes JSON NULL,
    -- The tile, for what lies on the floor.
    x SMALLINT UNSIGNED NULL,
    y SMALLINT UNSIGNED NULL,
    z TINYINT UNSIGNED NULL,
    KEY items_character (character_id),
    KEY items_house (house_id),
    CONSTRAINT items_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE,
    CONSTRAINT items_house FOREIGN KEY (house_id) REFERENCES houses (id),
    CONSTRAINT items_one_holder CHECK ((character_id IS NULL) <> (house_id IS NULL))
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- Units of common items kept in the supply stash.
CREATE TABLE character_stash (
    character_id INT UNSIGNED NOT NULL,
    type_id SMALLINT UNSIGNED NOT NULL,
    amount INT UNSIGNED NOT NULL,
    PRIMARY KEY (character_id, type_id),
    CONSTRAINT character_stash_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- Containers chosen for each category of things.
CREATE TABLE character_containers (
    character_id INT UNSIGNED NOT NULL,
    category TINYINT UNSIGNED NOT NULL,
    -- 0 for loot, 1 for what comes from anywhere else.
    purpose TINYINT UNSIGNED NOT NULL,
    item_id BIGINT UNSIGNED NOT NULL,
    PRIMARY KEY (character_id, category, purpose),
    CONSTRAINT character_containers_character FOREIGN KEY (character_id)
        REFERENCES characters (id) ON DELETE CASCADE
) ENGINE = InnoDB;
