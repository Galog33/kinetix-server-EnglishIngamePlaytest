-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What a player asks about the world and about itself.
local presence = include("presence")

local BOOK, SCROLL = 639, 34266 -- the texts show as written on them
local PER_LINE = 10

on.say({
	words = "!commands",
	about = "Shows this list.",
	run = function(player)
		local lines = { "Available commands:" }
		for _, it in ipairs(world.commands(player:rank())) do
			lines[#lines + 1] = it.about ~= "" and it.usage .. "\n  " .. it.about or it.usage
		end
		player:show_text(BOOK, table.concat(lines, "\n\n"))
	end,
})

-- "EK" for an elite knight.
local initials = {}
local function initials_of(vocation)
	if not initials[vocation] then
		local short = ""
		for word in world.vocation(vocation).name:gmatch("%a+") do
			short = short .. word:sub(1, 1):upper()
		end
		initials[vocation] = short
	end
	return initials[vocation]
end

on.say({
	words = "!online",
	about = "Tells who is in the world.",
	run = function(player)
		local groups = { active = {}, idle = {}, training = {} }
		local players = presence.seen_by(player)
		for _, other in ipairs(players) do
			table.insert(groups[presence.of(other)], ("%s [%d|%s]"):format(other:name(), other:level(), initials_of(other:vocation())))
		end
		player:message(("%d players online | Training: %d | Idle: %d | Active: %d"):format(
			#players, #groups.training, #groups.idle, #groups.active), "attention")
		for _, name in ipairs({ "training", "idle", "active" }) do
			local prefix = name:sub(1, 1):upper() .. name:sub(2) .. ": "
			for first = 1, #groups[name], PER_LINE do
				local last = math.min(first + PER_LINE - 1, #groups[name])
				player:message(prefix .. table.concat(groups[name], ", ", first, last), "attention")
				prefix = ""
			end
		end
	end,
})

local rates = {
	{ "Experience", "experience" }, { "Magic", "magic" }, { "Fist", "fist" }, { "Club", "club" }, { "Sword", "sword" },
	{ "Axe", "axe" }, { "Distance", "distance" }, { "Shielding", "shielding" }, { "Loot", "loot" }, { "Spawns", "spawns" },
}

on.say({
	words = "!serverinfo",
	about = "Tells how fast you learn here and some rules.",
	run = function(player)
		local lines, mine = { "Rates for you now:", "" }, player:rates()
		for _, it in ipairs(rates) do
			lines[#lines + 1] = ("%s: %sx"):format(it[1], mine[it[2]])
		end
		local days = setting("houseLoseAfterInactivity")
		for _, line in ipairs({
			"", "Rules:", "",
			"Level to buy a house: " .. setting("houseBuyLevel"),
			"A house is lost after: " .. (days > 0 and days .. " days away" or "never"),
			"Protection level: " .. setting("protectionLevel"),
			"World: " .. world.realm(),
			"Kills to a red skull: " .. ("%d in a day, %d in a week, %d in a month"):format(
				setting("dayKillsToRedSkull"), setting("weekKillsToRedSkull"), setting("monthKillsToRedSkull")),
			"Server save: " .. setting("globalServerSaveTime"),
		}) do
			lines[#lines + 1] = line
		end
		player:show_text(SCROLL, table.concat(lines, "\n"))
	end,
})

-- The sun rises at 6:00 and sets at 18:00.
local DAWN, DUSK = 6, 18

on.say({
	words = "!time",
	about = "Tells the hour in the game.",
	run = function(player)
		local hour, minute = world.clock()
		local part = hour >= DAWN and hour < DUSK and "day" or "night"
		player:message(("It is %s, and the time is %d:%02d."):format(part, hour, minute))
	end,
})

on.say({
	words = { "!vip", "!checkvip" },
	about = "Tells how long your premium time still lasts.",
	run = function(player)
		if not player:is_vip() then
			return player:message("You have no premium time.")
		end
		local left = player:premium_until() - time()
		player:message(("You have %d days and %d hours of premium time left."):format(
			math.floor(left / 86400), math.floor(left % 86400 / 3600)))
	end,
})

on.say({
	words = "!position",
	access = "senior tutor",
	about = "Tells where you are.",
	run = function(player)
		local at = player:position()
		player:message(("Your current position is: %d, %d, %d."):format(at.x, at.y, at.z))
	end,
})

-- Read by the server as a potion is drunk.
local NO_FLASKS = "talkaction.potions.flask"

on.say({
	words = "!flask",
	about = "With on, empty flasks of potions are thrown away.",
	takes = { { "on", "choice", of = { "on", "off" } } },
	run = function(player, given)
		local on = given.on == "on"
		player:set_data(NO_FLASKS, on or nil)
		player:message(on and "You will not receive flasks!" or "You will receive flasks.")
		world.effect(player:position(), "red smoke")
	end,
})
