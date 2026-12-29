-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Halloween, as the wikis tell: from the server save of October 31 to that of
-- November 3 The Mutated Pumpkin appears every four hours in the desert west of
-- Darashia. For half an hour after its death, those who fought it use an
-- obsidian knife on its remains, east of the city. The Halloween Hare only walks
-- around on October 31.
-- ASSUMED(15.40): the exact places and the text about the death. The room behind
-- the gate is not on the map, so the remains lie where the gate should be.
local gathering, quests, days = include("events/gathering"), include("tools/quests"), include("events/days")
local rules = system("events/parties").halloween
local at = world.position

local PUMPKIN, EVERY = "The Mutated Pumpkin", rules.pumpkin_hours * 60 * 60
local PUMPKIN_PLACES = { at(33184, 32416, 7), at(33152, 32432, 7), at(33136, 32464, 7) }
local REMAINS, REMAINS_AT, REMAINS_FOR = 12816, at(33278, 32428, 7), rules.remains_minutes * 60
local HARE, HARE_PLACES = "The Halloween Hare", {
	at(32650, 32060, 7), -- south of the Dwarven Bridge
	at(32074, 32214, 7), -- Rookgaard, farm west of the temple
	at(32118, 31874, 8), -- Dawnport, northeast
}
local LOOK_EVERY, LATE = 20, 5 * 60

-- { item, count }: one of these for each fighter
local PRESENTS = {
	{ 8032, 1 }, -- spiderwebs
	{ 8178, 1 }, -- toy spider
	{ 6491, 1 }, -- bat decoration
	{ 6525, 1 }, -- skeleton decoration
	{ 8177, 20 }, -- yummy gummy worm
	{ 6571, 1 }, { 6570, 1 }, -- surprise bags
	{ 6574, 1 }, { 6574, 50 }, -- bar of chocolate
	{ 2977, 1 }, -- pumpkinhead
	{ 3594, 1 }, -- pumpkin
	{ 3599, 50 }, -- candy cane
	{ 6569, 50 }, -- candy
}

local is_on, pumpkin, hares, last = false, nil, nil, nil
local fighters, remains = {}, nil -- by character: who may still use the knife

-- Which day of the event a moment is in, from 1 to 3, or nothing.
local function day_of(now)
	local today = days.of(now)
	if today.month == 10 and today.day == 31 then
		return 1
	elseif today.month == 11 and today.day <= 2 then
		return today.day + 1
	end
end

-- Another place each time, but the same if the server starts again.
local function place_of(start)
	return PUMPKIN_PLACES[math.floor(start / EVERY) * 7 % 11 % #PUMPKIN_PLACES + 1]
end

local function leave_remains(event)
	fighters = {}
	for _, player in ipairs(event.creature:hurt_by()) do
		fighters[player:character()] = true
	end
	if remains and remains:exists() then
		remains:remove()
	end
	local lies = world.create(REMAINS, 1, REMAINS_AT)
	remains, pumpkin = lies, nil
	gathering.announce(("The mutated pumpkin is dead! For %d minutes, those who fought it find its remains east of Darashia."):format(
		rules.remains_minutes
	))
	after(REMAINS_FOR * 1000, function()
		if lies and lies:exists() then
			world.effect(REMAINS_AT, "poff")
			lies:remove()
			fighters = {}
		end
	end)
end

local function is_there()
	return pumpkin ~= nil and pumpkin:exists()
end

local function look()
	local now = time()
	local day = day_of(now)
	if day == 1 and not hares then
		hares = {}
		for _, place in ipairs(HARE_PLACES) do
			hares[#hares + 1] = world.monster(HARE, place)
		end
	elseif day ~= 1 and hares then
		gathering.disperse(hares)
		hares = nil
	end
	if not day then
		if is_there() then
			gathering.disperse({ pumpkin })
		end
		pumpkin = nil
		return world.show_raid(PUMPKIN, nil)
	end

	local late = (now - days.save_before(now)) % EVERY
	local start = now - late
	if late < LATE and last ~= start then
		last = start
		if not is_there() then
			pumpkin = world.monster(PUMPKIN, place_of(start))
			if pumpkin then
				pumpkin:when("death", leave_remains)
				gathering.announce("Oh noes! It's a mutated pumpkin!")
			end
		end
	end
	-- The map of the Cyclopedia tells of those of the next hour.
	local running, following = is_there(), start + EVERY
	world.show_raid(PUMPKIN, (running or day_of(following)) and {
		at = place_of(running and start or following), running = running, starts = not running and following or nil,
	} or nil)
end

quests.want("obsidian_knife", {
	type = REMAINS,
	run = function(use)
		local player = use.player
		if not fighters[player:character()] then
			return player:refuse("You already used your knife on the corpse or did not fight the pumpkin.")
		end
		fighters[player:character()] = nil
		player:say("Happy Halloween!")
		world.effect(player:position(), "gift")
		player:achieve("Mutated Presents")
		local present = PRESENTS[math.random(#PRESENTS)]
		player:hand(present[1], present[2])
	end,
})

on.startup(function()
	is_on = world.has_event("Halloween")
end)
on.every(LOOK_EVERY, function()
	if is_on then
		look()
	end
end)
