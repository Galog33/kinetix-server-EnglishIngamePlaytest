-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Musical instruments, and the lyre that Edala of Ab'Dendriel likes to hear.
local items, instruments = include("items"), include("items/instruments")

local LYRE, PANPIPES = instruments.LYRE, 2953 -- panpipes are in quests/threatened_dreams.lua

-- Seven times, a day apart, each followed by a talk with her. These numbers
-- are also in her file.
local PLAYED, NEXT, IS_HEARD = 52120, 52121, 52122
local TIMES, A_DAY = 7, 24 * 3600
local beside_edala = world.region({ areas = { { 32695, 31717, 32699, 31719, 2 } } })
local sounds = {
	"<plink plonk>", "<plonk plonk craaaaaaaaaank~>", "<twannnngggggg~>", "<creek creeeek creeeekkk~>",
	"<dweeee dweee dwweeeee~>", "<prrrrrrrrrongggggg~>", "<dlangggg~>",
}

local function play_to_edala(player)
	local played = math.max(player:storage(PLAYED) or 0, 0)
	if played >= TIMES or player:storage(IS_HEARD) == 1 or (player:storage(NEXT) or 0) > time() then
		return
	end
	player:set_storage(PLAYED, played + 1)
	player:set_storage(IS_HEARD, 1)
	player:set_storage(NEXT, time() + A_DAY)
	player:say(sounds[played + 1])
end

local kinds = {}
for _, type in ipairs(items.types(instruments.notes)) do
	if type ~= PANPIPES then
		kinds[#kinds + 1] = type
	end
end

on.use({
	type = kinds,
	run = function(use)
		local player = use.player
		if use.item:type() == LYRE and beside_edala:contains(player:position()) then
			play_to_edala(player)
		end
		instruments.play(player, use.item)
	end,
})
