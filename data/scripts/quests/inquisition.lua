-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Inquisition, which Henricus of Thais leads: the brew of the witches, the
-- vampire lord, the haunted ruin, the demon Ungreez and the reward. The Demon
-- Forge is with the fights.
-- ASSUMED(15.40): as players tell on TibiaWiki.
local places, findings, tools = include("quests/places"), include("quests/findings"), include("tools/quests")

local at = world.position
local QUEST = "U8_2.TheInquisitionQuest."
local QUESTLINE = QUEST .. "Questline"

local function advance(player, questline, mission, step)
	player:set_quest(QUESTLINE, questline)
	player:set_quest(QUEST .. mission, step)
end

----------------------------------------------------------- the brew of the witches

tools.want("holy water", {
	position = world.between(at(32657, 31927, 1), at(32658, 31928, 1)),
	run = function(use, _, tile)
		if use.player:quest(QUESTLINE) ~= 4 or not use.item:remove(1) then
			return false
		end
		world.effect(tile.position, "fire area")
		advance(use.player, 5, "Mission02", 2)
	end,
})

---------------------------------------------------------------- the vampire lord

local COFFIN = at(32779, 31980, 9)
local COUNTERS = { at(32777, 31982, 9), at(32779, 31977, 9), at(32781, 31982, 9) }
local GARLIC_NECKLACE, RING = 3083, 7924
local COUNT, WEAKENED_COUNT = "The Count", "The Weakened Count"
local vault = world.region({ areas = { { 32773, 31973, 32790, 31987, 9 } } })

on.use({
	action_id = 2002,
	run = function(use)
		local player = use.player
		local step = player:quest(QUESTLINE)
		-- Whoever lost to him, or lost his ring, may wake him again.
		if step ~= 8 and (step ~= 9 or player:carries(RING) > 0) then
			return false
		elseif #vault:monsters(COUNT) + #vault:monsters(WEAKENED_COUNT) > 0 then
			return
		end
		advance(player, 9, "Mission03", 4)
		local necklaces = {}
		for index, counter in ipairs(COUNTERS) do
			necklaces[index] = places.find(GARLIC_NECKLACE, counter)
		end
		local weakened = necklaces[1] and necklaces[2] and necklaces[3]
		if weakened then
			for _, necklace in ipairs(necklaces) do
				necklace:remove()
			end
		end
		world.monster(weakened and WEAKENED_COUNT or COUNT, COFFIN)
	end,
})

---------------------------------------------------------------- the haunted ruin

local DOOR, CLOSED, OPEN = at(32260, 32791, 7), 7868, 7869

tools.want("holy water", {
	action_id = 2003,
	run = function(use, _, tile)
		if use.player:quest(QUESTLINE) ~= 12 or not use.item:remove(1) then
			return false
		end
		world.monster("Pirate Ghost", tile.position)
		advance(use.player, 13, "Mission04", 2)
		-- It shuts who woke the ghost in with it, for ten seconds.
		if #world.tile(DOOR):creatures() == 0 and places.change(OPEN, CLOSED, DOOR) then
			after(10 * 1000, places.change, CLOSED, OPEN, DOOR)
		end
	end,
})

------------------------------------------------------------------------ Ungreez

include("doorway").guard(1004, {
	{ at(33146, 31639, 11), function(player) return player:quest(QUESTLINE) == 18 end },
})

on.death({
	monster = "Ungreez",
	run = function(event)
		local player = event.worst
		player = player and player:exists() and (player:is_player() and player or player:master())
		if player and player:is_player() and player:quest(QUESTLINE) == 18 then
			advance(player, 19, "Mission06", 2)
		end
	end,
})

--------------------------------------------------------------------- the reward

-- ASSUMED(15.40): monks have a tenth prize, the merudri nanbando, whose chest is
-- not on the map.
local REWARD, WARNED = QUEST .. "Reward", QUEST .. "RewardRoomText"

on.step_in({
	position = world.between(at(32318, 32251, 9), at(32320, 32251, 9)),
	run = function(step)
		local player = step.creature
		if player:is_player() and player:quest(WARNED) ~= 1 then
			player:set_quest(WARNED, 1)
			player:say("You can choose exactly one of these chests. Choose wisely!")
		end
	end,
})

for chest, prize in pairs({
	[1300] = { 8062, "a robe of the underworld" },
	[1301] = { 8090, "a spellbook of dark mysteries" },
	[1302] = { 8053, "a fireborn giant armor" },
	[1303] = { 8060, "a master archer's armor" },
	[1304] = { 8023, "a royal crossbow" },
	[1305] = { 8096, "a hellforged axe" },
	[1306] = { 8100, "an obsidian truncheon" },
	[1307] = { 8102, "an emerald sword" },
	[1308] = { 8026, "a warsinger bow" },
}) do
	findings.add({
		unique_id = chest, quest = REWARD, gives = { { prize[1], 1 } },
		found = ("You have found %s."):format(prize[2]), empty = "The chest is empty.",
		taken = function(player)
			advance(player, 25, "Mission07", 5)
			player:achieve("Master of the Nexus")
		end,
	})
end
