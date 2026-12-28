-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Desert Quest: one of each vocation, each with a sacrifice on the altar.
local places = include("quests/places")
local at = world.position

local WANTED = "You need one player of each vocation for this quest."

local altars = {
	{ vocation = 1, from = at(32677, 32089, 8), to = at(32671, 32071, 8), altar = at(32679, 32089, 8), sacrifice = 3059 }, -- spellbook
	{ vocation = 2, from = at(32669, 32089, 8), to = at(32673, 32071, 8), altar = at(32667, 32089, 8), sacrifice = 3585 }, -- red apple
	{ vocation = 3, from = at(32673, 32085, 8), to = at(32670, 32071, 8), altar = at(32673, 32083, 8), sacrifice = 3349 }, -- crossbow
	{ vocation = 4, from = at(32673, 32093, 8), to = at(32672, 32071, 8), altar = at(32673, 32094, 8), sacrifice = 3264 }, -- sword
}

local function player_on(place)
	for _, creature in ipairs(world.tile(place):creatures()) do
		if creature:is_player() then
			return creature
		end
	end
end

-- Who goes, or nobody and what is missing.
local function team()
	local players = {}
	for index, row in ipairs(altars) do
		local player = player_on(row.from)
		local vocation = player and world.vocation(player:vocation())
		if not vocation or vocation.base ~= row.vocation then
			return nil, WANTED
		elseif not places.find(row.sacrifice, row.altar) then
			return nil, ("%s is missing %s sacrifice on the altar."):format(player:name(), player:is_male() and "his" or "her")
		end
		players[index] = player
	end
	return players
end

on.use({
	position = at(32673, 32086, 8),
	run = function(use)
		local kind = use.item:type()
		if kind ~= places.LEVER and kind ~= places.PULLED then
			return false
		end
		use.item:become(kind == places.LEVER and places.PULLED or places.LEVER)
		local players, missing = team()
		if not players then
			use.player:refuse(missing)
			world.effect(use.player:position(), "poff")
			return
		end
		for index, player in ipairs(players) do
			local row = altars[index]
			places.take(row.sacrifice, row.altar)
			world.effect(row.from, "poff")
			player:teleport(row.to)
			world.effect(row.to, "teleport")
		end
	end,
})
