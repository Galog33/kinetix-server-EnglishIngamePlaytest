-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Ice Islands.
local tools, quests, passages = include("tools/common"), include("tools/quests"), include("quests/passages")
local at = world.position

local ICE_ISLANDS = "U8_0.TheIceIslands."
local QUESTLINE = ICE_ISLANDS .. "Questline"

------------------------------------------------------------- breaking the ice

local POFF, TELEPORT = 3, 11
local CRACK, BROKEN, BROKEN_FOR = 7185, 7186, 5 * 60
local PICKED, MISSION = ICE_ISLANDS .. "PickAmount", ICE_ISLANDS .. "Mission02"
-- Which of the three the player broke, one bit for each.
local WHICH = "quests.ice_islands.cracks"
local chakoyas = { "Chakoya Toolshaper", "Chakoya Tribewarden", "Chakoya Windcaller" }

local cracks = {
	{
		at = at(32399, 31051, 7),
		guards = { { 32397, 31048 }, { 32399, 31048 } },
	},
	{
		at = at(32394, 31062, 7),
		guards = { { 32388, 31059 }, { 32390, 31062 }, { 32389, 31062 }, { 32387, 31064 } },
	},
	{
		at = at(32393, 31072, 7),
		guards = {
			{ 32391, 31071 }, { 32390, 31069 }, { 32389, 31069 },
			{ 32388, 31074 }, { 32386, 31073 }, { 32387, 31072 },
		},
	},
}

for number, crack in ipairs(cracks) do
	local bit_of_it = 2 ^ (number - 1)
	quests.want("pick", {
		position = crack.at,
		run = function(use, _, tile)
			local player, ice = use.player, tile:item(CRACK)
			local which, picked = player:data(WHICH) or 0, player:quest(PICKED)
			if not ice or player:quest(QUESTLINE) ~= 3 or player:quest(MISSION) < 1 then
				return false
			elseif picked >= 3 or bit.band(which, bit_of_it) ~= 0 then
				return false
			end
			if not tools.change_for(BROKEN_FOR, ice, BROKEN) then
				return false
			end
			world.effect(crack.at, POFF)
			picked = picked + 1
			player:set_data(WHICH, bit.bor(which, bit_of_it))
			player:set_quest(PICKED, picked)
			player:set_quest(MISSION, picked + 1)
			if picked == 3 then
				player:set_quest(QUESTLINE, 4)
			end
			for _, guard in ipairs(crack.guards) do
				local at = world.position(guard[1], guard[2], crack.at.z)
				world.monster(chakoyas[math.random(#chakoyas)], at)
				world.effect(at, TELEPORT)
			end
		end,
	})
end

------------------------------------------------------------- curing the dogs

local RED, GREEN, BLUE = 14, 15, 13
-- ASSUMED(15.40): the rest between two ingredients and the time of the day
-- some want, both told by players of the official game.
local READY_AT, REST = "quests.ice_islands.gather_at", 5 * 60
local DAY, NIGHT = 6, 18

local ingredients = {
	{
		tool = "spoon", type = 3920, gives = 7251, taken = "SporesMushroom", effect = RED,
		text = "You retrieve spores from a mushroom.",
	},
	{
		tool = "spoon", type = 390, gives = 7247, taken = "SulphurLava", effect = RED,
		text = "You retrieve a fine sulphur from a lava hole.",
	},
	{
		tool = "kitchen_knife", type = 7261, gives = 7248, taken = "FrostbiteHerb", effect = BLUE,
		text = "You cut a leaf from a frostbite herb.", at_night = true,
	},
	{
		tool = "kitchen_knife", type = 3647, gives = 7245, taken = "FlowerCactus", effect = GREEN,
		text = "You cut a flower from a cactus.", leaves = 3646,
	},
	{
		tool = "kitchen_knife", type = 3753, gives = 7249, taken = "FlowerBush", effect = GREEN,
		text = "You cut a flower from a bush.", leaves = 3750, at_night = false,
	},
}

for _, it in ipairs(ingredients) do
	local taken = ICE_ISLANDS .. it.taken
	quests.want(it.tool, {
		type = it.type,
		run = function(use, target, tile)
			local player = use.player
			if player:quest(QUESTLINE) < 21 or player:quest(taken) >= 1 then
				return false
			end
			local hour = world.clock()
			local is_night = hour < DAY or hour >= NIGHT
			if (it.at_night ~= nil and it.at_night ~= is_night) or (player:data(READY_AT) or 0) > time() then
				player:message("You might try again later.")
				return
			end
			player:hand(it.gives)
			player:set_quest(taken, 1)
			player:set_data(READY_AT, time() + REST)
			if it.leaves then
				tools.change_for(60, target, it.leaves)
			end
			world.effect(tile.position, it.effect)
			player:say(it.text)
		end,
	})
end

-- Hot water for the cure, straight from a geyser.
local EMPTY, HOT_WATER, GEYSER = 7286, 7246, 7106

local function is(target, kind)
	return target ~= nil and target:is_item() and target:type() == kind
end

on.use({
	type = EMPTY,
	run = function(use)
		local player = use.player
		if not is(use.target, GEYSER) or player:quest(QUESTLINE) < 21 or not use.item:become(HOT_WATER) then
			return false
		end
		world.effect(use.at, "blue magic")
		player:say("You take some hot water from the geyser.")
	end,
})

------------------------------------------------------- ecological terrorism

local JUG, ANTS, ANTHILL, MAST, mast = 7243, 7244, 1079, 4940, at(32360, 31365, 7)

on.use({
	type = JUG,
	run = function(use)
		local player = use.player
		if not is(use.target, ANTHILL) or player:quest(QUESTLINE) ~= 6 or not use.item:become(ANTS) then
			return false
		end
		world.effect(use.at, "groundshaker")
		player:set_quest(ICE_ISLANDS .. "Mission03", 2)
		player:say("You fill the jug with ants.")
	end,
})

on.use({
	type = ANTS,
	run = function(use)
		local player = use.player
		if use.at ~= mast or not is(use.target, MAST) or player:quest(QUESTLINE) ~= 6 or not use.item:remove(1) then
			return false
		end
		world.effect(mast, "hit area")
		player:set_quest(QUESTLINE, 7)
		player:set_quest(ICE_ISLANDS .. "Mission03", 3)
		player:say("You released ants on the hill.")
	end,
})

------------------------------------------------------------ artful sabotage

local PAINT, SEAL, PAINTED, DRIES_FOR = 7253, 7178, 7252, 30
local PAINTED_SO_FAR, ALL_OF_THEM = ICE_ISLANDS .. "PaintSeal", 3

on.use({
	type = PAINT,
	run = function(use)
		local player, seal, place = use.player, use.target, use.at
		if not is(seal, SEAL) or player:quest(QUESTLINE) ~= 8 then
			return false
		end
		if not tools.change_for(DRIES_FOR, seal, PAINTED) then
			return false
		end
		world.effect(place, "green rings")
		after(DRIES_FOR * 1000, function()
			world.effect(place, "green magic")
		end)
		player:say("You painted a baby seal.")
		local painted = player:quest(PAINTED_SO_FAR) + 1
		player:set_quest(PAINTED_SO_FAR, painted)
		if painted < ALL_OF_THEM then
			return
		end
		use.item:remove(1)
		player:set_quest(QUESTLINE, 9)
		player:set_quest(ICE_ISLANDS .. "Mission04", 2)
		if player:quest("U7_8.TheShatteredIsles.TortoiseEggNargorDoor") >= 2 then
			player:achieve("Animal Activist")
		end
	end,
})

------------------------------------------------------------------ the sleds

-- A ham for the dogs, once they know who asks.
local HAM = 3582

for _, sled in ipairs({
	{ at(32367, 31058, 7), to = at(32407, 31067, 7), mission = "Mission06", from = 8 },
	{ at(32409, 31066, 7), to = at(32365, 31059, 7), mission = "Mission06", from = 8 },
	{ at(32303, 31081, 7), to = at(32329, 31045, 7), mission = "Mission03", from = 3 },
	{ at(32327, 31045, 7), to = at(32301, 31080, 7), mission = "Mission03", from = 3 },
}) do
	passages.open({
		position = sled[1],
		to = sled.to,
		may = function(player)
			return player:quest(ICE_ISLANDS .. sled.mission) >= sled.from
				and player:carries(HAM) >= 1
				and player:take(HAM, 1)
		end,
	})
end

-- Iskan and Sven ask who kills the huskies for the price of each.
local KILLED = ICE_ISLANDS .. "HuskyKill"

include("quests/hunts").each({
	monster = "Husky",
	run = function(player)
		player:set_quest(KILLED, player:quest(KILLED) + 1)
	end,
})

------------------------------------------------------ the secret of Helheim

on.step_in({
	position = at(32455, 31166, 12),
	run = function(step)
		local player, altar = step.creature, step.position
		if not player:is_player() or player:quest(QUESTLINE) ~= 30 then
			return
		end
		player:set_quest(ICE_ISLANDS .. "Mission07", 3)
		player:set_quest(QUESTLINE, 31)
		player:say("You discovered the necromantic altar and should report about it.")
		world.effect(altar, "red magic")
		for x = -1, 1 do
			for y = -1, 1 do
				if x ~= 0 or y ~= 0 then
					world.effect(altar:offset(x, y), "death area")
				end
			end
		end
		world.effect(altar:offset(0, -1), "yalahari ghost")
	end,
})

------------------------------------------------- Formorgar Mines: retaliation

local FROST_CHARM, OBELISK, MARKED = 7289, 1841, 5

on.use({
	type = FROST_CHARM,
	run = function(use)
		local player = use.player
		if not is(use.target, OBELISK) or player:quest(QUESTLINE) ~= 39 then
			return false
		end
		for name, obelisk in pairs({
			Obelisk01 = at(32138, 31113, 14),
			Obelisk02 = at(32119, 30992, 14),
			Obelisk03 = at(32180, 31069, 14),
			Obelisk04 = at(32210, 31027, 14),
		}) do
			if use.at == obelisk and player:quest(ICE_ISLANDS .. name) < MARKED then
				player:set_quest(ICE_ISLANDS .. name, MARKED)
				player:set_quest(ICE_ISLANDS .. "Mission12", player:quest(ICE_ISLANDS .. "Mission12") + 1)
				world.effect(obelisk, "blue fireworks")
				player:say("You mark an obelisk with the frost charm.")
				return
			end
		end
		return false
	end,
})

-------------------------------------------------------------------- Yakchal

-- Who wakes her up, once a day, wakes the whole hall up.
local STARLIGHT, SARCOPHAGUS, sarcophagus = 3249, 7362, at(32205, 31002, 14)
local AWAKENED, ONCE_EVERY, BREAKS = "quests.ice_islands.yakchal", 24 * 60 * 60, 50
local hall = { west = 32193, north = 30985, east = 32215, south = 31014 }
-- One wave every ten seconds; places without room for a monster stay empty.
local waves = { { "Ice Golem", 35 }, { "Ice Witch", 23 }, { "Crystal Spider", 18 }, { "Frost Dragon", 14 } }

on.use({
	type = STARLIGHT,
	run = function(use)
		local player = use.player
		if use.at ~= sarcophagus or not is(use.target, SARCOPHAGUS) then
			return false
		elseif (world.data(AWAKENED) or 0) > time() then
			player:say("Yakchal has already been awakened today. You should try again tomorrow.")
			return
		end
		world.set_data(AWAKENED, time() + ONCE_EVERY)
		if math.random(100) <= BREAKS then
			use.item:remove(1)
			player:say("The frozen starlight shattered, but you have awoken the icewitch Yakchal from her slumber! She seems not amused...")
		else
			player:say("You have awoken the icewitch Yakchal from her slumber! She seems not amused...")
		end
		world.monster("Yakchal", sarcophagus)
		world.effect(sarcophagus, "teleport")
		for number, wave in ipairs(waves) do
			after((number - 1) * 10 * 1000, function()
				for _ = 1, wave[2] do
					local place = at(math.random(hall.west, hall.east), math.random(hall.north, hall.south), 14)
					local tile = world.tile(place)
					if tile and tile:is_free() and world.monster(wave[1], place) then
						world.effect(place, "teleport")
					end
				end
			end)
		end
	end,
})
