-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Looks, effects and sounds, to see them in the game.
local MOST_LIGHT, LIGHT_LASTS = 15, 3600
local MISSILE_REACH = 7

on.say({
	words = "/looktype",
	access = "gamemaster",
	about = "Makes you look like something, by its number.",
	takes = { { "look", "number", least = 1, most = 65535 } },
	run = function(player, given)
		if not world.is_look(given.look) then
			return player:refuse("There is no such look.")
		end
		player:set_look(given.look)
	end,
})

on.say({
	words = "/getlook",
	access = "gamemaster",
	about = "Tells how someone looks, as the lists of outfits write it.",
	takes = { { "name", "creature" } },
	run = function(player, given)
		local look = given.name:outfit()
		player:message(("{ look = %d, head = %d, body = %d, legs = %d, feet = %d, addons = %d, mount = %d }"):format(
			look.lookType, look.lookHead or 0, look.lookBody or 0, look.lookLegs or 0, look.lookFeet or 0,
			look.lookAddons or 0, look.lookMount or 0), "hotkey")
	end,
})

on.say({
	words = "/setlight",
	access = "gamemaster",
	about = "Makes you shine for an hour.",
	takes = {
		{ "color", "number", most = 255 },
		{ "strength", "number", least = 1, most = MOST_LIGHT, otherwise = 4 },
	},
	run = function(player, given)
		player:shine({ level = given.strength, color = given.color, lasts = LIGHT_LASTS })
	end,
})

on.say({
	words = "/effect",
	access = "gamemaster",
	about = "Shows an effect where you are.",
	takes = { { "effect", "number", least = 1, most = 65535 } },
	run = function(player, given)
		world.effect(player:position(), given.effect)
	end,
})

on.say({
	words = "/distanceeffect",
	access = "gamemaster",
	about = "Throws a missile ahead of you.",
	takes = { { "missile", "number", least = 1, most = 65535 } },
	run = function(player, given)
		local from = player:position()
		local to = from
		for _ = 1, MISSILE_REACH do
			to = to:ahead(player:direction())
		end
		if world.tile(to) then
			world.missile(from, to, given.missile)
		end
	end,
})

local function sounds(word, about, play)
	on.say({
		words = word,
		access = "god",
		about = about,
		takes = {
			{ "sound", "number", least = 1, most = 65535 },
			{ "other", "number", least = 1, most = 65535, optional = true },
		},
		run = function(player, given)
			play(player, given.sound)
			if given.other then
				play(player, given.other)
			end
		end,
	})
end

sounds("/areasound", "Plays a sound for those around.", function(player, sound)
	world.sound(player:position(), sound)
end)
sounds("/internalsound", "Plays a sound for you alone.", function(player, sound)
	world.sound(player:position(), sound, player)
end)
sounds("/globalsound", "Plays a sound for everyone.", function(_, sound)
	for _, other in ipairs(world.players()) do
		world.sound(other:position(), sound, other)
	end
end)

for word, kind in pairs({ ["/ambientsound"] = "ambient", ["/musicsound"] = "music" }) do
	on.say({
		words = word,
		access = "god",
		about = ("Plays a sound as %s; 0 ends it."):format(kind == "music" and "music" or "the one of the place"),
		takes = { { "sound", "number", most = 65535 } },
		run = function(player, given)
			player:play(kind, given.sound)
		end,
	})
end
