-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the events of the year bring to the world: visitors and monsters.
local gathering = {}

-- Tells everyone.
function gathering.announce(text)
	for _, player in ipairs(world.players()) do
		player:message(text)
	end
end

-- An NPC that stays around a place, or nothing.
function gathering.visitor(name, at)
	local npc = world.npc(name, at)
	if not npc then
		log.warn(("events: %s could not come to %s"):format(name, tostring(at)))
	end
	return npc
end

-- Up to so many monsters, no farther than `reach` squares from a place.
function gathering.monsters(name, at, amount, reach)
	local TRIES = 20
	local came = {}
	for _ = 1, amount do
		for _ = 1, TRIES do
			local place = at:offset(math.random(-reach, reach), math.random(-reach, reach))
			local tile = world.tile(place)
			if tile and tile:is_free() and not tile:is_protected() and not tile:changes_floor() then
				local monster = world.monster(name, place)
				if monster then
					came[#came + 1] = monster
					break
				end
			end
		end
	end
	return came
end

-- Sends away those of a list that are still there.
function gathering.disperse(monsters)
	for _, monster in ipairs(monsters) do
		if monster:exists() then
			world.effect(monster:position(), "poff")
			monster:vanish()
		end
	end
end

-- Those of a list that are still there.
function gathering.left(monsters)
	local left = {}
	for _, monster in ipairs(monsters) do
		if monster:exists() and monster:health() > 0 then
			left[#left + 1] = monster
		end
	end
	return left
end

-- More for several monsters to leave, `chance` in percent for each item. Only
-- as the server starts.
function gathering.more_loot(monsters, items, chance)
	for _, monster in ipairs(monsters) do
		for _, item in ipairs(items) do
			world.add_loot({ monster = monster, item = item, chance = chance })
		end
	end
end

return gathering
