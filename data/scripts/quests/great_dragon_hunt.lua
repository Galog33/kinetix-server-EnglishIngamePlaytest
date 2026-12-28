-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Great Dragon Hunt: dragons of the lair between Darashia and the pits,
-- and a pick of their hoard for every fifty of them.
local findings, hunts = include("quests/findings"), include("quests/hunts")
local at = world.position

local HUNT = "U10_80.TheGreatDragonHunt."
local COUNTER = HUNT .. "DragonCounter"
local ENOUGH, HOARDER = 50, 10

local lair = world.region({
	areas = {
		{ 33061, 32646, 33081, 32665, 6 },
		{ 33027, 32634, 33081, 32658, 7 },
		{ 32983, 32616, 33026, 32631, 7 },
		{ 33007, 32612, 33020, 32623, 6 },
		{ 32987, 32621, 33043, 32661, 6 },
		{ 33002, 32614, 33023, 32642, 5 },
		{ 32993, 32632, 33042, 32688, 7 },
	},
})

hunts.each({
	monster = { "Dragon", "Dragon Lord" },
	within = lair,
	party = true,
	run = function(player)
		player:set_quest(COUNTER, player:quest(COUNTER) + 1)
	end,
})

findings.add({
	position = { at(32991, 32642, 8), at(33007, 32607, 8) },
	quest = HUNT .. "WarriorSkeleton",
	gives = { { 5882, 1 } },
	found = "You have discovered a deceased warrior's skeleton. It seems he tried to hunt the dragons around here - and failed.",
	empty = "The dead explorer is empty.",
	taken = function(player)
		if player:quest("U9_80.AdventurersGuild.QuestLine") < 1 then
			player:set_quest("U9_80.AdventurersGuild.QuestLine", 1)
		end
		player:set_quest(COUNTER, 0)
	end,
})

local treasures = {
	{ "platinum coins", { { 3035, 5 } } },
	{ "some gems", { { 3029, 1 }, { 3032, 1 }, { 3030, 1 } } },
	{ "a life ring", { { 3089, 1 } } },
	{ "a red gem", { { 3039, 1 } } },
	{ "some mana potions", { { 237, 10 } } },
	{ "some health potions", { { 236, 8 } } },
}

on.use({
	action_id = 50808,
	run = function(use)
		local player = use.player
		if player:quest(COUNTER) < ENOUGH then
			player:message(
				"You try to pick a treasure, but you hear further dragons approaching. "
					.. "You should kill some more before picking out something."
			)
			return
		end
		local treasure = treasures[math.random(#treasures)]
		findings.take(player, {
			gives = treasure[2],
			found = ("It is impossible to take along all of the treasures here. But you pick out %s."):format(treasure[1]),
			taken = function()
				local times = player:quest(HUNT .. "Achievement") + 1
				player:set_quest(COUNTER, 0)
				player:set_quest(HUNT .. "Achievement", times)
				if times == HOARDER then
					player:achieve("Hoard of the Dragon")
				end
			end,
		})
	end,
})
