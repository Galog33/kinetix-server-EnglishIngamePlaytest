-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Lightbearer: from the server save of November 11 to that of November 15
-- ten basins have to stay lit. Each burns for three hours after the last torch,
-- and a single one that goes out ends it. Each player lights each of them once,
-- for some midnight shards, and calls the creatures of darkness. A world that
-- did it has more shared experience and more leech until the end of November;
-- on the first day the Spirits of Light heal in the cities. The sources are the
-- news of tibia.com and the fansites.
-- ASSUMED(15.40): the chance of the celestial torch, how many spirits and
-- creatures come, that the prizes ask for the success of the world, and that
-- Lucius leads to their hall (officially a wagon of Kazordoon).
local lightbearer, gathering = include("events/lightbearer"), include("events/gathering")
local cities = include("events/cities")
local rules = system("events/parties").the_lightbearer
local quest, at = lightbearer.quest, world.position

local LIT, OUT, BURNS = 8524, 2114, 3 * 60 * 60 -- seconds
local SHARDS, CREATURES = { 1, 3 }, 5
local LOOK_EVERY = 30

--------------------------------------------------------------- the ten basins

local function burns_until(index)
	return quest:get("basin." .. index)
end

local function show(type)
	local other = type == LIT and OUT or LIT
	for _, basin in ipairs(lightbearer.basins) do
		local tile = world.tile(basin.at)
		local there = tile and tile:item(other)
		if there then
			there:become(type)
		elseif tile and not tile:item(type) then
			world.create(type, 1, basin.at)
		end
	end
end

quest:on_open(function(_, is_new, seen)
	local now = time()
	if is_new then
		quest:set("failed", 0)
	end
	for index in ipairs(lightbearer.basins) do
		-- The flames wait while the server is off.
		quest:set("basin." .. index, is_new and now + BURNS or burns_until(index) + now - seen)
	end
	gathering.visitor("Lucius", lightbearer.LUCIUS_AT)
	show(lightbearer.has_failed() and OUT or LIT)
end)

local function look()
	for index, basin in ipairs(lightbearer.basins) do
		if burns_until(index) <= time() then
			quest:set("failed", 1)
			show(OUT)
			return gathering.announce(("The basin of %s has gone out. Darkness has won: your world has failed!"):format(basin.name))
		end
	end
end

on.use({
	type = lightbearer.TORCH,
	run = function(use)
		local player, index = use.player, nil
		for number, basin in ipairs(lightbearer.basins) do
			index = use.at == basin.at and number or index
		end
		if not index then
			return false
		end
		local basin, mark = lightbearer.basins[index], "basin." .. index
		if not quest.is_on or lightbearer.has_failed() then
			return player:message("It is too late to light this basin.")
		elseif quest:mark(player, mark) then
			return player:message(("You have already lit the basin of %s."):format(basin.name))
		end
		quest:set_mark(player, mark, true)
		quest:set(mark, time() + BURNS)
		world.effect(basin.at, "burning")
		player:hand(lightbearer.SHARD, math.random(SHARDS[1], SHARDS[2]))
		player:message(("You have lit the basin of %s. The darkness is not amused!"):format(basin.name))
		gathering.monsters(basin.monster, basin.at, CREATURES, 3)
	end,
})

------------------------------------------------------- the reward of the world

local LEECH_SLOT, LEECH_FOR, HUNDREDTHS = 8701, 60, 100
local FAVOR = "the lightbearer"
local SPIRIT, SPIRITS, SPIRITS_REACH, DAY = "Spirit of Light", 3, 20, 24 * 60 * 60

local spirits = {}

local function are_spirits_out()
	return quest:has_reward() and time() < quest:get("until") - (rules.days - 1) * DAY
end

quest:on_end(function()
	if quest:is_done() and quest:is_recent() then
		gathering.visitor("Lucius", lightbearer.LUCIUS_AT)
	end
	if quest:has_reward() then
		world.favor_parties(FAVOR, rules.party_experience)
	end
	for _, city in ipairs(are_spirits_out() and cities.all() or {}) do
		for _, spirit in ipairs(gathering.monsters(SPIRIT, city.center, SPIRITS, SPIRITS_REACH)) do
			spirits[#spirits + 1] = spirit
		end
	end
end)
quest:on_over(function() world.favor_parties(FAVOR, 0) end)

on.every(LOOK_EVERY, function()
	if quest.is_on then
		return lightbearer.has_failed() or look()
	end
	for _, player in ipairs(quest:has_reward() and world.players() or {}) do
		player:strengthen({
			slot = LEECH_SLOT, lasts = LEECH_FOR,
			plus = { life_leech = rules.life_leech * HUNDREDTHS, mana_leech = rules.mana_leech * HUNDREDTHS },
		})
	end
	if #spirits > 0 and not are_spirits_out() then
		gathering.disperse(spirits)
		spirits = {}
	end
end)

--------------------------------------------------------- the hall of the prizes

local STATUE, GOLDEN, SILVER = 9625, 9626, 9627
local BROCADE, MOON, CELESTIAL, CELESTIAL_CHANCE, CHEST_SHARDS = 8860, 9604, 49176, 1, 20
local CHESTS = { at(32446, 31843, 12), at(32434, 31845, 12), at(32448, 31852, 12), at(32436, 31853, 12) }
local INNER_CHESTS = { at(32437, 31856, 12), at(32445, 31857, 12), at(32437, 31858, 12) }
-- The mystic flame between the two rooms, from each side.
local FLAME_IN, INNER_ROOM = at(32441, 31854, 12), at(32441, 31857, 12)
local FLAME_OUT, OUTER_ROOM = at(32441, 31856, 12), at(32441, 31852, 12)

on.use({
	type = STATUE,
	run = function(use)
		local player = use.player
		if not lightbearer.may_claim(player) then
			return player:message("Only the lightbearers of this year are honoured here.")
		elseif quest:mark(player, "trophy") then
			return player:message("You have already received your trophy.")
		end
		local is_true = lightbearer.is_true_bearer(player)
		local trophy = player:give(is_true and GOLDEN or SILVER)
		if not trophy then
			return player:message("You have no room for your trophy.")
		end
		trophy[1]:set_attribute("description", ("You read: %s helped to keep the fire basins burning and is one of the lightbearers of %s."):format(
			player:name(), date("%Y", quest:get("seen"))
		))
		quest:set_mark(player, "trophy", true)
		player:achieve("Keeper of the Flame")
		player:achieve("I Did My Part")
		if is_true then
			player:achieve("True Lightbearer")
		end
		player:message("Fafnar honours you as one of the lightbearers.")
	end,
})

local function chest(places, mark, may_open, things)
	on.use({
		position = places,
		run = function(use)
			local player = use.player
			if not may_open(player) or quest:mark(player, mark) then
				return player:message("The chest is empty.")
			end
			local inside, taken = things(player)
			if not player:give_filled(BROCADE, inside) then
				return player:message("You have found a brocade backpack, but you have no room or capacity to take it.")
			end
			quest:set_mark(player, mark, true)
			if taken then
				taken()
			end
			player:message("You have found a brocade backpack.")
		end,
	})
end

local function may_enter(player)
	return lightbearer.may_claim(player) and lightbearer.is_true_bearer(player)
end

chest(CHESTS, "chest", lightbearer.may_claim, function() return { { lightbearer.SHARD, CHEST_SHARDS } } end)
chest(INNER_CHESTS, "inner_chest", may_enter, function(player)
	local inside, is_first = {}, quest:total(player, "moon") == 0 -- once in a life
	if is_first then
		inside[1] = { MOON, 1 }
	end
	if math.random() * 100 < CELESTIAL_CHANCE then
		inside[#inside + 1] = { CELESTIAL, 1 }
	end
	return inside, is_first and function() quest:set_total(player, "moon", 1) end
end)

local function flame(place, to, may_pass)
	on.step_in({
		position = place,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			elseif not may_pass(player) then
				player:teleport(step.from)
				return player:message("Only those who have lit all ten basins may pass.")
			end
			player:teleport(to)
			world.effect(to, "teleport")
		end,
	})
end
flame(FLAME_IN, INNER_ROOM, may_enter)
flame(FLAME_OUT, OUTER_ROOM, function() return true end)
