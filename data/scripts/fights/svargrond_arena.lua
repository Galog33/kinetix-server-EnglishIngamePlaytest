-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The barbarian arena of Svargrond: ten pits, one fighter in each and ten
-- minutes for it. Who wins the last one may take the rewards of its difficulty.
local arena, places = include("quests/svargrond_arena"), include("quests/places")
local at = world.position
local MINUTE = 60

-- 1 to 10 is the pit that may be entered, 11 is a victory in all of them and 0
-- nothing. It is used up by going in, so who dies or leaves loses the fee.
local PIT = arena.QUEST .. "PitDoor"
local FIGHTS_FOR = 10 * MINUTE
local OUTSIDE, WINNERS = at(32251, 31098, 6), at(32222, 31080, 6)
local PILLAR, PORTAL, TIMER, COWARD = 1841, 5022, 21464, "Chicken"

-- Where each pit is, seen from the first one.
local pits = {}
for number, off in ipairs({
	{ 0, 0 }, { -14, 0 }, { -28, 0 }, { -42, 0 }, { -35, -14 }, { -21, -14 }, { -7, -14 }, { -14, -28 },
	{ -28, -28 }, { -21, -42 },
}) do
	local x, y = 32210 + off[1], 31098 + off[2]
	-- All of the last one is a tile further south.
	local south = number == 10 and 1 or 0
	pits[number] = {
		center = at(x, y + south, 7), pillar = at(x - 6, y + south, 7), fighter = at(x, y + 2 + south, 7),
		corner = at(x - 5, y - 4, 7),
		region = world.region({ areas = { { x - 5, y - 4, x + 4, y + 5 + south, 7 } } }),
	}
end

local function occupant(pit, but)
	for _, other in ipairs(pit.region:players()) do
		if other ~= but then
			return other
		end
	end
end

local function stop(pit)
	if pit.timer then
		cancel(pit.timer)
		pit.timer = nil
	end
	places.take(TIMER, pit.corner)
	pit.monster = nil
end

-- What the last one left there goes away, their corpse too.
local function clean(pit)
	stop(pit)
	pit.region:remove_monsters()
	for _, place in ipairs(pit.region:tiles()) do
		for _, item in ipairs(world.tile(place):items()) do
			if kind(item:type(), "movable") then
				item:remove()
			end
		end
	end
	places.take(PORTAL, pit.pillar)
	places.put(PILLAR, pit.pillar)
end

local function throw_out(player)
	player:set_quest(PIT, 0)
	player:teleport(OUTSIDE)
	world.effect(OUTSIDE, "teleport")
end

local function won(pit, number, player)
	pit.monster = nil
	places.take(PILLAR, pit.pillar)
	places.put(PORTAL, pit.pillar)
	world.effect(pit.pillar, "blue magic")
	player:set_quest(PIT, number + 1)
	player:say("Victory! Head through the new teleporter into the next room.")
end

local function fight(player, number, from)
	local pit, level = pits[number], arena.level_of(player)
	local other = occupant(pit, player)
	if other then
		player:message(other:name() .. " is currently in the next arena pit. Please wait until the fight is over.")
		player:teleport(from)
		return
	end
	clean(pit)
	player:set_quest(PIT, 0)
	player:teleport(pit.center)
	world.effect(pit.center, "red magic")
	player:say("FIGHT!")
	places.put(TIMER, pit.corner)
	pit.monster = world.monster(level.fighters[number], pit.fighter)
	if pit.monster then
		pit.monster:when("death", function()
			if player:exists() and pit.region:contains(player:position()) then
				won(pit, number, player)
			end
		end)
	end
	pit.timer = after(FIGHTS_FOR * 1000, function()
		stop(pit)
		if player:exists() and pit.region:contains(player:position()) then
			throw_out(player)
			player:message("Your time ran out!")
		end
	end)
end

local function reward(player)
	local level = arena.level_of(player)
	local QUEST = arena.QUEST
	player:teleport(WINNERS)
	world.effect(WINNERS, level.fireworks)
	player:set_quest(PIT, 0)
	player:set_quest(QUEST .. level.quest .. "Door", 1)
	player:set_quest(QUEST .. "QuestLog" .. level.quest, 2)
	player:set_quest(QUEST .. "Arena", math.max(player:quest(QUEST .. "Arena"), 1) + 1)
	player:achieve(level.achievement)
	player:say(level.welcome)
	player:message(("Congratulations! You completed the %s arena, you should take your reward now."):format(level.quest))
end

on.step_in({
	action_id = 25100,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		elseif player:quest(PIT) ~= 1 or not arena.level_of(player) then
			player:message("You cannot enter without Halvar's permission.")
			player:teleport(step.from)
			return
		end
		fight(player, 1, step.from)
	end,
})

for number, pit in ipairs(pits) do
	on.step_in({
		position = pit.pillar,
		run = function(step)
			local player = step.creature
			if not player:is_player() or player:quest(PIT) ~= number + 1 then
				return
			end
			if number == #pits then
				stop(pit)
				reward(player)
			else
				fight(player, number + 1, step.from)
			end
		end,
	})
	pit.region:on_leave(function()
		if #pit.region:players() == 0 then
			stop(pit)
		end
	end)
end

on.step_in({
	action_id = 25300,
	run = function(step)
		local player = step.creature
		if player:is_player() then
			throw_out(player)
			player:disguise(COWARD, 2 * MINUTE)
			player:say("Coward!")
		end
	end,
})

-- Who left the game in a pit is not in a fight any more.
on.login(function(player)
	for _, pit in ipairs(pits) do
		if pit.region:contains(player:position()) then
			throw_out(player)
		end
	end
end)

---------------------------------------------------------------- the trophies

for _, level in ipairs(arena.levels) do
	on.step_in({
		position = level.stands,
		run = function(step)
			local player, quest = step.creature, arena.QUEST .. "Trophy" .. level.quest
			if not player:is_player() or player:quest(arena.QUEST .. level.quest .. "Door") < 1 or player:quest(quest) > 0 then
				return
			end
			local trophy = world.create(level.trophy, 1, level.stands:offset(0, -1, 0))
			if trophy then
				trophy:set_attribute("description",
					("It is given to the courageous victor of the barbarian arena in %s difficulty. Awarded to %s."):format(level.quest:lower(), player:name()))
				player:set_quest(quest, 1)
				world.effect(level.stands, "red magic")
			end
		end,
	})
end
