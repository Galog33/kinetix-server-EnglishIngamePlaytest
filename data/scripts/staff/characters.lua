-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What a god gives to characters or corrects in them.
local MOST_LEVELS = 1000

on.say({
	words = "/addskill",
	access = "god",
	about = "Gives levels, or levels of a skill.",
	takes = {
		{ "player", "player" },
		{ "skill", "choice", of = { "level", "magic", "fist", "club", "sword", "axe", "distance", "shielding", "fishing" } },
		{ "amount", "number", least = 1, most = MOST_LEVELS, otherwise = 1 },
	},
	run = function(player, given)
		local gained = given.player:raise(given.skill, given.amount)
		if gained == 0 then
			return player:refuse(("%s gained no %s levels. The skill may be at its limit or training unavailable."):format(given.player:name(), given.skill))
		end
		player:message(("%s gained %d of %s."):format(given.player:name(), gained, given.skill))
	end,
})

on.say({
	words = "/addmount",
	access = "god",
	about = "Gives a mount, by its name or number, or all of them.",
	takes = { { "player", "player" }, { "mount", "text" } },
	run = function(player, given)
		local new = given.player:receive_mounts(given.mount ~= "all" and given.mount or nil)
		if not new then
			return player:refuse("There is no such mount.")
		end
		player:message(("%s received %d new mounts."):format(given.player:name(), new))
	end,
})

on.say({
	words = "/addaddon",
	access = "god",
	about = "Gives an outfit, by its name or look, or all of them, with addons (3 is both).",
	takes = { { "player", "player" }, { "outfit", "text" }, { "addons", "number", most = 3, otherwise = 3 } },
	run = function(player, given)
		local count = given.player:receive_outfits(given.outfit ~= "all" and given.outfit or nil, given.addons)
		if not count then
			return player:refuse("There is no such outfit.")
		end
		player:message(("%s has %s now."):format(given.player:name(), given.outfit == "all" and "every outfit" or "that outfit"))
	end,
})

on.say({
	words = "/addtitle",
	access = "god",
	about = "Gives a title, by its number.",
	takes = { { "player", "player" }, { "title", "number", least = 1, most = 255 } },
	run = function(player, given)
		if not given.player:give_title(given.title) then
			return player:refuse("There is no such title, or it is only for who deserves it.")
		end
		player:message(("%s received the title."):format(given.player:name()))
	end,
})

on.say({
	words = "/settitle",
	access = "god",
	about = "Shows one of the titles a player has; 0 for none.",
	takes = { { "player", "player" }, { "title", "number", most = 255 } },
	run = function(player, given)
		if given.player:show_title(given.title) == false then
			return player:refuse("It does not have that title.")
		end
		player:message("Done.")
	end,
})

on.say({
	words = "/addbadge",
	access = "god",
	about = "Gives a badge, by its number.",
	takes = { { "player", "player" }, { "badge", "number", least = 1, most = 65535 } },
	run = function(player, given)
		if not given.player:give_badge(given.badge) then
			return player:refuse("There is no such badge, or it has it.")
		end
		player:message(("%s received the badge."):format(given.player:name()))
	end,
})

for word, gives in pairs({ ["/addachievement"] = true, ["/removeachievement"] = false }) do
	on.say({
		words = word,
		access = "god",
		about = (gives and "Gives" or "Takes back") .. " an achievement, by its name or number.",
		takes = { { "player", "player" }, { "achievement", "text" } },
		run = function(player, given)
			local name = world.achievement(given.achievement)
			if not name then
				return player:refuse("There is no such achievement.")
			end
			local other = given.player
			if gives and other:achieve(name) or not gives and other:lose_achievement(name) then
				return player:message(('"%s" was %s %s.'):format(name, gives and "given to" or "taken from", other:name()))
			end
			player:refuse(gives and "It already has that achievement." or "It does not have that achievement.")
		end,
	})
end

on.say({
	words = "/checkachievements",
	access = "god",
	about = "Lists the achievements of a player.",
	takes = { { "player", "player" } },
	run = function(player, given)
		local names = given.player:achievements()
		player:show_notice(#names > 0 and table.concat(names, "\n") or "None yet.")
	end,
})

on.say({
	words = "/resetcd",
	access = "god",
	about = "Lets a player, or you, cast every spell again.",
	takes = { { "player", "player", otherwise = "oneself" } },
	run = function(_, given)
		given.player:end_spell_waits()
	end,
})

on.say({
	words = "/clearcooldown",
	access = "god",
	about = "Lets a player, or you, fight a boss again.",
	takes = { { "boss", "monster" }, { "player", "player", otherwise = "oneself" } },
	run = function(player, given)
		if not given.player:end_boss_wait(given.boss) then
			return player:refuse("That is no boss with a wait.")
		end
		player:message(("%s may fight %s again."):format(given.player:name(), given.boss))
	end,
})

on.say({
	words = "/proficiency",
	access = "god",
	about = "Gives experience to the weapon you hold.",
	takes = { { "experience", "number", least = 1, most = 2 ^ 31 - 1 } },
	run = function(player, given)
		if not player:study_weapon(given.experience) then
			return player:refuse("You hold no weapon that can learn more.")
		end
		player:message(("Added %d experience to your weapon."):format(given.experience))
	end,
})

on.say({
	words = "/hireling",
	access = "god",
	about = "Gives you a hireling.",
	takes = { { "name", "text", optional = true }, { "sex", "choice", of = { "male", "female" }, otherwise = "male" } },
	run = function(player, given)
		if not player:hire(given.name or "Hireling " .. player:name(), given.sex == "male") then
			return player:refuse("You cannot have one more.")
		end
		world.effect(player:position(), "green magic")
	end,
})

on.say({
	words = "/clearhirelingstats",
	access = "god",
	about = "Takes the skills and outfits hirelings learned.",
	takes = { { "player", "player", otherwise = "oneself" } },
	run = function(player, given)
		given.player:reset_hirelings()
		world.effect(player:position(), "green magic")
	end,
})

on.say({
	words = "/owner",
	access = "god",
	about = "Gives the house you are in to a player, or takes it from who has it.",
	takes = { { "player", "text", optional = true } },
	run = function(player, given)
		local other
		if given.player and given.player:lower() ~= "none" then
			other = world.player_named(given.player)
			if not other then
				return player:refuse("A player with this name is not online.")
			end
		end
		if not world.tile(player:position()):give_house(other) then
			return player:refuse("You are not inside a house.")
		end
		player:message(other and ("The house is of %s now."):format(other:name()) or "The house is of nobody now.")
	end,
})
