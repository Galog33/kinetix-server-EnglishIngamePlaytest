-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- How the staff moves about, and moves others.
local MOST_STEPS = 100
local PORTAL = 35502

local function go(player, at)
	if not world.tile(at) then
		return player:refuse("There is no place like that.")
	end
	player:teleport(at)
	if not player:is_hidden() then
		world.effect(at, "teleport")
	end
end

-- Who each one went to last, to go to the next one.
local last = {}

local function go_to_next(player, what, list)
	if #list == 0 then
		return player:refuse(("There is no %s right now."):format(what))
	end
	table.sort(list, function(one, other)
		return one:number() < other:number()
	end)
	local mine = last[player:character()]
	local chosen = 1
	if mine and mine.what == what:lower() then
		for index, creature in ipairs(list) do
			if creature:number() > mine.number then
				chosen = index
				break
			end
		end
	end
	last[player:character()] = { what = what:lower(), number = list[chosen]:number() }
	player:teleport(list[chosen]:position())
	player:message(("%s, %d of %d."):format(list[chosen]:name(), chosen, #list))
end

on.logout(function(player)
	last[player:character()] = nil
end)

local function fiendish()
	local list = {}
	for index, it in ipairs(world.fiendish()) do
		list[index] = it.creature
	end
	return list
end

on.say({
	words = "/goto",
	access = "gamemaster",
	about = "Takes you to someone. Again, to the next one with that name.",
	takes = { { "name", "text" } },
	run = function(player, given)
		local name = given.name:lower()
		if name == "fiendish" then
			return go_to_next(player, "fiendish monster", fiendish())
		elseif name == "influenced" then
			return go_to_next(player, "influenced monster", world.influenced())
		end
		go_to_next(player, given.name, world.creatures_named(given.name))
	end,
})

on.say({
	words = "/fiendish",
	access = "gamemaster",
	about = "Takes you to a fiendish monster.",
	run = function(player)
		go_to_next(player, "fiendish monster", fiendish())
	end,
})

on.say({
	words = "/influenced",
	access = "gamemaster",
	about = "Takes you to an influenced monster.",
	run = function(player)
		go_to_next(player, "influenced monster", world.influenced())
	end,
})

on.say({
	words = "/c",
	access = "gamemaster",
	about = "Brings someone to you.",
	takes = { { "name", "creature", below = true } },
	run = function(player, given)
		local other = given.name
		local from = other:position()
		local at = other:free_place(player:position())
		if not at or not other:teleport(at) then
			return player:refuse(("You cannot bring %s here."):format(other:name()))
		elseif not (other:is_player() and other:is_hidden()) then
			world.effect(from, "poff")
			world.effect(at, "teleport")
		end
	end,
})

on.say({
	words = "/t",
	access = "gamemaster",
	about = "Sends a player, or you, to the temple of its town.",
	takes = { { "player", "player", otherwise = "oneself", below = true } },
	run = function(player, given)
		local other = given.player
		local temple = other:temple()
		if not temple then
			return player:refuse("Its town has no temple.")
		end
		other:teleport(temple)
		world.effect(temple, "holy area")
		if other ~= player then
			other:message("You have been teleported to your temple.", "status")
			player:message(("You have teleported %s to the temple."):format(other:name()), "status")
		end
	end,
})

on.say({
	words = "/town",
	access = "gamemaster",
	about = "Takes you to the temple of a town, by its name or number.",
	takes = { { "town", "text" } },
	run = function(player, given)
		local town = world.town(given.town)
		if not town then
			return player:refuse("There is no such town.")
		end
		go(player, town.temple)
	end,
})

on.say({
	words = { "/pos", "!pos" },
	access = "gamemaster",
	about = "Tells where you are, or takes you to a position.",
	takes = { { "position", "position", optional = true } },
	run = function(player, given)
		if given.position then
			return go(player, given.position)
		end
		local at = player:position()
		player:message(("Your current position is: %d, %d, %d."):format(at.x, at.y, at.z))
	end,
})

on.say({
	words = "/a",
	access = "gamemaster",
	about = "Takes you some tiles ahead.",
	takes = { { "steps", "number", least = 1, most = MOST_STEPS } },
	run = function(player, given)
		local at = player:position()
		for _ = 1, given.steps do
			at = at:ahead(player:direction())
		end
		if at.x < 0 or at.y < 0 or at.x > 65535 or at.y > 65535 then
			return player:refuse("There is no place like that.")
		end
		go(player, at)
	end,
})

for word, step in pairs({ ["/up"] = -1, ["/down"] = 1 }) do
	on.say({
		words = word,
		access = "gamemaster",
		about = ("Takes you one floor %s."):format(step < 0 and "up" or "down"),
		run = function(player)
			local at = player:position():offset(0, 0, step)
			if at.z < 0 or at.z > 15 then
				return player:refuse("There is no place like that.")
			end
			go(player, at)
		end,
	})
end

on.say({
	words = "/gotohouse",
	access = "god",
	about = "Takes you to the door of the house of a player, or of yours.",
	takes = { { "player", "player", otherwise = "oneself" } },
	run = function(player, given)
		local door = given.player:house_exit()
		if not door then
			return player:refuse("There is no house.")
		end
		go(player, door)
	end,
})

on.say({
	words = { "/teleport", "/tp" },
	access = "gamemaster",
	about = "Makes a teleport in front of you that leads to a position.",
	takes = { { "position", "position" } },
	run = function(player, given)
		if not world.tile(given.position) then
			return player:refuse("There is no place like that.")
		end
		local portal, reason = world.create(PORTAL, 1, player:position():ahead(player:direction()))
		if not portal then
			return player:refuse(reason)
		end
		portal:lead_to(given.position)
		player:message(("It leads to %d, %d, %d."):format(given.position.x, given.position.y, given.position.z))
	end,
})
