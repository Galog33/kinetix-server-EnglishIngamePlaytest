-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Monsters of an event that fall upon every city once a day.
local cities, gathering = include("events/cities"), include("events/gathering")

local raids = {}

local LOOK_EVERY = 20
local LATE = 5 * 60 -- a raid that is later than this is left out

-- { monster, event, days(now), without, stay, waves }: the event of events.toml
-- and, if it is not every day of it, a function that tells whether today is one
-- of them; the cities it spares; how many seconds they stay; and the waves,
-- each { after = seconds, amount, text }, where %s is the city.
function raids.daily(given)
	local is_on, last = false, {}
	local raid = { fights = {} } -- the monsters, by the name of the city

	function raid.start(city)
		local streets = cities.streets(city)
		if raid.fights[city.name] or #streets == 0 then
			return false
		end
		local came = {}
		raid.fights[city.name] = came
		log.info(("%s raids %s."):format(given.monster, city.name))
		for _, wave in ipairs(given.waves) do
			after(wave.after * 1000, function()
				if wave.text then
					gathering.announce(wave.text:format(city.name))
				end
				for _ = 1, wave.amount do
					came[#came + 1] = world.monster(given.monster, streets[math.random(#streets)])
				end
			end)
		end
		after(given.stay * 1000, function()
			raid.fights[city.name] = nil
			gathering.disperse(came)
		end)
		return true
	end

	function raid.look()
		local now = time()
		if given.days and not given.days(now) then
			return
		end
		for _, plan in ipairs(cities.order(now, given.without)) do
			local city, late = plan.city, now - plan.starts
			if late >= 0 and late < LATE and last[city.name] ~= plan.starts then
				last[city.name] = plan.starts
				raid.start(city)
			end
			-- The map of the Cyclopedia tells of those of the next hour.
			local running = raid.fights[city.name] ~= nil
			world.show_raid(("%s %s"):format(given.monster, city.name), (running or late < 0) and {
				at = city.center, running = running, starts = not running and plan.starts or nil,
			} or nil)
		end
	end

	on.startup(function() is_on = world.has_event(given.event) end)
	on.every(LOOK_EVERY, function()
		if is_on then
			raid.look()
		end
	end)
	return raid
end

return raids
