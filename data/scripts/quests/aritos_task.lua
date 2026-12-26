-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Tibia Tales, Arito's Task: a scimitar in a crack, and water poured two tiles
-- to the right of it, open the cave of the nomads. The water is still in the
-- older scripts.
local quests = include("tools/quests")

local SCIMITAR, IN_THE_CRACK = 3307, 5858
local ENTRANCE, MOUNTAIN = 7181, 1085
-- ASSUMED(15.40): how long the scimitar stays, from Canary.
local LASTS = 60
local crack = world.position(33205, 32537, 6)
local gate = world.position(33206, 32536, 6)

local function close()
	local scimitar, entrance = world.tile(crack):item(IN_THE_CRACK), world.tile(gate):item(ENTRANCE)
	if scimitar then
		scimitar:remove()
	end
	if entrance then
		entrance:become(MOUNTAIN)
	end
end

local placed = 0

quests.want("weapon", {
	position = crack,
	run = function(use, _, tile)
		-- ASSUMED(15.40): who did not talk to Arito keeps the scimitar.
		if use.item:type() ~= SCIMITAR or use.player:quest("U8_1.TibiaTales.AritosTask") < 1 then
			return false
		elseif tile:item(IN_THE_CRACK) or not use.item:remove(1) then
			return false
		end
		world.create(IN_THE_CRACK, 1, crack)
		placed = placed + 1
		local this = placed
		after(LASTS * 1000, function()
			-- Another one may be there by now.
			if this == placed then
				close()
			end
		end)
	end,
})

-- One scimitar lets one player in.
on.step_in({
	position = world.position(33206, 32536, 7),
	run = function(step)
		if step.creature:is_player() and step.from.z == gate.z then
			close()
		end
	end,
})
