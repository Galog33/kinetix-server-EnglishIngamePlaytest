-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Hidden Threats: the forged key of the corym works and the nest of the cave
-- spider.
local hunts, passages, quests = include("quests/hunts"), include("quests/passages"), include("tools/quests")
local at = world.position

local THREATS = "U11_50.HiddenThreats."
local QUESTLINE = THREATS .. "QuestLine"

------------------------------------------------------------------- the key

-- Two fragments glow in the lava, become one key, and take shape on an anvil
-- and in cold water.
local LAVA, ANVIL, WATER = { [7821] = true, [7822] = true, [7823] = true, [7824] = true }, 3458, 10113
local GLOWING_ONE, GLOWING_OTHER, JOINED, SHAPED, KEY = 27265, 27266, 27267, 27268, 27269
local glows = { [27263] = GLOWING_OTHER, [27264] = GLOWING_ONE }

local function forge(types, run)
	on.use({
		type = types,
		run = function(use)
			local target = use.target
			return target ~= nil and target:is_item() and run(use, target, use.item:type()) or false
		end,
	})
end

forge({ 27263, 27264 }, function(use, lava, fragment)
	return LAVA[lava:type()] and use.item:become(glows[fragment])
end)

forge({ GLOWING_ONE, GLOWING_OTHER }, function(use, other, fragment)
	local wanted = fragment == GLOWING_ONE and GLOWING_OTHER or GLOWING_ONE
	return other:type() == wanted and use.item:remove(1) and other:become(JOINED)
end)

forge({ JOINED }, function(use, anvil)
	if anvil:type() ~= ANVIL then
		return false
	end
	world.effect(use.at, "blocked hit")
	return use.item:become(SHAPED)
end)

forge({ SHAPED }, function(use, water)
	if water:type() ~= WATER then
		return false
	end
	world.effect(use.at, "poff")
	return use.item:become(KEY)
end)

local doors = {
	{ at(33025, 32008, 12), THREATS .. "CorymWorksDoor01" },
	{ at(33045, 32007, 12), THREATS .. "CorymWorksDoor02" },
	{ at(33001, 32047, 12), THREATS .. "CorymWorksDoor03" },
}

forge({ KEY }, function(use)
	for _, door in ipairs(doors) do
		if use.at == door[1] and not use.player:has_begun(door[2]) then
			use.player:set_quest(door[2], 1)
			use.player:message("The forged key unlocks the door.")
			return true
		end
	end
	return false
end)

-- Leaving the chests with both fragments.
on.step_out({
	position = {
		at(33079, 32014, 13), at(33079, 32015, 13), at(33080, 32015, 13), at(33032, 32050, 13), at(33032, 32051, 13),
	},
	run = function(step)
		local player = step.creature
		local has_both = player:is_player()
			and player:quest(THREATS .. "Rewards.keyFragment01") == 1
			and player:quest(THREATS .. "Rewards.keyFragment02") == 1
		if has_both and player:quest(QUESTLINE) == 2 then
			player:set_quest(QUESTLINE, 3)
		end
	end,
})

------------------------------------------------------------------ the spider

local SPIDER, TARANTULA, TIME_INSIDE = "Cave Spider", "Tarantula", 5 * 60
local RESCUE, READY, DONE = THREATS .. "CorymRescueMission", 9, 10
local nest = world.region({ areas = { { 33011, 32097, 33051, 32117, 12 } } })
local outside = at(33056, 32004, 11)
local visit = 0 -- each one counts its own time

hunts.advance({ monster = SPIDER, within = nest, quest = RESCUE, from = READY, to = DONE, party = true })

passages.open({
	position = at(33040, 32081, 12),
	to = function(player)
		if player:quest(RESCUE) ~= READY or #nest:players() > 0 then
			return outside
		end
		nest:remove_monsters()
		world.monster(SPIDER, at(33034, 32107, 12))
		for _, y in ipairs({ 32103, 32107, 32111 }) do
			world.monster(TARANTULA, at(33029, y, 12))
		end
		visit = visit + 1
		local this = visit
		after(TIME_INSIDE * 1000, function()
			if visit ~= this then
				return
			end
			nest:remove_monsters()
			for _, left in ipairs(nest:players()) do
				left:teleport(outside)
				world.effect(outside, "teleport")
			end
		end)
		return at(33023, 32106, 12)
	end,
})

passages.open({ position = at(33039, 32103, 12), to = outside })

-- The fragments of the key are smoothed with a metal file.
local POLISHED = { [27261] = 27264, [27262] = 27263 }

quests.want("metal file", {
	type = { 27261, 27262 }, carried = true,
	run = function(use, fragment)
		if fragment:become(POLISHED[fragment:type()]) then
			world.effect(use.player:position(), "green magic")
		end
	end,
})
