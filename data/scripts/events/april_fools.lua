-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- April's Fools: undead jesters raid almost every city once a day, in waves for
-- about five minutes, as players tell on TibiaWiki. Hoaxette is with the
-- visitors.
-- ASSUMED(15.40): the hours, how many jesters come and how long they stay.
local raids = include("events/raids")
local rules = system("events/parties").aprils_fools
local MINUTE = 60

local waves = {}
for wave = 1, rules.waves do
	waves[wave] = { after = (wave - 1) * MINUTE, amount = rules.jesters }
end
waves[1].text = "Oh no! %s beware! All bad entertainers are returning from their graves to haunt their audience once again!"

raids.daily({
	event = "April's Fools",
	monster = "Undead Jester",
	without = { Rathleton = true },
	stay = rules.stay_minutes * MINUTE,
	waves = waves,
})
