-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Those who only show by night, or by day.
local at = world.position

local GLADE = at(33504, 32222, 7)
local folk = {
	{ name = "Ghostly Wolf", by_night = true, at = at(33332, 32052, 7) },
	{ name = "Talila", by_night = true, at = GLADE },
	{ name = "Valindara", by_night = false, at = GLADE },
}

-- The moths of the two courts: one by day, one by night.
local moths = {
	["lacewing moth"] = { by_night = false, court = world.region({ areas = { { 33640, 32180, 33740, 32240, 4, 7 } } }) },
	["hibernal moth"] = { by_night = true, court = world.region({ areas = { { 33640, 32080, 33740, 32170, 4, 7 } } }) },
}

local LOOK_EVERY = 10
local was_night

local function look()
	local night = world.is_night()
	if night ~= was_night then
		was_night = night
		for name, moth in pairs(moths) do
			moth.court:change_births(function(born)
				if born == name and moth.by_night ~= night then
					return false
				end
			end)
		end
	end
	-- Who goes makes room for who comes.
	for _, one in ipairs(folk) do
		if one.here and one.by_night ~= night then
			if one.here:exists() then
				world.effect(one.here:position(), "teleport")
				one.here:send_away()
			end
			one.here = nil
		end
	end
	for _, one in ipairs(folk) do
		if one.by_night == night and not (one.here and one.here:exists()) then
			one.here = world.npc(one.name, one.at)
			if one.here then
				world.effect(one.at, "teleport")
			end
		end
	end
end

on.startup(look)
on.every(LOOK_EVERY, look)
