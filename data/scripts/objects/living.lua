-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Things with someone living in them.
local tools = include("tools/common")

-- The bird sings, until one day its heart fails.
local BIRDCAGE, SILENT_CAGE = 2976, 2975
local SONGS = 1000 -- ASSUMED(15.40): one in a thousand is its last, as players tell

on.use({
	type = BIRDCAGE,
	run = function(use)
		if math.random(SONGS) == 1 then
			use.item:become(SILENT_CAGE)
			use.player:achieve("Oops")
		else
			world.effect(use.item:position(), "yellow sound")
		end
	end,
})

on.use({
	type = 23691, -- fish in a tank
	run = function(use)
		world.effect(use.item:position(), "jumping fish")
	end,
})

-- Fairies do not like to be touched.
local TEASING = { "Fairy Teasing", 100 }
local FAIRY, GONE_FAIRY, GONE_FOR = 25747, 25748, 60

on.use({
	type = FAIRY,
	run = function(use)
		if tools.change_for(GONE_FOR, use.item, GONE_FAIRY) then
			use.player:message("Doooon't touch me! *puff*")
			use.player:count_toward(TEASING[1], TEASING[2])
		end
	end,
})

on.use({
	type = { 25313, 25318 }, -- small plant houses, by night and by day
	run = function(use)
		world.effect(use.item:position(), "pixie explosion")
		use.player:message("This is my house! Back off!")
		use.player:count_toward(TEASING[1], TEASING[2])
	end,
})

-- The golden outfit on show changes for who has all of it.
local displays = {
	{ 31500, 31505, 31513, 31509 },
	{ 31502, 31506, 31514, 31510 },
	{ 31503, 31507, 31515, 31511 },
	{ 31504, 31508, 31516, 31512 },
}
local next_of, types = {}, {}
for _, round in ipairs(displays) do
	for index, type in ipairs(round) do
		next_of[type] = round[index % #round + 1]
		types[#types + 1] = type
	end
end

on.use({
	type = types,
	run = function(use)
		local at = use.item:position()
		if not use.player:has_outfit("Golden", 3) then
			use.player:message("You need Full Golden Outfit to use it.")
			return world.effect(at, "poff")
		end
		use.item:become(next_of[use.item:type()])
		world.effect(at, "early thunder")
	end,
})
