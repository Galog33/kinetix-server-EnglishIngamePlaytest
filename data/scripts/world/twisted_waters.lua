-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Twisted Waters: a thousand corpses thrown into the lake north of Port Hope
-- make it dirty the next day, and shimmer swimmers come. Once a thousand things
-- were fished out of it, it is clean again the day after.
local changes = include("world_changes")
local fishing = include("tools/fishing")

local CORPSES, CATCH = 1000, 1000

local thrown = changes.counter("twisted_waters.corpses")
local caught = changes.counter("twisted_waters.caught")
local dirty = changes.counter("twisted_waters.dirty")

-- Clean water and its shores, and the same when dirty.
local murky, clean = {}, {}
for index = 0, 5 do
	murky[4597 + index], murky[4609 + index] = 12558 + index, 12558 + index
	clean[12558 + index] = 4597 + index
end
for index = 0, 11 do
	murky[4633 + index], clean[12583 + index] = 12583 + index, 4633 + index
end

local FROM, TO = world.position(32596, 32631, 7), world.position(32641, 32672, 7)
local shore = {} -- the squares of the lake

local function in_lake(at)
	return at.z == FROM.z and at.x >= FROM.x and at.x <= TO.x and at.y >= FROM.y and at.y <= TO.y
end

local function apply()
	local into = dirty.get() == 1 and murky or clean
	for _, place in ipairs(shore) do
		local tile = world.tile(place)
		for _, type in ipairs(tile and tile:types() or {}) do
			if into[type] then
				tile:item(type):become(into[type])
			end
		end
	end
end

on.startup(function()
	for _, place in ipairs(world.between(FROM, TO)) do
		local tile = world.tile(place)
		for _, type in ipairs(tile and tile:types() or {}) do
			if murky[type] then
				shore[#shore + 1] = place
				break
			end
		end
	end
end)

changes.daily("twisted_waters", {
	judge = function()
		if dirty.get() == 0 and thrown.get() >= CORPSES then
			dirty.set(1)
			caught.set(0)
		elseif dirty.get() == 1 and caught.get() >= CATCH then
			dirty.set(0)
			thrown.set(0)
		end
	end,
	apply = apply,
})

on.sunk(function(event)
	if dirty.get() == 0 and in_lake(event.position) and kind(event.type, "role") == "corpse" then
		thrown.add(event.count)
	end
end)

-- What is left in the lake for the rods, told by the lake itself.
fishing.murky_waters({
	has_left = function(at)
		return not in_lake(at) or caught.get() < CATCH
	end,
	took = function(at)
		if in_lake(at) and dirty.get() == 1 then
			caught.add()
		end
	end,
})

changes.tell("Twisted Waters", function()
	if dirty.get() == 1 then
		return caught.get() < CATCH and "The great lake near Port Hope is dirty. Shimmer swimmers can be seen under the surface."
			or "The great lake near Port Hope is dirty. No shimmer swimmers have been seen under the surface for quite some time now."
	end
	return thrown.get() >= CORPSES and "Corpses are piling up in the great lake near Port Hope and the water is about to become dirty."
		or "The great lake near Port Hope is clean."
end)
