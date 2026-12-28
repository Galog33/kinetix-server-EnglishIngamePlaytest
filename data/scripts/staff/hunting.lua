-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Bestiary, bosstiary, charms and the forge.
local MOST = 1000000
local MOST_DUST = 65535

-- Commands about points of a player that differ in the function only.
local function add(word, name, about, run)
	on.say({
		words = word,
		access = "god",
		about = about,
		takes = { { "player", "player" }, { "amount", "number", least = 1, most = MOST } },
		run = function(player, given)
			run(given.player, given.amount)
			player:message(("%s received %d %s."):format(given.player:name(), given.amount, name))
			world.effect(given.player:position(), "holy")
		end,
	})
end

add("/addcharms", "charm points", "Gives points for charms.", function(player, amount)
	player:give_charm_points(amount)
end)
add("/addminorcharms", "minor charm echoes", "Gives echoes for minor charms.", function(player, amount)
	player:give_charm_points(0, amount)
end)

local function change(word, about, done, run)
	on.say({
		words = word,
		access = "god",
		about = about,
		takes = { { "player", "player", otherwise = "oneself" } },
		run = function(player, given)
			run(given.player)
			player:message(("%s %s."):format(given.player:name(), done))
			world.effect(given.player:position(), "holy")
		end,
	})
end

change("/resetcharms", "Takes back charms and returns their points.", "has no charms now", function(player)
	player:reset_charms()
end)
change("/charmexpansion", "Gives the charm expansion.", "has the charm expansion", function(player)
	player:expand_charms()
end)
change("/charmrunes", "Gives every charm.", "has every charm", function(player)
	player:open_charms()
end)

on.say({
	words = "/setbestiary",
	access = "god",
	about = "Counts kills of a monster, or of all that the bestiary has.",
	takes = {
		{ "player", "player" },
		{ "monster", "text" },
		{ "amount", "number", least = 1, most = MOST },
	},
	run = function(player, given)
		local all = given.monster:lower() == "all"
		if not all and not world.is_counted(given.monster) then
			return player:refuse("This monster has no bestiary.")
		end
		given.player:count_kills(not all and given.monster or nil, given.amount)
		player:message(("%d kills of %s were counted for %s."):format(
			given.amount, all and "every monster" or given.monster, given.player:name()))
	end,
})

on.say({
	words = "/addbosskill",
	access = "god",
	about = "Counts kills of a boss for the bosstiary.",
	takes = {
		{ "kills", "number", least = 1, most = MOST },
		{ "boss", "monster" },
		{ "player", "player", otherwise = "oneself" },
	},
	run = function(player, given)
		if not world.is_counted(given.boss) then
			return player:refuse("This boss is not in the bosstiary.")
		end
		given.player:count_kills(given.boss, given.kills)
		player:message(("%d kills of %s were counted for %s."):format(given.kills, given.boss, given.player:name()))
	end,
})

-- { what "/setdusts" and the others do to the dust it has }
local dusts = {
	["/setdusts"] = { "Sets the dust of a player.", function(_, amount) return amount end },
	["/adddusts"] = { "Gives dust to a player.", function(has, amount) return has + amount end },
	["/removedusts"] = { "Takes dust from a player.", function(has, amount) return has - amount end },
}
for word, it in pairs(dusts) do
	on.say({
		words = word,
		access = "god",
		about = it[1],
		takes = { { "player", "player" }, { "amount", "number", most = MOST_DUST } },
		run = function(player, given)
			local has, limit = given.player:dust()
			local dust = math.max(0, math.min(it[2](has, given.amount), limit))
			given.player:set_dust(dust)
			player:message(("%s has %d of %d dust now."):format(given.player:name(), dust, limit))
		end,
	})
end

on.say({
	words = "/getdusts",
	access = "god",
	about = "Tells how much dust a player has.",
	takes = { { "player", "player", otherwise = "oneself" } },
	run = function(player, given)
		player:message(("%s has %d of %d dust."):format(given.player:name(), given.player:dust()))
	end,
})

on.say({
	words = "/adddustlevel",
	access = "god",
	about = "Lets a player keep more dust.",
	takes = { { "player", "player" }, { "amount", "number", least = 1, most = MOST_DUST } },
	run = function(player, given)
		local _, limit = given.player:dust()
		limit = math.min(limit + given.amount, MOST_DUST)
		given.player:set_dust_limit(limit)
		player:message(("%s may keep %d dust now."):format(given.player:name(), limit))
	end,
})

on.say({
	words = "/setfiendish",
	access = "god",
	about = "Makes the monster in front of you fiendish.",
	run = function(player)
		local tile = world.tile(player:position():ahead(player:direction()))
		local monster = tile and tile:creatures()[1]
		if not (monster and monster:is_monster() and monster:become_fiendish()) then
			return player:refuse("There is no monster there that can be fiendish.")
		end
	end,
})

on.say({
	words = "/openforge",
	access = "god",
	about = "Opens the forge.",
	run = function(player)
		player:open("forge")
	end,
})

-- For trying a fight without winning the ones before it.
on.say({
	words = "/bossdifficulty",
	access = "god",
	about = "Opens the difficulties of a boss up to three above the one you tell.",
	takes = { { "player", "player" }, { "boss", "monster" }, { "beaten", "number", least = 0, most = 65000 } },
	run = function(player, given)
		local highest = given.player:open_difficulty(given.boss, given.beaten)
		if not highest then
			return player:refuse("This boss has no difficulties.")
		end
		player:message(("%s may choose up to difficulty %d of %s."):format(given.player:name(), highest, given.boss))
	end,
})
