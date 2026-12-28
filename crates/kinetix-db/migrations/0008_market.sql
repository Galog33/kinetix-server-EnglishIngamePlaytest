-- Offers to sell or buy. What is offered already left who offers it.
CREATE TABLE market_offers (
    -- The client knows an offer by when it ends, in Unix time, and by a
    -- number among those that end in the same second.
    ends_at INT UNSIGNED NOT NULL,
    number SMALLINT UNSIGNED NOT NULL,
    character_id INT UNSIGNED NOT NULL,
    sells BOOLEAN NOT NULL,
    type_id SMALLINT UNSIGNED NOT NULL,
    tier TINYINT UNSIGNED NOT NULL,
    amount SMALLINT UNSIGNED NOT NULL,
    -- Of each one.
    price BIGINT UNSIGNED NOT NULL,
    anonymous BOOLEAN NOT NULL,
    PRIMARY KEY (ends_at, number),
    KEY market_offers_character (character_id)
) ENGINE = InnoDB;

-- What came of the offers of the last month.
CREATE TABLE market_deals (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    character_id INT UNSIGNED NOT NULL,
    at INT UNSIGNED NOT NULL,
    sells BOOLEAN NOT NULL,
    type_id SMALLINT UNSIGNED NOT NULL,
    tier TINYINT UNSIGNED NOT NULL,
    amount SMALLINT UNSIGNED NOT NULL,
    price BIGINT UNSIGNED NOT NULL,
    -- 0: cancelled; 1: its time ended; 2: someone accepted the offer of the
    -- character; 3: the character accepted the offer of someone.
    ended TINYINT UNSIGNED NOT NULL,
    KEY market_deals_at (at)
) ENGINE = InnoDB;

-- Tibia Coins that changed hands in the market, or came back from it. They
-- are of the accounts, which are of the website: what is written here along
-- with a deal is paid there right after, once.
CREATE TABLE market_coins (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    -- These stay here even if the account or the character do not.
    account_id INT UNSIGNED NOT NULL,
    character_id INT UNSIGNED NOT NULL,
    -- Unix time.
    at INT UNSIGNED NOT NULL,
    -- How many the account gets.
    credit INT UNSIGNED NOT NULL,
    -- How many were bought, or sold if negative. Nothing if they came back.
    traded INT NULL,
    -- Gold for each one.
    price BIGINT UNSIGNED NULL,
    -- The offer of the character they were sold from, and what was left of it.
    offer_ends_at INT UNSIGNED NULL,
    offer_number SMALLINT UNSIGNED NULL,
    offer_left SMALLINT UNSIGNED NULL,
    is_paid BOOLEAN NOT NULL DEFAULT FALSE,
    -- The line shown to the player, in the website.
    history_id INT UNSIGNED NULL,
    KEY market_coins_paid (is_paid),
    KEY market_coins_history (history_id),
    KEY market_coins_offer (offer_ends_at, offer_number)
) ENGINE = InnoDB;
