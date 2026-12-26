-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Gravedigger of Drefia.
local quests = include("tools/quests")

local POFF = 3
local DRAGON_TEAR, FRAGMENT = 19084, 18933
local GRAVEDIGGER = "U10_10.TheGravediggerOfDrefia."

local function find(use, type, text)
	use.player:hand(type)
	use.player:message(text)
	world.effect(use.player:position(), POFF)
end

-- Three dragon tears for the altar.
-- ASSUMED(15.40): which of the three texts belongs to which place.
local tears = {
	{ world.position(33064, 32435, 10), "This one is warm to the touch and burns in a fiery light." },
	{ world.position(33061, 32428, 10), "It glows in an unearthly orange light." },
	{ world.position(33065, 32423, 10), "This one shines and shimmers as if still liquid." },
}

for number, tear in ipairs(tears) do
	local taken = GRAVEDIGGER .. "SmallDragonTears" .. number
	quests.want("shovel", {
		position = tear[1],
		run = function(use)
			local player = use.player
			if player:quest(taken) >= 1 or player:quest(GRAVEDIGGER .. "Mission14") ~= 1 then
				player:message("You find nothing of interest.")
				return
			end
			player:set_quest(taken, 1)
			find(use, DRAGON_TEAR, "You found a dragon tear. " .. tear[2])
		end,
	})
end

-- The scroll piece beside the grave of Akab.
quests.want("shovel", {
	action_id = 4654,
	run = function(use)
		local player = use.player
		if player:quest(GRAVEDIGGER .. "Mission49") ~= 1 or player:quest(GRAVEDIGGER .. "Mission50") >= 1 then
			return false
		end
		player:set_quest(GRAVEDIGGER .. "Mission50", 1)
		find(use, FRAGMENT, "You found a piece of the scroll. You pocket it quickly.")
	end,
})

-- The torn one between three big stones.
quests.want("shovel", {
	action_id = 4668,
	run = function(use)
		if use.player:quest(GRAVEDIGGER .. "Mission71") ~= 1 then
			return false
		end
		use.player:set_quest(GRAVEDIGGER .. "Mission71", 2)
		find(use, FRAGMENT, "A torn scroll piece emerges. Probably gnawed off by rats.")
	end,
})
