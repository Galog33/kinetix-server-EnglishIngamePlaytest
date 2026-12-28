-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The overlords of the Elemental Spheres. Eight soils wake what stands around
-- the circle of a sphere, and for a while each body of an elemental thrown into
-- the circle brings its overlord, one at a time.
local at = world.position
local AWAKE = 100 -- seconds, from the first soil

-- soil     what wakes one of the eight, which goes from `asleep` to `awake`;
--          in the energy sphere a field comes up instead
-- circle   what the circle is made of
-- bodies   what elementals leave, fresh and later
-- corner   of the eight, north-west; they stand the same way in each sphere
local SPHERES = {
	{
		boss = "Energy Overlord", soil = 945, asleep = 7737, field = 2126, circle = 7738, bodies = { 8138, 8139 },
		corner = at(33092, 32189, 13), comes = at(33095, 32194, 13), effect = "energy hit",
	},
	{
		boss = "Fire Overlord", soil = 941, asleep = 7743, awake = 7745, circle = 7739, bodies = { 8136, 8141 },
		corner = at(33196, 32102, 13), comes = at(33199, 32103, 13), effect = "fire area",
	},
	{
		boss = "Ice Overlord", soil = 944, asleep = 7741, awake = 7744, circle = 7740, bodies = { 8137, 8140 },
		corner = at(33283, 32097, 13), comes = at(33286, 32102, 13), effect = "ice area",
	},
	{
		boss = "Earth Overlord", soil = 940, asleep = 7742, awake = 7746, circle = 7748, bodies = { 8105, 8106 },
		corner = at(33344, 32203, 13), comes = at(33347, 32208, 13), effect = "big plants",
	},
}
local EIGHT = { { 2, 0 }, { 5, 0 }, { 7, 2 }, { 7, 5 }, { 5, 7 }, { 2, 7 }, { 0, 5 }, { 0, 2 } }

local function key_of(place)
	return place.x * 0x10000 + place.y
end

local function sleep(sphere)
	for _, place in pairs(sphere.woken) do
		local item = world.tile(place):item(sphere.field or sphere.awake)
		if item and sphere.field then
			item:remove()
		elseif item then
			item:become(sphere.asleep)
		end
	end
	sphere.woken, sphere.count = {}, 0
end

for _, sphere in ipairs(SPHERES) do
	local corner = sphere.corner
	local pillars = {}
	sphere.woken, sphere.count = {}, 0
	for _, step in ipairs(EIGHT) do
		local place = at(corner.x + step[1], corner.y + step[2], corner.z)
		pillars[key_of(place)] = place
	end
	local bodies = {}
	for _, body in ipairs(sphere.bodies) do
		bodies[body] = true
	end

	on.use({
		type = sphere.soil,
		run = function(use)
			local place = use.at
			local pillar = place and place.z == corner.z and pillars[key_of(place)]
			if not pillar or sphere.woken[key_of(pillar)] then
				return false
			end
			local item = world.tile(pillar):item(sphere.asleep)
			if not item or not use.item:remove(1) then
				return false
			end
			if sphere.field then
				world.create(sphere.field, 1, pillar)
			else
				item:become(sphere.awake)
			end
			world.effect(pillar, sphere.effect)
			if sphere.count == 0 then
				after(AWAKE * 1000, sleep, sphere)
			end
			sphere.woken[key_of(pillar)] = pillar
			sphere.count = sphere.count + 1
		end,
	})

	on.laid({
		type = sphere.circle,
		run = function(event)
			local place = event.position
			local dx, dy = place.x - corner.x, place.y - corner.y
			if not bodies[event.moved:type()] or place.z ~= corner.z or dx < 0 or dx > 7 or dy < 0 or dy > 7
				or sphere.count < #EIGHT or (sphere.lord and sphere.lord:exists()) then
				return
			end
			event.moved:remove()
			world.effect(place, sphere.effect)
			world.effect(sphere.comes, sphere.effect)
			sphere.lord = world.monster(sphere.boss, sphere.comes)
		end,
	})

	-- Only who hurt it the most has done what Arkulius asks.
	on.death({
		monster = sphere.boss,
		run = function(event)
			local player = event.worst
			player = player and player:exists() and (player:is_player() and player or player:master())
			if player and player:is_player() then
				player:set_quest("U8_2.ElementalSpheres.BossStorage", 1)
			end
		end,
	})
end
