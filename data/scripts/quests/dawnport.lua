-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Dawnport.
local quests, findings, hunts, passages = include("tools/quests"), include("quests/findings"), include("quests/hunts"), include("quests/passages")
local at = world.position
local DAWNPORT = "U10_55.Dawnport."

local POFF, TELEPORT = 3, 11
local AMULET, SHELLS, WORMS = 21379, 21395, 3492
local LOST_AMULET, DIGS = "U10_55.Dawnport.TheLostAmulet", "quests.dawnport.digs"

-- The amulet Mr Morris lost lies on the beach.
-- ASSUMED(15.40): that the third time finds it, as told by players.
quests.want("shovel", {
	position = at(32099, 31933, 7),
	run = function(use, _, tile)
		local player = use.player
		if player:quest(LOST_AMULET) ~= 1 then
			return false
		end
		local digs = (player:data(DIGS) or 0) + 1
		if digs >= 3 then
			player:hand(AMULET)
			player:set_quest(LOST_AMULET, 2)
			player:set_data(DIGS, nil)
			player:message("You have found an ancient amulet. Strange engravings cover it. Maybe Morris can make them out.")
		else
			player:set_data(DIGS, digs)
			if digs == 1 then
				player:hand(SHELLS)
				player:message("You dig up sand and sea shells.")
			else
				player:hand(WORMS, math.random(10))
				player:message("You dig up some worms. But you are confident that you'll find the amulet here, somewhere.")
			end
		end
		world.effect(tile.position, POFF)
	end,
})

-- Cracks to the cave below.
quests.want("pick", {
	position = at(32099, 31930, 7),
	run = function(use, _, tile)
		if not tile:item(6298) then
			return false
		end
		local below = tile.position:offset(0, 0, 1)
		if use.player:teleport(below) then
			world.effect(below, TELEPORT)
		end
	end,
})

-- What Mr Morris asks for in the wilderness.
on.use({
	position = at(32028, 31882, 7),
	run = function(use)
		local player = use.player
		if player:quest(DAWNPORT .. "TheRareHerb") ~= 1 then
			return false
		end
		player:message("You harvested some of the herb's flower buds. Bring them to Morris for a reward.")
		player:set_quest(DAWNPORT .. "TheRareHerb", 2)
	end,
})

-- He pays for twenty of each. It begins with the first that falls, if he was
-- not asked before.
local ENOUGH = 20
for monster, names in pairs({
	["Muglex Clan Footman"] = { "MorrisGoblin", "MorrisGoblinCount" },
	["Minotaur Bruiser"] = { "MorrisMinos", "MorrisMinosCount" },
	["Mountain Troll"] = { "MorriskTroll", "MorrisTrollCount" },
}) do
	local task, count = DAWNPORT .. names[1], DAWNPORT .. names[2]
	hunts.each({
		monster = monster, party = true,
		run = function(player)
			if player:quest(task) < 1 then
				player:set_quest(task, 1)
				player:set_quest(count, 0)
			end
			if player:quest(task) == 1 and player:quest(count) < ENOUGH then
				player:set_quest(count, player:quest(count) + 1)
			end
		end,
	})
end

----------------------------------------------------- the sanctuary of the snake

local EGGS, OFFERED = 21469, "U10_55.SanctuaryOfTheLizardGod.LizardGodTeleport"
local FLAMES = { at(32110, 31933, 8), at(32113, 31933, 8) }

quests.use_on(EGGS, {
	position = { at(32111, 31933, 8), at(32112, 31933, 8) },
	run = function(use, _, tile)
		local player = use.player
		if player:quest(OFFERED) == 1 then
			player:say("You have already discovered this teleport.", tile.position, player)
		elseif use.item:remove(1) then
			player:set_quest(OFFERED, 1)
			player:say("The lizard god accepts your offer! You may enter the sanctuary!", tile.position, player)
			world.effect(tile.position, "death area")
			for _, place in ipairs(FLAMES) do
				world.effect(place, "fire area")
			end
		end
	end,
})

passages.open({
	position = at(32112, 31936, 8), to = at(32124, 31938, 8),
	may = function(player)
		return player:quest(OFFERED) == 1, "Offer the lives of the yet unborn to the lizard god if you want to enter the sanctuary."
	end,
})

-------------------------------------------------- the chests of the vocations

local BAG, STONE, PARCHMENT = 2854, 16277, 2819
local LETTER = [[
Brave adventurer,

the Adventurers' Guild bids you welcome as a new hero of the land.

Take this adventurer's stone and use it in any city temple to instantly travel to our guild hall. If you should ever lose your adventurer's stone, you can replace it by talking to a priest in the temple.
I hope you will be visiting us soon.

Kind regards,
Rotem, Head of the Adventurers' Guild
]]

for _, chest in ipairs({
	{ "sorcerer", at(32054, 31882, 6), { 7992, 7991, 3559, 3552, 3074, 3059 } },
	{ "druid", at(32073, 31882, 6), { 7992, 7991, 3559, 3552, 3066, 3059 } },
	{ "paladin", at(32059, 31882, 6), { 3355, 3571, 8095, 3552, 3350, 3277, 35562, { 3447, 100 } } },
	{ "knight", at(32068, 31882, 6), { 3375, 3359, 3372, 3552, 7774, 17824, 7773, 3409 } },
}) do
	local gives = { { STONE, 1 }, { PARCHMENT, 1 } }
	for _, thing in ipairs(chest[3]) do
		gives[#gives + 1] = type(thing) == "table" and thing or { thing, 1 }
	end
	findings.add({
		position = chest[2], quest = DAWNPORT .. "VocationReward", inside = BAG, gives = gives,
		found = "You have found a bag.", empty = "The chest is empty.",
		taken = function(_, bag)
			for _, item in ipairs(bag:contents()) do
				if item:type() == PARCHMENT then
					item:set_attribute("text", LETTER)
				end
			end
		end,
	})
end

-- The Dorm Key: an enormous fish that swallowed something. ASSUMED(15.40): how
-- often it bites.
local POND, WORM, ENORMOUS_FISH, BITES = 21414, 3492, 21402, 4 -- times in a hundred
local DORM_KEY = "U10_55.Dawnport.TheDormKey"

quests.want("fishing_rod", {
	type = POND,
	run = function(use)
		local player = use.player
		if player:quest(DORM_KEY) ~= 2 or player:carries(WORM) < 1 or math.random(100) > BITES then
			return false
		elseif player:exchange({ carried = { { WORM, 1 } }, gives = { { ENORMOUS_FISH, 1 } } }) then
			player:set_quest(DORM_KEY, 3)
			player:message("With a giant splash, you heave an enormous fish out of the water.")
		end
	end,
})
