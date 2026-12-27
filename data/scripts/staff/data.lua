-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What scripts keep about a player: by number, as quests of Canary do, or by
-- name. Meant for who tests scripts.
local BOOK = 2819
local MOST_LINES = 300

on.say({
	words = "/getstorage",
	access = "gamemaster",
	about = "Tells a number that quests keep about a player.",
	takes = { { "player", "player" }, { "number", "number", most = 2 ^ 32 - 1 } },
	run = function(player, given)
		player:message(("%d of %s is %d."):format(given.number, given.player:name(), given.player:storage(given.number)))
	end,
})

on.say({
	words = "/setstorage",
	access = "god",
	about = "Changes a number that quests keep about a player.",
	takes = {
		{ "number", "number", most = 2 ^ 32 - 1 },
		{ "value", "number", least = -1, most = 2 ^ 31 - 1, otherwise = 1 },
		{ "player", "player", otherwise = "oneself" },
	},
	run = function(player, given)
		given.player:set_storage(given.number, given.value)
		player:message(("%d of %s is %d now."):format(given.number, given.player:name(), given.value))
	end,
})

on.say({
	words = "/getkv",
	access = "god",
	about = "Tells what is kept about a player by a name.",
	takes = { { "name", "text" }, { "player", "player", otherwise = "oneself" } },
	run = function(player, given)
		player:message(("%s of %s is %s."):format(given.name, given.player:name(), tostring(given.player:data(given.name))))
	end,
})

on.say({
	words = "/getallkv",
	access = "god",
	about = "Lists all that is kept about a player by name.",
	takes = { { "player", "player", otherwise = "oneself" } },
	run = function(player, given)
		local names, lines = given.player:data_names(), {}
		table.sort(names)
		for index = 1, math.min(#names, MOST_LINES) do
			lines[index] = names[index] .. " = " .. tostring(given.player:data(names[index]))
		end
		if #names > MOST_LINES then
			lines[#lines + 1] = ("and %d more."):format(#names - MOST_LINES)
		end
		player:show_text(BOOK, #lines > 0 and table.concat(lines, "\n") or "Nothing is kept.")
	end,
})

-- Only these: the value is never run as code.
local function parsed(text)
	if text == "nil" then
		return nil
	elseif text == "true" or text == "false" then
		return text == "true"
	end
	return tonumber(text:match("^-?%d+%.?%d*$")) or text
end

on.say({
	words = "/setkv",
	access = "god",
	about = "Keeps a number, true, false or a text about a player; nil forgets it.",
	takes = { { "name", "text", longest = 128 }, { "value", "text" }, { "player", "player", otherwise = "oneself" } },
	run = function(player, given)
		local value = parsed(given.value)
		given.player:set_data(given.name, value)
		player:message(("%s of %s is %s now."):format(given.name, given.player:name(), tostring(value)))
	end,
})
