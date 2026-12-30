-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Three weres that only walk while the moon is full, each again 30 to 60 minutes
-- after it was gone.
local grimvale = include("quests/grimvale")
local at = world.position

local LOOK_EVERY, LEAST, MOST = 60, 30 * 60, 60 * 60 -- seconds
local weres = {
	{ name = "Owin", at = at(33368, 31615, 9) },
	{ name = "Ayana the Crimson Curse", at = at(33096, 32953, 7) },
	{ name = "Tamru the Black", at = at(33045, 32928, 7) },
}

local function look()
	local full = grimvale.is_full_moon()
	for _, were in ipairs(weres) do
		local here = were.here and were.here:exists() and were.here:health() > 0
		if not full then
			if here then
				world.effect(were.here:position(), "poff")
				were.here:vanish()
			end
			were.here, were.comes = nil, nil
		elseif not here then
			if not were.comes then
				were.here, were.comes = nil, time() + math.random(LEAST, MOST)
			elseif time() >= were.comes then
				were.here, were.comes = world.monster(were.name, were.at), nil
			end
		end
	end
end

on.startup(look)
on.every(LOOK_EVERY, look)
