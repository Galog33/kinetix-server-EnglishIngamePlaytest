-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Parchment Room: who takes the parchment frees four demons.
local places = include("quests/places")
local at = world.position

local PARCHMENT, SEAL = 2819, 104
local place = at(33063, 31624, 15)
local BACK_AFTER = 2 * 60 * 60 -- seconds
local TEXT = "Buried forever that he never shall return. Don't remove this seal or bad things may happen."
local demons = { at(33060, 31623, 15), at(33066, 31623, 15), at(33060, 31627, 15), at(33066, 31627, 15) }

local function lay()
	local parchment = places.put(PARCHMENT, place)
	if parchment then
		parchment:set_attribute("text", TEXT)
		parchment:set_attribute("action_id", SEAL)
	end
end

on.startup(lay)

on.lifted({
	action_id = SEAL,
	run = function(event)
		-- The one that was taken is a common parchment from now on.
		event.moved:set_attribute("action_id", 0)
		after(BACK_AFTER * 1000, lay)
		for _, demon in ipairs(demons) do
			world.monster("Demon", demon)
		end
	end,
})
