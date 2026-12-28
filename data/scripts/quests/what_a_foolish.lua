-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What a Foolish Quest.
local quests = include("tools/quests")
local at = world.position

local SPARK, YELLOW_RINGS = 4, 8
local FOOL = "U8_1.WhatAFoolishQuest."
local QUESTLINE = FOOL .. "Questline"

local function is(target, kind)
	return target ~= nil and target:is_item() and target:type() == kind
end

-- Mission 1: only one flower of the temple is good enough.
local KNIFE, FLOWER = 3469, 102
local thickest = at(32349, 32361, 7)

quests.want("kitchen_knife", {
	action_id = 4200,
	run = function(use, _, tile)
		if tile.position ~= thickest then
			use.player:say("This flower is too pathetic.", tile.position)
			return
		end
		-- ASSUMED(15.40): that a tool of agents survives it.
		if use.item:type() == KNIFE and not use.item:remove() then
			return false
		end
		use.player:hand(FLOWER)
		use.player:say("The stubborn flower has ruined your knife but at least you got it.", tile.position)
	end,
})

-- Mission 3: a whistle that fools who hears it.
local WHISTLE, CRATE = 117, 116

on.use({
	type = WHISTLE,
	run = function(use)
		local player, crate = use.player, use.target
		if not is(crate, CRATE) or player:quest(QUESTLINE) ~= 8 or not use.item:become(WHISTLE + 1) then
			return false
		end
		world.effect(player:position(), "green sound")
		player:say("Your innocent whistle will fool them all...")
		world.effect(use.at, "blocked hit")
	end,
})

-- Mission 5: the beard of an emperor who sleeps in another time. The watch
-- breaks on the way back from it.
local WATCH, machine, emperor = 112, at(32646, 31903, 3), at(32659, 31853, 13)
local BEARD, SHAVED = 113, FOOL .. "EmperorBeardShave"

quests.want("kitchen_knife", {
	type = 114,
	run = function(use)
		local player = use.player
		if player:quest(SHAVED) >= 1 then
			player:say("God shave the emperor. Some fool already did it.")
			return
		elseif player:quest(QUESTLINE) ~= 11 then
			return false
		end
		player:set_quest(SHAVED, 1)
		player:hand(BEARD)
		player:say("This is probably the most foolish thing you've ever done!")
		world.monster("Dwarf Guard", at(32656, 31853, 13))
	end,
})

on.use({
	type = WATCH,
	run = function(use)
		local player, here = use.player, use.player:position()
		if player:quest(QUESTLINE) ~= 11 or (here ~= machine and here ~= emperor) then
			return false
		end
		if here == emperor and player:quest(SHAVED) >= 1 then
			use.item:remove(1)
		end
		player:teleport(here == machine and emperor or machine)
		world.effect(player:position(), "teleport")
		player:say("You are travelling in time")
	end,
})

-- Mission 6: a whoopee cushion for a throne.
local CUSHION, throne, SAT = 121, at(32312, 31754, 7), FOOL .. "WhoopeeCushion"

on.use({
	type = CUSHION,
	run = function(use)
		local player = use.player
		if use.at ~= throne or player:quest(QUESTLINE) ~= 17 or player:quest(SAT) == 1 or not use.item:remove(1) then
			return false
		end
		player:set_quest(SAT, 1)
		player:say("*chuckles maniacally*")
		world.effect(player:position(), "poff")
		player:say("Woooosh!", throne)
	end,
})

-- Mission 7: a surprise for the cat of the queen.
local BASKET, TOY_MOUSE, SURPRISED, LEAVES_AFTER = 122, 123, FOOL .. "CatBasket", 10
local lair, NEAR = at(32314, 31746, 9), 10

on.use({
	type = BASKET,
	run = function(use)
		local player, here = use.player, use.player:position()
		if player:quest(QUESTLINE) ~= 19 or player:quest(SURPRISED) == 1 then
			return false
		elseif here.z ~= lair.z or here:distance(lair) > NEAR then
			player:message("The cat of the queen is not here.")
			return
		end
		player:set_quest(SURPRISED, 1)
		player:say("The queen's cat is not amused!")
		world.effect(here, "blood")
		player:say("Fchhhhh", lair:offset(-2, -1))
		for x = -2, 3 do
			world.effect(lair:offset(x, (x < 0 or x == 3) and -1 or 0), "poff")
		end
		world.create(TOY_MOUSE, 1, here)
		-- ASSUMED(15.40): its own looks and strength are not known.
		local cat = world.monster("Cat", here:offset(0, 1))
		if cat then
			after(LEAVES_AFTER * 1000, function()
				if cat:exists() then
					cat:vanish()
				end
			end)
		end
	end,
})

-- Mission 8: what exploding cigars are made of. The Ice Islands want sulphur
-- from the same holes, of another kind.
local parts = {
	{ "kitchen_knife", 3744, step = 22, gives = 3129, taken = FOOL .. "SpecialLeaves", effect = SPARK },
	{ "spoon", 390, step = 21, gives = 124, taken = FOOL .. "InflammableSulphur", effect = YELLOW_RINGS },
}
for _, part in ipairs(parts) do
	quests.want(part[1], {
		type = part[2],
		run = function(use, _, tile)
			local player = use.player
			if player:quest(QUESTLINE) ~= part.step or player:quest(part.taken) >= 1 then
				return false
			end
			player:set_quest(part.taken, 1)
			player:hand(part.gives)
			world.effect(tile.position, part.effect)
		end,
	})
end

-- Mission 9: ink that vanishes, for a contract Sam should not have offered.
-- Zero is a signed one that he did not see yet.
local INK, OFFERED, SIGNED, CONTRACT = 127, 129, 128, FOOL .. "Contract"

on.use({
	type = INK,
	run = function(use)
		local player, contract = use.player, use.target
		if not is(contract, OFFERED) or player:quest(QUESTLINE) ~= 29 or player:quest(CONTRACT) >= 1 then
			return false
		end
		if use.item:remove(1) and contract:become(SIGNED) then
			player:set_quest(CONTRACT, 0)
			player:say("You sign the contract")
			world.effect(player:position(), "blue magic")
		end
	end,
})

-- Mission 11: a cloth made old in an oven, and a mummy that scares a caliph.
local CLOTH, YELLOWED, oven, BAKED = 142, 143, at(33062, 32431, 2), FOOL .. "OldWornCloth"

on.use({
	type = CLOTH,
	run = function(use)
		local player = use.player
		if use.at ~= oven or player:quest(QUESTLINE) ~= 34 or player:quest(BAKED) == 1 then
			return false
		end
		if use.item:become(YELLOWED) then
			player:set_quest(BAKED, 1)
			player:say("Amazing! That was quite fast!")
			world.effect(oven, "blocked hit")
		end
	end,
})

local RAGS, MUMMY, SCARES_FOR = 144, 65, 10

on.use({
	type = RAGS,
	run = function(use)
		use.player:disguise_as(MUMMY, SCARES_FOR)
		use.player:say("You are now disguised as a mummy for 10 seconds. Hurry up and scare the caliph!")
	end,
})

-- Mission 3: the pies do not stand any other trip than the steamboat of
-- Kazordoon.
local STEAMBOAT = { x = 32660, y = 31957, z = 15 }
local SPOILED = 1

on.trip(function(player, _, to)
	local on_steamboat = to.x == STEAMBOAT.x and to.y == STEAMBOAT.y and to.z == STEAMBOAT.z
	if not on_steamboat and player:quest(FOOL .. "PieBoxTimer") > time() then
		player:set_quest(FOOL .. "PieBoxTimer", SPOILED)
	end
end)

-- The guards of Darashia are after them too.
local PIES, CONFISCATED, guards = 119, 3135, { at(33189, 31788, 7), at(33193, 31788, 7) }

on.step_in({
	position = { at(33190, 31787, 7), at(33191, 31787, 7), at(33192, 31787, 7) },
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		if player:quest(FOOL .. "PieBoxTimer") > time() then
			player:set_quest(FOOL .. "PieBoxTimer", SPOILED)
		end
		if player:carries(PIES) > 0 and player:take(PIES, 1) then
			player:hand(CONFISCATED)
			world.effect(player:position(), "poff")
			player:say("Stand still! These pies are confiscated!", guards[1])
			player:say("Dirty pie smuggler!", guards[2])
		end
	end,
})
