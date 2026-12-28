-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Mummy's Curse: five jars hold the curse in the tomb of Horestis. Once all
-- are broken the wall of bones falls and he rises. All is as before the next
-- day.
-- ASSUMED(15.40): that one try in ten breaks a jar; players tell of ten to
-- eighty tries. The other rules are those told on TibiaWiki.
local places = include("quests/places")
local at = world.position

local WHOLE, BROKEN, BONES = 12511, 12506, 1603
local ONE_IN, SCARED_FOR = 10, 3600 -- seconds
local SCARED = "mummys_curse"

local jars = {
	at(32991, 32721, 8), at(32940, 32778, 9), at(32985, 32772, 10), at(32936, 32752, 11), at(32979, 32737, 12),
}
local wall = world.between(at(32941, 32754, 12), at(32944, 32754, 12))
local BEFORE_WALL, RISES_AT = at(32943, 32753, 12), at(32943, 32791, 12)
local horestis

local function all_broken()
	for _, jar in ipairs(jars) do
		if places.find(WHOLE, jar) then
			return false
		end
	end
	return true
end

local function rise()
	for _, place in ipairs(wall) do
		places.take(BONES, place)
		world.effect(place, "poff")
	end
	horestis = world.monster("Horestis", RISES_AT)
end

on.use({
	position = jars,
	run = function(use)
		local player, jar = use.player, use.item
		if jar:type() ~= WHOLE then
			return false
		elseif player:wait_left(SCARED) > 0 then
			return player:say("You are too afraid to destroy this object")
		elseif math.random(ONE_IN) > 1 then
			player:start_wait(SCARED, SCARED_FOR)
			player:say("Waaaaaah")
			return world.effect(player:position(), "death area")
		end
		world.effect(jar:position(), "explosion")
		jar:become(BROKEN)
		if all_broken() then
			rise()
		end
	end,
})

on.daily("globalServerSaveTime", function()
	for _, jar in ipairs(jars) do
		places.change(BROKEN, WHOLE, jar)
	end
	for _, place in ipairs(wall) do
		places.clear(place, BEFORE_WALL)
		places.put(BONES, place)
	end
	if horestis and horestis:exists() then
		horestis:vanish()
	end
	horestis = nil
end)
