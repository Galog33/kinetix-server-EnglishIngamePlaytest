-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The server itself.
local BOOK = 2819

on.say({
	words = "/openserver",
	access = "god",
	about = "Lets everyone in.",
	run = function(player)
		world.set_gate("open")
		player:message("Server is now open.", "administrator")
	end,
})

on.say({
	words = "/closeserver",
	access = "god",
	about = "Lets only the staff in. It may also save and end, or tell of maintenance.",
	takes = { { "how", "choice", of = { "closed", "maintenance", "shutdown" }, otherwise = "closed" } },
	run = function(player, given)
		if given.how == "shutdown" then
			return world.shut_down()
		end
		world.set_gate(given.how)
		player:message(given.how == "closed" and "Server is now closed." or "Server is set to maintenance mode.", "administrator")
	end,
})

local again -- the next save asked by "/save minutes"

local function save_every(minutes)
	again = after(minutes * 60 * 1000, function()
		world.save_everyone()
		save_every(minutes)
	end)
end

on.say({
	words = "/save",
	access = "god",
	about = "Saves everyone now, or again after so many minutes; 0 ends that.",
	takes = { { "minutes", "number", most = 1440, optional = true } },
	run = function(player, given)
		if given.minutes then
			if again then
				cancel(again)
				again = nil
			end
			if given.minutes > 0 then
				save_every(given.minutes)
			end
			return player:message(given.minutes > 0 and ("Everyone will be saved every %d minutes."):format(given.minutes)
				or "The repeated save has ended.", "administrator")
		end
		world.save_everyone()
		player:message("Server has been saved.", "administrator")
	end,
})

on.say({
	words = "/clean",
	access = "gamemaster",
	about = "Takes away what lies on the ground.",
	run = function(player)
		player:message(("Cleaned %d items from the map."):format(world.clean()), "administrator")
	end,
})

on.say({
	words = "/countmonsters",
	access = "gamemaster",
	about = "Tells how many monsters are in the world.",
	run = function(player)
		player:message(("There are %d monsters in the world."):format(world.monster_count()), "administrator")
	end,
})

on.say({
	words = "/raid",
	access = "god",
	about = "Starts a raid.",
	takes = { { "name", "text" } },
	run = function(player, given)
		player:message(world.start_raid(given.name) or "Raid started.", "administrator")
	end,
})

local function when(raid)
	if raid.running then
		return "now"
	elseif not raid.startsIn then
		return "only when called"
	end
	return date("%Y-%m-%d %H:%M", time() + raid.startsIn)
end

on.say({
	words = "/listraid",
	access = "god",
	about = "Lists the raids with some letters, and when they come.",
	takes = { { "letters", "text", otherwise = "" } },
	run = function(player, given)
		local lines = {}
		for _, raid in ipairs(world.raids()) do
			if raid.name:lower():find(given.letters:lower(), 1, true) then
				lines[#lines + 1] = raid.name .. ": " .. when(raid)
			end
		end
		table.sort(lines)
		player:show_text(BOOK, #lines > 0 and table.concat(lines, "\n") or "No such raid exists.")
	end,
})

-- What to do with a marked area of the map.
local by_zone = {
	["goto"] = function(player, zone)
		local places = zone.places()
		if #places == 0 then
			return "It has no place to go to."
		end
		player:teleport(places[math.random(#places)])
	end,
	size = function(_, zone)
		return ("It has %d tiles."):format(#zone.places())
	end,
	listPlayers = function(_, zone)
		local names = {}
		for index, it in ipairs(zone.creatures("player")) do
			names[index] = it:name()
		end
		return #names > 0 and "Players: " .. table.concat(names, ", ") .. "." or "Nobody is there."
	end,
}
for word, kind in pairs({ Players = "player", Monsters = "monster", Npcs = "npc" }) do
	by_zone["count" .. word] = function(_, zone)
		return ("%s: %d."):format(word, #zone.creatures(kind))
	end
	by_zone[(kind == "player" and "kick" or "remove") .. word] = function(_, zone)
		zone.empty(kind)
		return word .. " are gone from there."
	end
end

local actions = { "list" }
for name in pairs(by_zone) do
	actions[#actions + 1] = name
end
table.sort(actions)

on.say({
	words = "/zones",
	access = "god",
	about = "Lists the marked areas of the map, or does something with one.",
	takes = { { "action", "choice", of = actions }, { "zone", "text", otherwise = "" } },
	run = function(player, given)
		local zones = world.zones()
		if given.action == "list" then
			local names = {}
			for name in pairs(zones) do
				if name:lower():find(given.zone:lower(), 1, true) then
					names[#names + 1] = name
				end
			end
			table.sort(names)
			return player:show_text(BOOK, #names > 0 and table.concat(names, "\n") or "There is no such zone.")
		elseif not zones[given.zone] then
			return player:refuse("There is no such zone.")
		end
		local told = by_zone[given.action](player, zones[given.zone])
		if told then
			player:message(told)
		end
	end,
})
