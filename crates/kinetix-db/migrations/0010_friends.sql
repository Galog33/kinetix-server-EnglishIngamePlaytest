-- The list of friends of an account, the same for all its characters.
CREATE TABLE account_friends (
    account_id INT UNSIGNED NOT NULL,
    -- May belong to a character who was never in this database.
    character_id INT UNSIGNED NOT NULL,
    -- As it was when the friend was added.
    name VARCHAR(64) NOT NULL,
    description VARCHAR(128) NOT NULL DEFAULT '',
    icon TINYINT UNSIGNED NOT NULL DEFAULT 0,
    notify TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- One bit for each group, the first one for group 1.
    in_groups TINYINT UNSIGNED NOT NULL DEFAULT 0,
    PRIMARY KEY (account_id, character_id)
) ENGINE = InnoDB;

-- Groups an account made, from number 4. The first three are always the same.
CREATE TABLE account_friend_groups (
    account_id INT UNSIGNED NOT NULL,
    number TINYINT UNSIGNED NOT NULL,
    name VARCHAR(64) NOT NULL,
    PRIMARY KEY (account_id, number)
) ENGINE = InnoDB;

-- Friendships between accounts, as the Social window of the client shows them.
-- The list above, which is about characters, is another thing.
--
-- One row for each side: each account puts the other in a group of its own
-- choice. 1 contact, 2 friend, 3 close friend.
CREATE TABLE friendships (
    account_id INT UNSIGNED NOT NULL,
    friend_id INT UNSIGNED NOT NULL,
    in_group TINYINT UNSIGNED NOT NULL,
    -- Unix time.
    since INT UNSIGNED NOT NULL,
    PRIMARY KEY (account_id, friend_id)
) ENGINE = InnoDB;

-- Those not answered yet.
CREATE TABLE friendship_invitations (
    from_account_id INT UNSIGNED NOT NULL,
    to_account_id INT UNSIGNED NOT NULL,
    -- The character that sent it, with the name it had.
    character_name VARCHAR(255) NOT NULL,
    at INT UNSIGNED NOT NULL,
    PRIMARY KEY (from_account_id, to_account_id),
    KEY friendship_invitations_to (to_account_id)
) ENGINE = InnoDB;

-- Accounts whose invitations are not wanted.
CREATE TABLE blocked_accounts (
    account_id INT UNSIGNED NOT NULL,
    blocked_id INT UNSIGNED NOT NULL,
    at INT UNSIGNED NOT NULL,
    PRIMARY KEY (account_id, blocked_id)
) ENGINE = InnoDB;

-- What each group may see. 0 is everyone else. Without a row it is as it
-- comes.
CREATE TABLE friendship_rules (
    account_id INT UNSIGNED NOT NULL,
    of_group TINYINT UNSIGNED NOT NULL,
    shows_characters BOOLEAN NOT NULL,
    shows_account BOOLEAN NOT NULL,
    allows_inspection BOOLEAN NOT NULL,
    PRIMARY KEY (account_id, of_group)
) ENGINE = InnoDB;

-- Badges an account keeps to itself.
CREATE TABLE hidden_badges (
    account_id INT UNSIGNED NOT NULL,
    badge TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (account_id, badge)
) ENGINE = InnoDB;
