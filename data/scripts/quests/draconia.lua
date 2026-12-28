-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Draconia: the levers of the entrance and the two ways out.
local places, passages = include("quests/places"), include("quests/passages")
local at = world.position

places.gate({ lever = at(32792, 31595, 7), kind = 1282, at = at(32792, 31581, 7), aside = at(32792, 31582, 7) })
places.gate({ lever = at(32792, 31579, 7), kind = 1772, at = at(32790, 31594, 7), aside = at(32790, 31595, 7) })

local outside = at(32701, 31639, 6)

-- A dragonfetish on the altar opens the way out for one player.
local DRAGONFETISH, altar = 3206, at(32816, 31601, 9)
local STEP = "U5_0.Dragonfetish"

passages.open({
	position = at(32815, 31599, 9),
	to = function(player)
		if not places.take(DRAGONFETISH, altar) then
			return at(32818, 31599, 9)
		end
		if player:quest(STEP) == 1 then
			player:set_quest(STEP, 0)
		end
		return outside
	end,
})

-- The four levers of the library, as they must be.
local LEVER, PULLED = places.LEVER, places.PULLED
local order = { LEVER, PULLED, LEVER, PULLED }

passages.open({
	position = at(32805, 31587, 1),
	to = function()
		for number, kind in ipairs(order) do
			if not places.find(kind, at(32801 + number, 31584, 1)) then
				return at(32803, 31587, 1)
			end
		end
		return outside
	end,
})
