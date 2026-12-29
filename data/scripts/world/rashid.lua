-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Rashid is in another city each day of the week, from one server save to the
-- next. Where he is comes from TibiaWiki.
local at = world.position

local PLACES = { -- from Sunday on
	{ at = at(32328, 31782, 6), city = "Carlin" },
	{ at = at(32207, 31155, 7), city = "Svargrond" },
	{ at = at(32300, 32837, 7), city = "Liberty Bay" },
	{ at = at(32577, 32753, 7), city = "Port Hope" },
	{ at = at(33066, 32879, 6), city = "Ankrahmun" },
	{ at = at(33235, 32483, 7), city = "Darashia" },
	{ at = at(33166, 31810, 6), city = "Edron" },
}

local rashid

-- The day only changes at the hour of the server save.
local function weekday()
	local hour, minute = setting("globalServerSaveTime"):match("^(%d+):(%d+)")
	local now = date("*t", time())
	local before_save = now.hour * 60 + now.min < tonumber(hour) * 60 + tonumber(minute)
	return before_save and (now.wday - 2) % 7 + 1 or now.wday
end

local function arrive()
	local place = PLACES[weekday()]
	if rashid and rashid:exists() then
		world.effect(rashid:position(), "teleport")
		rashid:send_away()
	end
	rashid = world.npc("Rashid", place.at)
	if rashid then
		world.effect(place.at, "teleport")
		log.info(("Rashid is in %s today."):format(place.city))
	else
		log.warn(("Rashid could not come to %s."):format(place.city))
	end
end

on.startup(arrive)
-- A moment later, for the day to have changed.
on.daily("globalServerSaveTime", function() after(1000, arrive) end)
