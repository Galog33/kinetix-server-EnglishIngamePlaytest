-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Adventures of Galthen: the satchel in the dead tree, the ways into the
-- Forest of Life and Iksupan, and the idol of Tukh.
-- Not done: what Kesar, Lesh and Sandomo ask for, and the keys of Iksupan. Until
-- then a level opens each way.
local passages = include("quests/passages")
local at = world.position

--------------------------------------------------------------- the lost queen

-- Every thirty days, as CipSoft confirmed.
local SATCHEL, ARTEFACT_BOX = 36813, 36810
local SATCHEL_WAIT, SATCHEL_AGAIN = "galthens_satchel", 30 * 24 * 60 * 60
local OUT_OF_THE_CAVE = at(32396, 32520, 7)

on.use({
	position = at(32366, 32542, 8),
	run = function(use)
		local player, text = use.player, "Empty."
		if player:wait_left(SATCHEL_WAIT) <= 0 then
			local given, reason = player:give_filled(SATCHEL, { { ARTEFACT_BOX, 1 } })
			if not given then
				player:refuse(reason)
				return
			end
			player:start_wait(SATCHEL_WAIT, SATCHEL_AGAIN)
			text = "You have found Galthen's satchel."
		end
		player:teleport(OUT_OF_THE_CAVE)
		world.effect(OUT_OF_THE_CAVE, "water splash")
		player:message(text)
	end,
})

local function from_level(level)
	return function(player)
		return player:level() >= level, ("You need at least level %d to enter."):format(level)
	end
end

passages.open({ position = at(32424, 32500, 10), to = at(32405, 32497, 10), may = from_level(250) })
passages.open({ position = at(32405, 32498, 10), to = at(32424, 32498, 10) })

-- A short way, for those who already met the queen.
for _, way in ipairs({
	{ at(32419, 32458, 7), at(32528, 32489, 11) },
	{ at(32528, 32488, 11), at(32418, 32458, 7) },
}) do
	on.use({
		position = way[1],
		run = function(use)
			if not use.player:has_killed("Megasylvan Yselda") then
				use.player:message("This root seems to thicken and wreathe the moment you try to grab it.")
				return
			end
			use.player:teleport(way[2])
			world.effect(way[2], "teleport")
		end,
	})
end

------------------------------------------------------------- the city of gold

local IKSUPAN_LEVEL, RUINS = 150, at(32728, 32880, 7)

on.use({
	position = at(32728, 32878, 7),
	run = function(use)
		if use.player:level() < IKSUPAN_LEVEL then
			use.player:message(("You need at least level %d to enter."):format(IKSUPAN_LEVEL))
			return
		end
		local city = at(34015, 31890, 8)
		use.player:teleport(city)
		world.effect(city, "teleport")
	end,
})
passages.open({ position = { at(34015, 31892, 8), at(34041, 31726, 10) }, to = RUINS })

-- Deeper into the city, for those who beat its guardian. The keys, the spikes
-- and the pipelines are not done; what they opened is open.
-- ASSUMED(15.40): where each way comes out.
local FLAME = 1959
local LAST_STAND, BEFORE_AHAU = at(34072, 31678, 9), at(34046, 31717, 10)
passages.open({
	position = at(34036, 31728, 10),
	to = LAST_STAND,
	may = function(player)
		return player:has_killed("Ahau"), "Ahau still guards the way into the deep city."
	end,
})
on.startup(function()
	world.create(FLAME, 1, at(34072, 31676, 9))
end)
passages.open({ position = at(34072, 31676, 9), to = BEFORE_AHAU })

local HUB, AT_THE_HUB = at(34078, 31581, 10), at(34073, 31596, 9)
for _, way in ipairs({ { at(34077, 31580, 10), AT_THE_HUB }, { at(34072, 31597, 9), HUB } }) do
	on.use({
		position = way[1],
		run = function(use)
			use.player:teleport(way[2])
			world.effect(way[2], "teleport")
		end,
	})
end

local FROM_THE_ARENA = at(34053, 31431, 11)
on.use({
	position = at(34068, 31418, 11),
	run = function(use)
		world.effect(use.player:position(), "teleport")
		use.player:teleport(FROM_THE_ARENA)
	end,
})

local IDOL = 40578
on.use({
	type = IDOL,
	run = function(use)
		local player = use.player
		if player:has_outfit("Ancient Aucar") then
			player:refuse("You have already obtained this outfit!")
		elseif use.item:remove(1) then
			player:give_outfit("Ancient Aucar")
			player:message("You have received the ancient aucar outfit!")
			world.effect(player:position(), "green magic")
		end
	end,
})
