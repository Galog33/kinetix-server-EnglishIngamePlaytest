-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Lower Roshamuul: what the Inquisition asks for. Mortar for the bridge, horns
-- blown before the wall, shrines desecrated and silencers lured to their
-- plateau. What each is worth is in `lib/quests/roshamuul.lua`.
local quests, hunts = include("tools/quests"), include("quests/hunts")
local passages, places = include("quests/passages"), include("quests/places")
local roshamuul = include("quests/roshamuul")
local at = world.position
local MINUTE = 60

-------------------------------------------------------------------- the mortar

local STONE, GRAVEL, CRUSHED, BACK_AFTER = 20135, 20133, 20134, 60

quests.want("pick", {
	type = STONE,
	run = function(use, stone, tile)
		local place = tile.position
		if math.random(100) > 50 then
			stone:become(GRAVEL)
			use.player:message("Crushing the stone produces some fine gravel.")
		else
			stone:become(CRUSHED)
			world.monster("Frazzlemaw", place)
			use.player:message("Crushing the stone yields nothing but slightly finer, yet still unusable rubber.")
		end
		after(BACK_AFTER * 1000, function()
			local here = world.tile(place)
			-- Gravel becomes a crushed stone once it is taken.
			local left = here:item(GRAVEL) or here:item(CRUSHED)
			if left then
				left:become(STONE)
			end
		end)
	end,
})

local BUCKET, OF_GRAVEL, OF_CHALK, FINE_CHALK = 2873, 20053, 20054, 28468
local MIXTURE, MORTAR, TROUGH = 20169, 20170, 20216
local CHALK, RESIDUES = 20125, 20136 -- which grows back; that is written in the items
local EMPTY, WATER = 0, 1
local FILLS_WITH = 10

-- Ten handfuls fill an empty bucket. False if there is none.
local function gather(player, what, full, handfuls)
	if player:carries(BUCKET, EMPTY) == 0 then
		player:refuse("You need an empty bucket.")
		return false
	end
	local name = "roshamuul." .. what
	local count = (player:data(name) or 0) + 1
	if count >= handfuls then
		count = 0
		if player:take(BUCKET, 1, EMPTY) then
			player:hand(full, 1)
		end
	end
	player:set_data(name, count)
	return true
end

on.use({
	type = GRAVEL,
	run = function(use)
		if gather(use.player, "gravel", OF_GRAVEL, FILLS_WITH) then
			use.item:become(CRUSHED)
			use.player:message("You gather some fine gravel.")
		end
	end,
})

local VERY_FINE = { at(33199, 31762, 4), at(33199, 31761, 4), at(33200, 31761, 4), at(33200, 31760, 4) }

on.use({
	type = CHALK,
	run = function(use)
		local full, handfuls = OF_CHALK, FILLS_WITH
		for _, place in ipairs(VERY_FINE) do
			if place == use.item:position() then
				full, handfuls = FINE_CHALK, 1
			end
		end
		if gather(use.player, full == FINE_CHALK and "fine_chalk" or "chalk", full, handfuls) then
			use.item:become(RESIDUES)
			use.player:message("You fill some of the fine chalk into a bucket.")
		end
	end,
})

-- Pours one bucket into another, that becomes what is told.
local function pour(from, into, kind_of)
	into:become(kind_of)
	from:become(BUCKET, EMPTY)
end

on.use({
	type = { OF_GRAVEL, OF_CHALK },
	run = function(use)
		local other = use.item:type() == OF_GRAVEL and OF_CHALK or OF_GRAVEL
		if not use.target or not use.target:is_item() or use.target:type() ~= other then
			return false
		end
		pour(use.item, use.target, MIXTURE)
	end,
})

on.use({
	type = MIXTURE,
	run = function(use)
		local target = use.target
		if not target or not target:is_item() or target:type() ~= BUCKET or target:count() ~= WATER then
			return false
		end
		pour(use.item, target, MORTAR)
	end,
})

-- The map has none beside Mortis, on the bridge.
-- ASSUMED(15.40): on which places they stand.
on.startup(function()
	places.put(TROUGH, at(33538, 32502, 5))
	places.put(TROUGH, at(33538, 32504, 5))
end)

on.use({
	type = MORTAR,
	run = function(use)
		local trough = use.target
		if not trough or not trough:is_item() or trough:type() ~= TROUGH then
			return false
		end
		use.item:become(BUCKET, EMPTY)
		world.effect(trough:position(), "hit area")
		roshamuul.add(use.player, "Roshamuul_Mortar_Thrown")
	end,
})

--------------------------------------------------------------------- the horns

local MOUTHPIECE, BOX, REFILLED_AFTER = 20057, 9307, 24 * 3600
local HORN, WHOLE_HORN = 20055, 20056
local BONES, RANSACKED = 20179, 10336
local FINDS_A_HORN = 20 -- ASSUMED(15.40): in percent

on.use({
	unique_id = BOX,
	run = function(use)
		if use.player:wait_left("mouthpiece") > 0 then
			return use.player:message("It is empty.")
		end
		local given, reason = use.player:give(MOUTHPIECE, 1)
		if not given then
			return use.player:refuse(reason)
		end
		use.player:start_wait("mouthpiece", REFILLED_AFTER)
		use.player:message("You have found a mouthpiece.")
	end,
})

on.use({
	type = BONES,
	run = function(use)
		local player, place = use.player, use.item:position()
		local finds = math.random(100) <= FINDS_A_HORN
		if finds then
			local given, reason = player:give(HORN, 1)
			if not given then
				return player:refuse(reason)
			end
		end
		places.turn_for(use.item, RANSACKED, 2 * MINUTE)
		world.effect(place, "poff")
		if finds then
			player:message("Amidst the pile of various bones you find a large, hollow part, similar to a pipe.")
		else
			world.monster("Guzzlemaw", place)
			player:message("You ransack the pile but fail to find any useful parts.")
		end
	end,
})

on.use({
	type = MOUTHPIECE,
	run = function(use)
		if not use.target or not use.target:is_item() or use.target:type() ~= HORN then
			return false
		end
		use.target:become(WHOLE_HORN)
		use.item:remove(1)
	end,
})

-- The wall toward Upper Roshamuul.
local WALLS, WEST, NORTH, EAST, SOUTH = { [19447] = true, [19498] = true }, 33600, 32440, 33660, 32455

on.use({
	type = WHOLE_HORN,
	run = function(use)
		local wall = use.target
		local place = wall and wall:is_item() and WALLS[wall:type()] and wall:position()
		if not place or place.z ~= 7 or place.x < WEST or place.x > EAST or place.y < NORTH or place.y > SOUTH then
			return false
		end
		-- ASSUMED(15.40): the horn, crude as it is, breaks.
		use.item:remove(1)
		world.effect(place, "red sound")
		use.player:say("TOOOOOOOT!")
		roshamuul.add(use.player, "HornsBlown")
	end,
})

------------------------------------------------------------------- the shrines

-- A skull that hangs on bamboo poles; the others are only skulls.
local EXCRETION, SKULL, POLES, NEXT_SHRINE = 20165, 5015, 2250, 10 * MINUTE

on.use({
	type = EXCRETION,
	run = function(use)
		local player, skull = use.player, use.target
		local place = skull and skull:is_item() and skull:type() == SKULL and skull:position()
		if not place or not world.tile(place):item(POLES) then
			return false
		elseif player:wait_left("maw_shrine") > 0 then
			return player:refuse("You have to wait before you can desecrate another shrine.")
		end
		use.item:remove(1)
		player:start_wait("maw_shrine", NEXT_SHRINE)
		world.effect(place, "green rings")
		world.monster("Guzzlemaw", place)
		roshamuul.add(player, "ShrinesDesecrated")
		player:message("You desecrate the shrine of the maws.")
	end,
})

------------------------------------------------------------------- the plateau

local CHAMBER, WORKS, TO_LURE = 20201, 30, 5
local SILENCER, SIGHT = "Silencer", "Sight of Surrender"
local WAVES = { { SILENCER, 8 }, { SILENCER, 11 }, { SILENCER, 11 }, { SILENCER, 15 }, { SIGHT, 3, 5 } }
local WAVE_EVERY, REST = MINUTE, 30 * MINUTE
local PLATEAU = world.region({ areas = { { 33637, 32516, 33664, 32537, 5 } } })
local lured, quiet_until = 0, 0

local function come()
	for number, wave in ipairs(WAVES) do
		after(number * WAVE_EVERY * 1000, function()
			for _, place in ipairs(PLATEAU:places(math.random(wave[2], wave[3] or wave[2]))) do
				world.monster(wave[1], place)
				world.effect(place, "teleport")
			end
		end)
	end
end

on.use({
	type = CHAMBER,
	run = function(use)
		local player = use.player
		if not PLATEAU:contains(player:position()) then
			return player:refuse("Use it on the Silencer Plateau, in the south-east of Roshamuul.")
		elseif time() < quiet_until then
			return player:refuse("You need to wait: the silencers are already coming.")
		end
		use.item:remove(1)
		if math.random(100) > WORKS then
			return player:say("PRRRR...*crackle*")
		end
		player:say("PRRRROOOOOAAAAAHHHH!!!")
		roshamuul.add(player, "ChambersUsed")
		player:count_toward("Luring Silence", TO_LURE)
		lured = lured + 1
		if lured >= TO_LURE then
			lured, quiet_until = 0, time() + REST
			come()
		end
	end,
})

--------------------------------------------------------------------- the hunts

for name, deed in pairs({
	Frazzlemaw = "Roshamuul_Killed_Frazzlemaws", [SILENCER] = "Roshamuul_Killed_Silencers", [SIGHT] = "SightsKilled",
}) do
	hunts.each({
		monster = name, party = true,
		run = function(player) roshamuul.add(player, deed) end,
	})
end

--------------------------------------------------------------------- the caves

passages.open({ position = at(33498, 32602, 8), to = at(33554, 32546, 7) })

-- What a minion of Gaz'Haragoth leaves for a minute.
passages.open({
	action_id = 33542, to = at(33542, 32421, 15),
	passed = function(player) player:message("You have been trapped in a nightmare.") end,
})

-- The ways down lead somewhere else every other minute.
local WAYS_DOWN = {
	at(33560, 32525, 7), at(33554, 32545, 7), at(33573, 32547, 7), at(33543, 32562, 7), at(33579, 32567, 7),
}
local CAVES = {
	at(33560, 32523, 8), at(33554, 32543, 8), at(33573, 32545, 8), at(33543, 32560, 8), at(33579, 32565, 8),
	at(33527, 32597, 8),
}
local TURNS_EVERY = 2 * MINUTE

for number, way in ipairs(WAYS_DOWN) do
	passages.open({
		position = way,
		to = function() return CAVES[(math.floor(time() / TURNS_EVERY) + number) % #CAVES + 1] end,
	})
end
