-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What many bosses do as they are hurt: something happens at certain points of
-- their health, and some take another form for a while.
--
--     local boss = room:bring("Rat King", place)
--     boss:when("hurt", bosses.marks({ 50, 25 }, function(boss, mark)
--         local back = bosses.turn(boss, "Rat God")
--         room:later(10, back)
--     end))
local bosses = {}

-- Something to give to `when("hurt")`, or to call from there. Runs
-- run(monster, mark) once as its health gets down to each of the marks, in
-- percent and from the highest. A blow never goes beyond a mark, and nothing
-- hurts until what happens there has begun.
function bosses.marks(marks, run)
	local reached, begins = 0, false
	return function(event)
		local monster, mark = event.creature, marks[reached + 1]
		if begins then
			return 0
		elseif not mark or event.damage <= 0 then
			return
		end
		local left = monster:health() - math.floor(monster:max_health() * mark / 100)
		if event.damage < left then
			return
		end
		reached, begins = reached + 1, true
		after(0, function()
			begins = false
			if monster:exists() and monster:health() > 0 then
				run(monster, mark)
			end
		end)
		return math.max(0, left) / event.damage
	end
end

-- Gives a monster the form of another kind, with all the health of that one.
-- Returns what turns it back, with the health it had; only the first call does.
function bosses.turn(monster, kind)
	local health, most = monster:health(), monster:max_health()
	local before = monster:become(kind)
	return function()
		if before and monster:exists() then
			monster:become(before)
			monster:set_max_health(most)
			monster:set_health(health)
			before = nil
		end
	end
end

-- Gives the damage back to the player who does it, so many times over, and
-- takes none of it.
function bosses.reflect(monster, times)
	monster:when("hurt", function(event)
		local by = event.by and (event.by:master() or event.by)
		if by and by:is_player() then
			by:hurt(math.floor(event.damage * (times or 1)))
		end
		return 0
	end)
end

-- Makes several monsters live off one life: what hurts one hurts all, and they
-- fall together. With `fallen`, fallen(monster) runs for each as it falls.
function bosses.share_life(monsters, fallen)
	local falls = false
	local function each_other(one, run)
		for _, other in ipairs(monsters) do
			if other:number() ~= one:number() and other:exists() and other:health() > 0 then
				run(other)
			end
		end
	end
	local function change(one, amount)
		local health = one:health() + amount
		if health > 0 and not falls then
			each_other(one, function(other) other:set_health(math.min(health, other:max_health())) end)
		end
	end
	for _, monster in ipairs(monsters) do
		monster:when("hurt", function(event)
			change(event.creature, -event.damage)
			-- Whoever hurts one has hurt them all, and is rewarded by each.
			if event.by then
				each_other(event.creature, function(other) other:credit(event.by, math.floor(event.damage)) end)
			end
		end)
		monster:when("healed", function(event) change(event.creature, event.amount) end)
		monster:when("death", function(event)
			if fallen then
				fallen(event.creature)
			end
			if not falls then
				falls = true
				each_other(event.creature, function(other) other:hurt(other:health()) end)
			end
		end)
	end
end

-- Whether it is still there to fight.
function bosses.lives(monster)
	return monster ~= nil and monster:exists() and monster:health() > 0
end

-- Hurts the players on these places, as `wound` tells of one of them, and shows
-- the effect on each place that is no wall. Without a wound it is only seen,
-- and a function in its place runs with each player there.
function bosses.strike(places, effect, wound)
	local run = type(wound) == "function" and wound or function(player) player:wound(wound) end
	for _, place in ipairs(places) do
		local tile = world.tile(place)
		if tile and tile:is_free() then
			world.effect(place, effect)
			for _, creature in ipairs(tile:creatures()) do
				if wound and creature:is_player() then
					run(creature)
				end
			end
		end
	end
end

-- The places of a circle around another one, itself included.
function bosses.circle(middle, reach)
	local places = {}
	for _, place in ipairs(bosses.square(middle, reach)) do
		if (place.x - middle.x) ^ 2 + (place.y - middle.y) ^ 2 <= (reach + 0.5) ^ 2 then
			places[#places + 1] = place
		end
	end
	return places
end

-- The places at most so many steps away, diagonals too.
function bosses.square(middle, reach)
	return world.between(middle:offset(-reach, -reach), middle:offset(reach, reach))
end

-- The places exactly so many steps away.
function bosses.ring(middle, away)
	local places = {}
	for _, place in ipairs(bosses.square(middle, away)) do
		if math.max(math.abs(place.x - middle.x), math.abs(place.y - middle.y)) == away then
			places[#places + 1] = place
		end
	end
	return places
end

-- Turns whatever has one of these names into the kind beside it, health and all.
function bosses.swap(region, kinds)
	for from, into in pairs(kinds) do
		for _, monster in ipairs(region:monsters(from)) do
			monster:become(into, true)
		end
	end
end

local GATE, OPEN_GATE, GATE_STAYS_OPEN = 1949, 22761, 60

-- A `world.boss_room` with a gate inside, at `gate`, that leads to the exit.
-- Once the boss fell it is a vortex to what is `beyond`, for so many seconds as
-- `stays` says, or a minute.
function bosses.sealed(given)
	local places = include("quests/places")
	local gate, beyond, stays, fell = given.gate, given.beyond, given.stays or GATE_STAYS_OPEN, given.fell
	given.gate, given.beyond, given.stays = nil, nil, nil
	given.fell = function(room, players)
		if places.change(GATE, OPEN_GATE, gate) then
			after(stays * 1000, function() places.change(OPEN_GATE, GATE, gate) end)
		end
		if fell then
			fell(room, players)
		end
	end
	on.step_in({
		position = gate,
		run = function(step)
			if step.creature:is_player() then
				local to = places.find(OPEN_GATE, gate) and beyond or given.exit
				step.creature:teleport(to)
				world.effect(to, "teleport")
			end
		end,
	})
	return world.boss_room(given)
end

return bosses
