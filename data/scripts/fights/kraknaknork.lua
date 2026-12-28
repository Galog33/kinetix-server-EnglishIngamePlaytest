-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The end of The Rookie Guard: past a berserker that has to be lured away from
-- the way in, through a lair of energy barriers, and to Kraknaknork, for one
-- player at a time.
-- ASSUMED(15.40): the times and where everything leads, from Canary.
local guard, places = include("quests/rookie_guard"), include("quests/places")
local at = world.position
local MINUTE = 60
-- How far mission 12 is: 9 after the trap, 10 in the lair, 11 with the last
-- barrier open, 12 in the fight, 13 among his treasures, 14 out again.
local MISSION = 12

-------------------------------------------------------------- the berserker

local TRAP, BERSERKER = 12788, "Furious Orc Berserker"
local ENTRANCE, LAIR = at(31977, 32166, 9), at(31980, 32173, 10)

local function is_berserker(creature)
	return creature:is_monster() and creature:name() == BERSERKER
end

on.use({
	type = TRAP,
	run = function(use)
		local player, target = use.player, use.target
		if guard.at(player, MISSION) < 8 or not target or target:is_item() or not is_berserker(target) then
			return false
		end
		target:afflict("paralysis", 20)
		if guard.at(player, MISSION) == 8 then
			guard.advance(player, MISSION, 9)
		end
		player:message("The berserker can't catch you anymore - but only for 20 seconds. You need to lure him away from the teleporter!")
	end,
})

local near_entrance = world.region({ areas = { { ENTRANCE.x - 2, ENTRANCE.y - 2, ENTRANCE.x + 2, ENTRANCE.y + 2, ENTRANCE.z } } })

on.step_in({
	position = ENTRANCE,
	run = function(step)
		local player = step.creature
		if not player:is_player() or guard.at(player, MISSION) < 9 then
			return
		end
		for _, monster in ipairs(near_entrance:monsters()) do
			if is_berserker(monster) then
				player:message("As long as the orc berserker is near that teleporter, you can't enter.")
				player:teleport(step.from)
				world.effect(step.from, "teleport")
				return
			end
		end
		if guard.at(player, MISSION) == 9 then
			guard.advance(player, MISSION, 10)
			player:message("You're entering Kraknaknork's lair.")
		end
		player:teleport(LAIR)
		world.effect(LAIR, "teleport")
	end,
})

---------------------------------------------------------------- the barriers

local BARRIER, OPEN_FOR = 12796, MINUTE

for number, barrier in ipairs({
	{ at = at(31974, 32174, 10), throws = at(31977, 32174, 10), says = "Kraknaknork maintains strong energy barriers. There is only one way to disable them." },
	{ at = at(31962, 32174, 10), throws = at(31964, 32174, 10) },
	{ at = at(31960, 32184, 10), throws = at(31958, 32184, 10) },
	{ at = at(31953, 32187, 10), throws = at(31955, 32187, 10) },
	{ at = at(31972, 32183, 10), throws = at(31970, 32183, 10) },
	{ at = at(31952, 32174, 10), throws = at(31954, 32174, 10), is_last = true },
}) do
	on.step_in({
		position = barrier.at,
		run = function(step)
			local player = step.creature
			if not player:is_player() or not places.find(BARRIER, barrier.at) then
				return
			end
			player:teleport(barrier.throws)
			world.effect(barrier.at, "purple energy")
			world.effect(barrier.throws, "purple energy")
			if barrier.says then
				player:message(barrier.says)
			end
		end,
	})
	on.use({
		unique_id = 40063 + number, -- its lever
		run = function(use)
			local player = use.player
			if guard.at(player, MISSION) < 10 then
				return
			elseif not places.take(BARRIER, barrier.at) then
				player:say("<click>", use.item:position(), player)
				return
			end
			world.effect(barrier.at, "purple energy")
			player:message(number == 1 and "The energy barrier to the south temporarily disappeared."
				or "An energy barrier somewhere temporarily disappeared.")
			if barrier.is_last and guard.at(player, MISSION) == 10 then
				guard.advance(player, MISSION, 11)
			end
			after(OPEN_FOR * 1000, function() places.put(BARRIER, barrier.at) end)
		end,
	})
end

----------------------------------------------------------------- the fight

local BEFORE_HIS_DOOR = at(31954, 32174, 10)

local room = world.boss_room({
	boss = "Kraknaknork", at = at(31930, 32170, 10), area = { 31928, 32160, 31946, 32180, 10 },
	alone = at(31948, 32174, 10), arrives = at(31944, 32174, 10), exit = BEFORE_HIS_DOOR,
	wait = 0, time = 5 * MINUTE, time_after = 10 * MINUTE,
	may = function(player) return guard.at(player, MISSION) >= 11, "You have no business in there." end,
	began = function(_, _, team)
		if guard.at(team[1], MISSION) == 11 then
			guard.advance(team[1], MISSION, 12)
		end
		team[1]:message("You're entering Kraknaknork's throne room. You have 5 minutes to kill him!")
	end,
	ended = function(self, won)
		for _, player in ipairs(won and {} or self.region:players()) do
			player:heal(player:max_health())
			player:message("With his last energy, Kraknaknork pushes you out of his throne room. Hurry back and defeat him before he regains his power.")
		end
	end,
})

on.step_in({
	position = at(31945, 32174, 10), -- the way back
	run = function(step)
		local player = step.creature
		if player:is_player() then
			player:teleport(BEFORE_HIS_DOOR)
			world.effect(BEFORE_HIS_DOOR, "teleport")
			if room.fight and not room.fight.won then
				player:message("You backed out of the fight. You may try again at any time.")
			end
		end
	end,
})

------------------------------------------------------------- his treasures

local TREASURES, OUTSIDE = at(31932, 32171, 11), at(32016, 32150, 7)

on.step_in({
	position = at(31929, 32171, 10),
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		elseif guard.at(player, MISSION) ~= 12 or not (room.fight and room.fight.won) then
			player:message("You may not use this teleporter yet.")
			player:teleport(step.from)
			return
		end
		guard.advance(player, MISSION, 13)
		player:teleport(TREASURES)
		world.effect(TREASURES, "teleport")
	end,
})

guard.chest({ unique_id = 40073, kind = 3030, value = "KraknaknorkChests", flag = 1, mission = MISSION, from = 13, to = 13 })
guard.chest({ unique_id = 40074, kind = 3035, count = 2, value = "KraknaknorkChests", flag = 2, mission = MISSION, from = 13, to = 13 })

on.step_in({
	position = at(31932, 32167, 11),
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		if guard.at(player, MISSION) == 13 then
			guard.advance(player, MISSION, 14)
			player:message("With Kraknaknork's final source of energy, you escape the fortress. Time to return to Vascalir.")
		end
		player:heal(player:max_health())
		player:teleport(OUTSIDE)
		world.effect(OUTSIDE, "teleport")
	end,
})
