-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Hero of Rathleton: the lair of Professor Maxxen. Each of its four halls has
-- eight machines that, all turned on, let a team into the room at its end:
-- the Deep Terror, the glooth horrors, the lava and the professor.
-- ASSUMED(15.40): how long the machines run and a door stays open, how many
-- monsters come in each wave and how far apart, and when the generators return.
local fights, passages = include("fights"), include("quests/passages")
local places, findings = include("quests/places"), include("quests/findings")
local at = world.position
local QUEST = "U10_70.HeroOfRathleton."

local DOOR_OPEN, TIME_LIMIT = 30, 600 -- seconds
local WAY_BACK, WAY_ON, WAY_OPEN = 1949, 22761, 120

------------------------------------------------------------------ the machines

-- One turns itself off after a while; that is written in the items.
local OFF, ON = 21743, 21744

local function all_on(machines)
	for _, place in ipairs(machines) do
		if not places.find(ON, place) then
			return false
		end
	end
	return true
end

local function turn_off(machines)
	for _, place in ipairs(machines) do
		places.change(ON, OFF, place)
	end
end

-- Eight machines and the teleport they feed: `teleport` leads to `to`, or back
-- to `aside`. `fight` tells what goes on in there, `needs` what a pipe tells.
local function hall(given)
	local fight = given.fight
	on.use({
		position = given.machines,
		run = function(use)
			if use.item:type() ~= OFF then
				return use.player:message("The machine is already working.")
			elseif fight:is_on() then
				return use.player:say("Impossible to turn on this machine for now!", use.item:position())
			end
			local place = use.item:position()
			use.item:become(ON)
			use.player:say("~Zzzz~\n The machine is working!", place)
			if all_on(given.machines) then
				use.player:message(("All machines are working. The teleport in the %s has enough energy now."):format(given.side))
			end
		end,
	})
	passages.open({
		position = given.teleport,
		to = function() return given.to end,
		may = function(player)
			if given.needs and player:quest(QUEST .. given.needs) < 1 then
				return false, "You don't have permission to use this teleport. Look for the strange pipe."
			elseif fight:is_on() then
				return fight.stage == 1, "Someone is in there already. Try again later."
			end
			return all_on(given.machines), "Not enough energy to use this teleport!"
		end,
		passed = function()
			if not fight:is_on() then
				fight:start()
			end
		end,
	})
end

-- Once the time is over everyone goes out, which ends the fight.
local function time_is_over(fight)
	for _, player in ipairs(fight.region:players()) do
		player:message("Time out!")
		player:teleport(fight.exit)
		world.effect(fight.exit, "teleport")
	end
end

-- A fight whose end opens the way on, at `way`, to `beyond`, for a while.
local function room_of(given)
	local way, beyond, machines = given.way, given.beyond, given.machines
	given.way, given.beyond, given.machines = nil, nil, nil
	given.every = { { TIME_LIMIT, time_is_over } }
	given.ended = function(fight, won)
		turn_off(machines)
		if won and places.change(WAY_BACK, WAY_ON, way) then
			world.effect(way, "thunder")
			after(WAY_OPEN * 1000, function() places.change(WAY_ON, WAY_BACK, way) end)
			fight:send_out(WAY_OPEN)
		end
	end
	on.step_in({
		position = way,
		run = function(step)
			if step.creature:is_player() and places.find(WAY_ON, way) then
				step.creature:teleport(beyond)
				world.effect(beyond, "teleport")
			end
		end,
	})
	return fights.new(given)
end

-- So many waves, that many seconds apart and whatever is left of the last one.
local function waves(amount, apart, monsters)
	return {
		waits = true,
		run = function(fight)
			local count = type(amount) == "table" and math.random(amount[1], amount[2]) or amount
			for wave = 1, count do
				fight:later((wave - 1) * apart, function()
					for _, row in ipairs(monsters) do
						fight:spawn(row)
					end
				end)
			end
			fight:later(count * apart, function() fight:advance() end)
		end,
	}
end

local function goes_on(event, fight)
	return { [event] = function() fight():advance() end }
end

--------------------------------------------------------------- the Deep Terror

local TERROR, TENTACLE = "Deep Terror", "Tentacle of the Deep Terror"
local TENTACLES, TOGETHER = 4, 10

local terror_machines = {
	at(33598, 31929, 14), at(33693, 31929, 14), at(33598, 31960, 14), at(33661, 31937, 14),
	at(33635, 31958, 14), at(33614, 31989, 14), at(33711, 31961, 14), at(33674, 31989, 14),
}

-- All of them have to fall within a few seconds, or all come back unhurt.
local function tentacles(fight)
	local fallen = 0
	local row = { TENTACLE }
	row.when = {
		death = function()
			fallen = fallen + 1
			if fallen == TENTACLES then
				fight:advance()
			elseif fallen == 1 then
				fight:later(TOGETHER, function()
					for _, tentacle in ipairs(fight.region:monsters(TENTACLE)) do
						tentacle:set_health(tentacle:max_health())
					end
					row.amount, fallen = fallen, 0
					fight:spawn(row)
				end)
			end
		end,
	}
	row.amount = TENTACLES
	fight:spawn(row)
end

local terror
terror = room_of({
	machines = terror_machines,
	region = world.region({ areas = { { 33732, 31943, 33750, 31965, 14 } }, keeps_monsters = true }),
	spawns_in = world.region({ areas = { { 33736, 31948, 33746, 31957, 14 } } }),
	exit = at(33724, 31953, 14),
	way = at(33749, 31952, 14), beyond = at(33740, 31940, 15),
	stages = {
		{ clears = true, says = "Prepare yourself! You have ten minutes.", lasts = DOOR_OPEN },
		waves({ 5, 7 }, 30, { { "Glooth Anemone", amount = 7 } }),
		{ waits = true, run = tentacles },
		{ waits = true, monsters = { { TERROR, at = { at(33741, 31953, 14) }, when = goes_on("death", function() return terror end) } } },
	},
})

hall({
	fight = terror, machines = terror_machines, side = "far east",
	teleport = at(33726, 31953, 14), to = at(33738, 31953, 14),
})

------------------------------------------------------------ the glooth horrors

-- Out of each one two of the next come.
local HORRORS = {
	"Feeble Glooth Horror", "Weakened Glooth Horror", "Glooth Horror", "Strong Glooth Horror",
	"Empowered Glooth Horror",
}

local horror_machines = {
	at(33606, 31935, 15), at(33636, 31932, 15), at(33675, 31931, 15), at(33582, 31960, 15),
	at(33650, 31945, 15), at(33641, 31964, 15), at(33679, 31949, 15), at(33704, 31963, 15),
}

local function horrors(fight)
	local left = 1
	local function come(kind_of, where)
		local row = { HORRORS[kind_of], at = where }
		row.when = {
			death = function(event)
				left = left - 1
				if HORRORS[kind_of + 1] then
					left = left + 2
					local place = event.creature:position()
					fight:later(1, function() come(kind_of + 1, { place, place }) end)
				elseif left == 0 then
					fight:advance()
				end
			end,
		}
		fight:spawn(row)
	end
	come(1, { at(33555, 31956, 15) })
end

local horror = room_of({
	machines = horror_machines,
	region = world.region({ areas = { { 33546, 31946, 33565, 31965, 15 } }, keeps_monsters = true }),
	spawns_in = world.region({ areas = { { 33548, 31949, 33562, 31962, 15 } } }),
	exit = at(33573, 31949, 15), warning = 1,
	way = at(33545, 31955, 15), beyond = at(33534, 31955, 15),
	stages = {
		{ clears = true, says = "Prepare yourself! You have ten minutes.", lasts = DOOR_OPEN },
		waves(3, 20, { { "Rot Elemental", amount = 1 }, { "Devourer", amount = 1 }, { "Glooth Blob", amount = 1 } }),
		{ waits = true, run = horrors },
	},
})

hall({
	fight = horror, machines = horror_machines, side = "far west", needs = "AccessTeleport1",
	teleport = at(33570, 31949, 15), to = at(33561, 31954, 15),
})

---------------------------------------------------------------------- the lava

-- The same room seven times on the map, each with more lava than the one
-- before. Every half a minute whoever and whatever is there goes to the next.
local MIDDLES = {
	at(33552, 32049, 15), at(33552, 32082, 15), at(33552, 32115, 15), at(33552, 32148, 15),
	at(33584, 32148, 15), at(33616, 32148, 15), at(33648, 32148, 15),
}
local RISES_EVERY, REACH = 30, 8
local FIRE, CHUNK, CRUCIBLE = "Raging Fire", 21815, 7813
local LAVA = { [7844] = true, [7845] = true, [20523] = true, [729] = true }
for kind_of = 21477, 21482 do
	LAVA[kind_of] = true
end
local AFTER_THE_LAVA = at(33611, 32055, 15)

local lava_machines = {
	at(33382, 31928, 15), at(33455, 31932, 15), at(33515, 31932, 15), at(33375, 31981, 15),
	at(33427, 31948, 15), at(33469, 31965, 15), at(33442, 31981, 15), at(33514, 31957, 15),
}

local function is_dry(place)
	local tile = world.tile(place)
	return tile ~= nil and not LAVA[tile:types()[1]] and tile:is_free()
end

local function around(middle)
	return world.between(middle:offset(-REACH, -REACH), middle:offset(REACH, REACH))
end

local areas, dry = {}, {}
for number, middle in ipairs(MIDDLES) do
	areas[number] = { middle.x - REACH - 1, middle.y - REACH - 1, middle.x + REACH + 1, middle.y + REACH + 1, middle.z }
end

-- The places without lava of a room, as they are first asked for.
local function dry_places(number)
	if not dry[number] then
		dry[number] = {}
		for _, place in ipairs(around(MIDDLES[number])) do
			if is_dry(place) then
				table.insert(dry[number], place)
			end
		end
	end
	return dry[number]
end

-- The same place in the next room or, where there is lava, the closest without.
local function same_place(place, number)
	local from, to = MIDDLES[number], MIDDLES[number + 1]
	local across, down = place.x - from.x, place.y - from.y
	local best, closest
	for _, other in ipairs(dry_places(number + 1)) do
		local away = math.max(math.abs(other.x - to.x - across), math.abs(other.y - to.y - down))
		if not closest or away < closest then
			best, closest = other, away
		end
	end
	return best or to
end

local function rise(fight)
	local number = fight.room
	if number >= #MIDDLES then
		return
	end
	for _, place in ipairs(world.between(MIDDLES[number]:offset(-REACH - 1, -REACH - 1), MIDDLES[number]:offset(REACH + 1, REACH + 1))) do
		local tile = world.tile(place)
		local creatures = tile and tile:creatures() or {}
		local chunk = tile and tile:item(CHUNK)
		if chunk or #creatures > 0 then
			local to = same_place(place, number)
			for _, creature in ipairs(creatures) do
				creature:teleport(to)
			end
			while chunk do
				chunk:move_to(to)
				chunk = tile:item(CHUNK)
			end
		end
	end
	fight.room = number + 1
	if number == 1 then
		fight.region:message("The lava is rising!")
	end
end

-- So many chunks have to be in the crucible before the time is over.
local function wave_of_fire(needed, seconds)
	return {
		waits = true,
		run = function(fight)
			fight.burnt = 0
			fight.region:message(("Throw %d chunks of magma into the crucible! You have %d seconds."):format(needed, seconds))
			local free = dry_places(fight.room)
			for _ = 1, needed + math.random(0, 2) do
				local fire = world.monster(FIRE, free[math.random(#free)])
				if fire then
					world.effect(fire:position(), "fire area")
				end
			end
			fight:later(seconds, function()
				if fight.burnt >= needed then
					fight:advance()
				else
					fight:stop()
				end
			end)
		end,
	}
end

local lava
lava = fights.new({
	region = world.region({ areas = areas, keeps_monsters = true }),
	exit = at(33371, 31955, 15),
	every = { { RISES_EVERY, rise } },
	stages = {
		{
			clears = true, lasts = DOOR_OPEN,
			run = function(fight) fight.room = 1 end,
		},
		wave_of_fire(6, 60),
		wave_of_fire(5, 50),
		wave_of_fire(4, 40),
		{ says = "The crucible is full! Hold on a little longer.", lasts = 30 },
	},
	ended = function(fight, won)
		turn_off(lava_machines)
		local to = won and AFTER_THE_LAVA or fight.exit
		for _, player in ipairs(fight.region:players()) do
			player:teleport(to)
			world.effect(to, "teleport")
			if won then
				player:achieve("Go with da Lava Flow")
			else
				player:message("You did not feed the crucible in time.")
			end
		end
		for number in ipairs(MIDDLES) do
			for _, place in ipairs(dry_places(number)) do
				while places.take(CHUNK, place) do end
			end
		end
	end,
})

on.use({
	type = CHUNK, far = true,
	run = function(use)
		local target = use.target
		if not target or not target:is_item() or target:type() ~= CRUCIBLE then
			return false
		end
		local place = target:position()
		if not lava:is_on() or not place or not lava.region:contains(place) then
			return use.player:refuse("Sorry, not possible.")
		end
		use.item:remove(1)
		lava.burnt = (lava.burnt or 0) + 1
		world.effect(place, "fire area")
	end,
})

hall({
	fight = lava, machines = lava_machines, side = "far west", needs = "AccessTeleport2",
	teleport = at(33369, 31955, 15), to = MIDDLES[1],
})

------------------------------------------------------------- Professor Maxxen

local maxxen_machines = {
	at(33607, 32031, 15), at(33629, 32043, 15), at(33619, 32055, 15), at(33670, 32033, 15),
	at(33650, 32068, 15), at(33610, 32094, 15), at(33642, 32082, 15), at(33673, 32095, 15),
}

-- The corners, in the order they come to life, and how long after the one
-- before; the first one after the professor.
local GENERATOR, PULSE = "Glooth-Generator", "Energy Pulse"
local CORNERS = {
	{ at(33708, 32051, 15), 60 }, { at(33714, 32051, 15), 35 }, { at(33714, 32042, 15), 30 }, { at(33708, 32042, 15), 25 },
}
local SEES, CHARGES_FOR = 7, 14

local function is_near(fight, place)
	for _, player in ipairs(fight.region:players()) do
		local where = player:position()
		if math.max(math.abs(where.x - place.x), math.abs(where.y - place.y)) <= SEES then
			return true
		end
	end
	return false
end

-- It only charges once it sees someone.
local function watch(fight, generator)
	if not generator:exists() or generator:health() <= 0 then
		return
	elseif not is_near(fight, generator:position()) then
		return fight:later(1, function() watch(fight, generator) end)
	end
	generator:roar("THE GLOOTH GENERATOR CHARGES UP FOR A LETHAL EXPLOSION!")
	fight:later(CHARGES_FOR, function()
		if generator:exists() and generator:health() > 0 then
			local place = generator:position()
			generator:roar("The fully charged generator explodes in a blast!")
			generator:vanish()
			world.monster(PULSE, place)
		end
	end)
end

local function generators(fight, corner)
	local place, wait = unpack(CORNERS[corner])
	fight:later(wait, function()
		fight:spawn({ GENERATOR, at = { place }, born = function(generator) watch(fight, generator) end })
		generators(fight, corner % #CORNERS + 1)
	end)
end

local maxxen
maxxen = room_of({
	machines = maxxen_machines,
	region = world.region({ areas = { { 33700, 32037, 33722, 32056, 15 } }, keeps_monsters = true }),
	spawns_in = world.region({ areas = { { 33704, 32041, 33718, 32053, 15 } } }),
	exit = at(33661, 32058, 15), warning = 1,
	way = at(33718, 32047, 15), beyond = at(33707, 32107, 15),
	stages = {
		{ clears = true, says = "Prepare yourself! You have ten minutes.", lasts = DOOR_OPEN },
		waves(3, 30, { { "Glooth Golem", amount = 4 } }),
		{
			waits = true,
			monsters = {
				{ "Professor Maxxen", at = { at(33711, 32046, 15) }, when = goes_on("death", function() return maxxen end) },
				{ "Glooth Masher", amount = 1 }, { "Glooth Slasher", amount = 1 }, { "Glooth Trasher", amount = 1 },
			},
			run = function(fight) generators(fight, 1) end,
		},
	},
})

hall({
	fight = maxxen, machines = maxxen_machines, side = "east", needs = "AccessTeleport3",
	teleport = at(33662, 32060, 15), to = at(33711, 32052, 15),
})

------------------------------------------------- the reward and the shortcuts

findings.add({
	position = at(33707, 32096, 15),
	quest = QUEST .. "Reward",
	inside = 2853,
	gives = {
		{ 21897, 1 }, -- glooth glider blueprint
		{ 21203, 4 }, -- glooth bag
		{ 3035, 5 }, -- platinum coin
		{ 836, 1 }, -- walnut
	},
	found = "You have found a bag. There are secret codes written on the box: they are for the teleports of the first hall.",
	empty = "The box is empty.",
	taken = function(player) player:achieve("The Professor's Nut") end,
})

for _, shortcut in ipairs({
	{ at(33714, 31930, 14), at(33740, 31940, 15) },
	{ at(33716, 31930, 14), at(33534, 31955, 15) },
	{ at(33718, 31930, 14), AFTER_THE_LAVA },
}) do
	passages.open({
		position = shortcut[1], to = shortcut[2],
		may = function(player)
			return player:quest(QUEST .. "Reward") > 0, "You don't know the codes of this teleport."
		end,
		passed = function(player) player:message("You use the secret codes you've read on Maxxen's box.") end,
	})
end

passages.open({
	position = at(33714, 32101, 15), to = at(33623, 31901, 6),
	passed = function(player) player:say("Slurp!") end,
})
