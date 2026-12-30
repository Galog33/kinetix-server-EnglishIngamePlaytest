-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Realm of Dreams: the magical key of Chayenne opens the way through the
-- graveyard of the dragons, and one who dreams finds what was left there.
-- Not done: the ritual of the dragons on the switches, which not even players
-- have understood.
local findings, passages, places = include("quests/findings"), include("quests/passages"), include("quests/places")
local at = world.position

local KEY, LEVEL = 14682, 40
local MAGIC_WALL, WALLS = 2129, { at(33075, 32591, 3), at(33076, 32591, 3) }
local STANDS_BESIDE = at(33075, 32593, 3)
local OPEN_FOR = 5 * 60

on.use({
	action_id = 55021,
	run = function(use)
		if use.item:type() ~= places.LEVER then
			use.player:message("You need to wait few minutes to use again.")
			return
		elseif use.player:carries(KEY) < 1 then
			use.player:message("You do not have the Chayenne's magical key.")
			return
		end
		for _, wall in ipairs(WALLS) do
			places.take(MAGIC_WALL, wall)
		end
		places.turn_for(use.item, places.PULLED, OPEN_FOR)
		after(OPEN_FOR * 1000, function()
			for _, wall in ipairs(WALLS) do
				places.clear(wall, STANDS_BESIDE)
				places.put(MAGIC_WALL, wall)
			end
		end)
	end,
})

-- ASSUMED(15.40): players tell that the book Key to Magic of Draconia is asked
-- for as well, but not how; here the key is enough.
passages.open({
	action_id = 55022, to = at(32829, 31451, 8),
	may = function(player)
		return player:level() >= LEVEL and player:carries(KEY) > 0,
			"You do not have level 40+ or missing the Chayenne's magical key."
	end,
	passed = function(player)
		player:message("You're entering the realm of dreams.")
	end,
})
passages.open({
	action_id = 55024, to = at(33117, 32604, 6),
	passed = function(player)
		player:message("Goodbye, dream traveller...")
	end,
})

local BEACH_BACKPACK = 5949
findings.add({
	action_id = 55023, quest = "U9_4.RealmOfDreams.Reward", inside = BEACH_BACKPACK,
	gives = { { 16244, 1 }, { 3659, 1 }, { 9035, 1 }, { 3027, 1 }, { 5882, 1 }, { 5791, 1 }, { 2995, 1 }, { 6570, 1 } },
	found = "You have found a beach backpack.", empty = "You already got your reward.",
})
