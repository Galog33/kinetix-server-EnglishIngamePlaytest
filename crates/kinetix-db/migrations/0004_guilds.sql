-- Guilds belong to the server of the game, which reads them all when it opens
-- and writes what changes. While it is open nobody else may write here.
CREATE TABLE guilds (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    -- Accents count, as they do for the server, or two that it takes for
    -- different ones could not be kept.
    name VARCHAR(60) COLLATE utf8mb4_0900_as_ci NOT NULL,
    -- The message members read when they enter the channel of the guild.
    motto VARCHAR(255) NOT NULL DEFAULT '',
    -- Gold.
    bank BIGINT UNSIGNED NOT NULL DEFAULT 0,
    -- What everyone may read about it.
    description VARCHAR(1000) NOT NULL DEFAULT '',
    -- Shape, both colors and symbol, one byte each; zero for none.
    emblem INT UNSIGNED NOT NULL DEFAULT 0,
    takes_applications TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- Zero while it gathers its first vice leaders.
    is_active TINYINT UNSIGNED NOT NULL DEFAULT 1,
    -- When it is over if it does not get what it lacks.
    ends_at DATETIME NULL,
    founded_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    UNIQUE KEY guilds_name (name)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE guild_ranks (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    guild_id INT UNSIGNED NOT NULL,
    name VARCHAR(60) NOT NULL,
    -- 1 member, 2 vice leader, 3 leader.
    level TINYINT UNSIGNED NOT NULL,
    -- Its place among those of the same guild, from the highest. Those with
    -- the same go by their level and number.
    place TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- What members reach to get it by themselves: 1 days in the guild, 2 a
    -- level, 3 achievement points. NULL if only others give it.
    goal_kind TINYINT UNSIGNED NULL,
    goal_amount INT UNSIGNED NULL,
    KEY guild_ranks_guild (guild_id),
    CONSTRAINT guild_ranks_level CHECK (level BETWEEN 1 AND 3),
    CONSTRAINT guild_ranks_guild FOREIGN KEY (guild_id)
        REFERENCES guilds (id) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- Numbers of characters come from the website: one may be in a guild before
-- it ever enters this world.
CREATE TABLE guild_members (
    character_id INT UNSIGNED NOT NULL PRIMARY KEY,
    guild_id INT UNSIGNED NOT NULL,
    rank_id INT UNSIGNED NOT NULL,
    nick VARCHAR(30) NOT NULL DEFAULT '',
    joined_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    -- Whether the leader keeps it from getting ranks by itself.
    is_held TINYINT UNSIGNED NOT NULL DEFAULT 0,
    KEY guild_members_guild (guild_id),
    CONSTRAINT guild_members_guild FOREIGN KEY (guild_id)
        REFERENCES guilds (id) ON DELETE CASCADE,
    CONSTRAINT guild_members_rank FOREIGN KEY (rank_id)
        REFERENCES guild_ranks (id) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- While a guild has no leader: whom each vice leader wants.
CREATE TABLE guild_votes (
    character_id INT UNSIGNED NOT NULL PRIMARY KEY,
    guild_id INT UNSIGNED NOT NULL,
    chosen_id INT UNSIGNED NOT NULL,
    KEY guild_votes_guild (guild_id),
    CONSTRAINT guild_votes_guild FOREIGN KEY (guild_id)
        REFERENCES guilds (id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE guild_invitations (
    character_id INT UNSIGNED NOT NULL,
    guild_id INT UNSIGNED NOT NULL,
    invited_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    PRIMARY KEY (character_id, guild_id),
    KEY guild_invitations_guild (guild_id),
    CONSTRAINT guild_invitations_guild FOREIGN KEY (guild_id)
        REFERENCES guilds (id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE guild_applications (
    character_id INT UNSIGNED NOT NULL,
    guild_id INT UNSIGNED NOT NULL,
    message VARCHAR(255) NOT NULL DEFAULT '',
    applied_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    -- Who was refused has to wait before the next one.
    refused_at DATETIME NULL,
    PRIMARY KEY (character_id, guild_id),
    KEY guild_applications_guild (guild_id),
    CONSTRAINT guild_applications_guild FOREIGN KEY (guild_id)
        REFERENCES guilds (id) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- What guilds announced. Each is forgotten a day after it began.
CREATE TABLE guild_events (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    guild_id INT UNSIGNED NOT NULL,
    title VARCHAR(50) NOT NULL,
    text VARCHAR(500) NOT NULL DEFAULT '',
    starts_at DATETIME NOT NULL,
    -- For everyone, or only for the members.
    is_public TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- The name of who announced it.
    announced_by VARCHAR(60) NOT NULL DEFAULT '',
    KEY guild_events_guild (guild_id),
    KEY guild_events_public (is_public, starts_at),
    CONSTRAINT guild_events_guild FOREIGN KEY (guild_id)
        REFERENCES guilds (id) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- What happened in each guild in the last month, for its members to read.
CREATE TABLE guild_log (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    guild_id INT UNSIGNED NOT NULL,
    happened_at DATETIME NOT NULL,
    -- What it was, by the numbers of the server.
    kind TINYINT UNSIGNED NOT NULL,
    -- Names, as whoever did it or had it done may be gone.
    who VARCHAR(60) NOT NULL DEFAULT '',
    whom VARCHAR(60) NOT NULL DEFAULT '',
    gold BIGINT UNSIGNED NOT NULL DEFAULT 0,
    -- The rank, for example.
    detail VARCHAR(60) NOT NULL DEFAULT '',
    KEY guild_log_guild (guild_id, id),
    KEY guild_log_happened (happened_at),
    CONSTRAINT guild_log_guild FOREIGN KEY (guild_id)
        REFERENCES guilds (id) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- Wars outlive the guilds, as the other one remembers them.
CREATE TABLE guild_wars (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    -- The one that declared it, and the other.
    guild_id INT UNSIGNED NOT NULL,
    enemy_id INT UNSIGNED NOT NULL,
    guild_name VARCHAR(60) NOT NULL DEFAULT '',
    enemy_name VARCHAR(60) NOT NULL DEFAULT '',
    -- When somebody last wrote terms or agreed to them.
    offered_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    -- The guild that has to answer.
    turn_id INT UNSIGNED NOT NULL DEFAULT 0,
    is_accepted TINYINT UNSIGNED NOT NULL DEFAULT 0,
    -- NULL until it begins.
    started_at DATETIME NULL,
    -- When it ends by itself, or when it ended.
    ends_at DATETIME NULL,
    -- How long it was agreed to last.
    days SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    kill_limit INT UNSIGNED NOT NULL DEFAULT 0,
    -- Gold each side puts at stake.
    guild_fee BIGINT UNSIGNED NOT NULL DEFAULT 0,
    enemy_fee BIGINT UNSIGNED NOT NULL DEFAULT 0,
    comment VARCHAR(255) NOT NULL DEFAULT '',
    -- NULL until it is over: 1 for the kills, 2 for the time, 3 if one gave
    -- up, 4 if one is over, 5 if it was refused.
    outcome TINYINT UNSIGNED NULL,
    -- NULL too if nobody won.
    winner_id INT UNSIGNED NULL,
    -- Gold the winner got of the other.
    prize BIGINT UNSIGNED NOT NULL DEFAULT 0,
    KEY guild_wars_guild (guild_id),
    KEY guild_wars_enemy (enemy_id),
    KEY guild_wars_outcome (outcome)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE guild_war_kills (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    war_id INT UNSIGNED NOT NULL,
    -- The guild of the killer.
    guild_id INT UNSIGNED NOT NULL,
    killer VARCHAR(50) NOT NULL,
    victim VARCHAR(50) NOT NULL,
    killed_at DATETIME NOT NULL,
    KEY guild_war_kills_war (war_id),
    CONSTRAINT guild_war_kills_war FOREIGN KEY (war_id)
        REFERENCES guild_wars (id) ON DELETE CASCADE
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;
