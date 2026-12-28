-- Every command that only the staff has, as it was said. The name stays even
-- if the character does not.
CREATE TABLE staff_deeds (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    character_id INT UNSIGNED NOT NULL,
    character_name VARCHAR(29) NOT NULL,
    words VARCHAR(255) NOT NULL,
    x SMALLINT UNSIGNED NOT NULL,
    y SMALLINT UNSIGNED NOT NULL,
    z TINYINT UNSIGNED NOT NULL,
    created_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    KEY staff_deeds_character (character_id, created_at),
    KEY staff_deeds_time (created_at)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- Addresses nobody but the staff may come in from. Accounts are banned in the
-- database of the website.
CREATE TABLE address_bans (
    address VARCHAR(45) NOT NULL PRIMARY KEY,
    -- Whose account was banned along with it, and ends it when forgiven.
    account_id INT UNSIGNED NOT NULL,
    reason VARCHAR(255) NOT NULL,
    banned_by INT UNSIGNED NOT NULL,
    -- Unix time.
    expires_at BIGINT NOT NULL,
    KEY address_bans_account (account_id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;
