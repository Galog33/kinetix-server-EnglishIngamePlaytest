-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Pythius the Rotten, for the Firewalker Boots. A pick lets the steam out under
-- his cave (quests/beregar.lua), and one challenger steps into the portal that
-- the cooled lava leaves behind.
local places = include("quests/places")

local at = world.position
local BOOTS = "U8_4.TheHiddenCityOfBeregar.FirewalkerBoots"
local LAVA, COOLED, ROCK, STEAM, PORTAL, BREAKS = 21477, 5815, 1791, 8425, 1949, 50127
local portal, vent, reward = at(32551, 31376, 15), at(32551, 31379, 15), at(32577, 31403, 15)

local function heat_up()
	places.take(PORTAL, portal)
	for x = 32550, 32551 do
		for y = 31373, 31379 do
			places.change(COOLED, LAVA, at(x, y, 15))
		end
	end
	if not places.find(STEAM, vent) then
		world.create(ROCK, 1, vent)
		world.create(STEAM, 1, vent):set_attribute("action_id", BREAKS)
	end
end

world.boss_room({
	boss = "Pythius the Rotten", at = at(32571, 31406, 15),
	alone = portal, arrives = at(32560, 31404, 15),
	area = { 32559, 31397, 32573, 31412, 15 },
	exit = at(32552, 31378, 15), portal = at(32560, 31406, 15),
	level = 100, wait = 0, time_after = 0,
	may = function(player)
		return player:quest(BOOTS) ~= 1, "You have already taken your part of the treasure."
	end,
	began = function(_, fight, team)
		heat_up()
		fight.boss:say("WHO IS SNEAKING AROUND BEHIND MY TREASURE?")
		world.effect(team[1]:position(), "teleport")
	end,
	fell = function(room, players)
		for _, player in ipairs(players) do
			player:say("NICE FIGHTING LITTLE WORM, YOUR VICTORY SHALL BE REWARDED!", at(32572, 31405, 15))
			player:teleport(reward)
			world.effect(reward, "teleport")
		end
		room:empty()
	end,
})
