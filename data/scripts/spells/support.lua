-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spells that light the way, make faster, protect and take elsewhere. How to write one: scripts/spells/README.md.
local areas = include("areas")

spell("Light", {
	id = 10, words = "utevo lux", group = "support",
	vocations = { "druid", "knight", "monk", "paladin", "sorcerer" }, level = 8, mana = 20,
	cooldown = 2,
	aim = "self",
	effect = "blue magic",
	light = { level = 6, color = 215, lasts = 370 },
})

spell("Great Light", {
	id = 11, words = "utevo gran lux", group = "support",
	vocations = { "druid", "knight", "monk", "paladin", "sorcerer" }, level = 13, mana = 60,
	cooldown = 2,
	aim = "self",
	effect = "blue magic",
	light = { level = 8, color = 215, lasts = 695 },
})

spell("Ultimate Light", {
	id = 75, words = "utevo vis lux", group = "support",
	vocations = { "druid", "sorcerer" }, level = 26, mana = 140, premium = true,
	cooldown = 2,
	aim = "self",
	effect = "blue magic",
	light = { level = 8, color = 215, lasts = 1990 },
})

local function haste(name, given)
	given.group, given.aim, given.effect = "support", "self", "green magic"
	spell(name, given)
end

haste("Haste", {
	id = 6, words = "utani hur", vocations = { "druid", "knight", "monk", "paladin", "sorcerer" },
	level = 14, mana = 60, cooldown = 2,
	haste = { times = 1.3, plus = 40, lasts = 30 },
})

haste("Strong Haste", {
	id = 39, words = "utani gran hur", vocations = { "druid", "monk", "sorcerer" },
	level = 20, mana = 100, premium = true, cooldown = 2,
	haste = { times = 1.7, plus = 40, lasts = 22 },
})

haste("Charge", {
	id = 131, words = "utani tempo hur", vocations = { "knight" },
	level = 25, mana = 100, premium = true, cooldown = 2,
	haste = { times = 1.9, plus = 40, lasts = 5 },
})

haste("Swift Foot", {
	id = 134, words = "utamo tempo san", vocations = { "paladin" },
	level = 55, mana = 400, premium = true, cooldown = 4,
	second_group = "focus", second_cooldown = 2,
	haste = { times = 1.8, plus = 72, lasts = 10 },
	cast = function(cast)
		-- Who runs hits less.
		cast.player:strengthen({ slot = 0, lasts = 10, times = { dealt = 0.7 } })
	end,
})

spell("Invisible", {
	id = 45, words = "utana vid", group = "support",
	vocations = { "druid", "sorcerer" }, level = 35, mana = 440,
	cooldown = 2,
	aim = "self", effect = "blue magic",
	cast = function(cast)
		if cast.player:swims() then
			return cast:refuse("Sorry, not possible.")
		end
		cast.player:hide(200)
	end,
})

spell("Cancel Invisibility", {
	id = 90, words = "exana ina", group = "support",
	vocations = { "paladin" }, level = 26, mana = 200, premium = true,
	cooldown = 2,
	aim = "self", area = areas.circle3, only_enemies = true,
	effect = "blue magic", cures = "invisibility",
})

spell("Magic Shield", {
	id = 44, words = "utamo vita", group = "support",
	vocations = { "druid", "sorcerer" }, level = 14, mana = 50,
	cooldown = 14,
	aim = "self", effect = "blue magic",
	cast = function(cast)
		local player = cast.player
		-- TibiaWiki "Magic Shield", rounded up. Its Wheel augment was replaced in 2026.
		local level = player:level()
		local amount = math.ceil(7 * player:magic_level() + 7.6 * level + math.max(300, 0.4 * level))
		player:shield(math.min(player:max_mana(), amount), 180)
	end,
})

spell("Cancel Magic Shield", {
	id = 245, words = "exana vita", group = "support",
	vocations = { "druid", "sorcerer" }, level = 14, mana = 50, premium = true,
	cooldown = 2,
	aim = "self", effect = "blue magic",
	cast = function(cast)
		cast.player:end_shield()
	end,
})

spell("Challenge", {
	id = 93, words = "exeta res", group = "support",
	vocations = { "elite knight" }, level = 20, mana = 40, premium = true,
	cooldown = 2,
	aim = "self", area = areas.square1, only_enemies = true,
	effect = "blue magic",
	reached = function(player, other)
		if other:is_monster() then
			player:challenge(other)
		end
	end,
})

spell("Balanced Brawl", {
	id = 280, words = "exori mas res", group = "support",
	vocations = { "monk" }, level = 175, mana = 80, premium = true,
	cooldown = 10,
	aim = "ahead", area = areas.brawl, only_enemies = true,
	effect = "blue magic",
	reached = function(_, other)
		if other:is_monster() then
			other:come_near(16)
		end
	end,
})

-- Those that keep monsters which fight from afar from doing so.
local function fights_afar(monster)
	return monster:is_monster() and not monster:is_great_boss() and not monster:master()
		and monster:monster("distance") > 1
end

local IN_VIEW = 11 -- tiles

local function draw_near(cast)
	for _, other in ipairs(world.around(cast.player:position(), IN_VIEW)) do
		if other:is_great_boss() then
			return cast:refuse("You can't use this spell if there's a boss.")
		end
	end
	if not cast:strike() then
		return cast:refuse("There are no ranged monsters.")
	end
end

spell("Chivalrous Challenge", {
	id = 237, words = "exeta amp res", group = "support",
	vocations = { "knight" }, level = 150, mana = 80, premium = true,
	cooldown = 2,
	aim = "self", chain = { targets = 4, reach = 7, effect = "knight chain", picks = fights_afar },
	cast = draw_near,
	reached = function(player, other, wheel)
		player:challenge(other)
		other:come_near(12 + wheel.longer)
	end,
})

spell("Divine Dazzle", {
	id = 238, words = "exana amp res", group = "support",
	vocations = { "royal paladin" }, level = 250, mana = 80, premium = true,
	cooldown = 16,
	aim = "self", chain = { targets = 3, reach = 7, effect = "holy chain", picks = fights_afar },
	cast = draw_near,
	reached = function(_, other, wheel)
		other:come_near(8 + wheel.longer)
	end,
})

local FIELD = 40450 -- what Divine Empowerment lays

spell("Divine Empowerment", {
	id = 268, words = "utevo grav san", group = "support",
	vocations = { "paladin" }, level = 0, mana = 500, premium = true, learned = true,
	cooldown = 32,
	aim = "self",
	cast = function(cast)
		local laid = {}
		for x = -1, 1 do
			for y = -1, 1 do
				local at = cast.at:offset(x, y)
				local tile = world.tile(at)
				local item = tile and not tile:is("walled") and not tile:changes_floor() and world.create(FIELD, 1, at)
				if item then
					item:belong_to(cast.player)
					laid[#laid + 1] = item
				end
			end
		end
		after(5000, function()
			for _, item in ipairs(laid) do
				if item:exists() then
					item:remove()
				end
			end
		end)
		cast.player:feel_field()
	end,
})

spell("Focus Harmony", {
	id = 279, words = "utevo nia", group = "support",
	vocations = { "monk" }, level = 275, mana = 500, premium = true, learned = true,
	cooldown = 120,
	aim = "self", effect = "blue magic",
	cast = function(cast)
		cast.player:fill_harmony()
	end,
})

spell("Focus Serenity", {
	id = 281, words = "utamo tio", group = "support",
	vocations = { "monk" }, level = 150, mana = 500, premium = true,
	cooldown = 600,
	aim = "self", effect = "blue magic",
	cast = function(cast)
		cast.player:end_spender_waits()
		cast.player:become_serene(7)
		cast.player:fill_harmony()
	end,
})

local meals = { 3577, 3582, 3592, 3585, 3600, 3601, 3607 } -- meat, ham, grape, apple, bread, roll, cheese

spell("Food", {
	id = 42, words = "exevo pan", group = "support",
	vocations = { "druid" }, level = 14, mana = 120, soul = 1,
	cooldown = 2,
	aim = "self", effect = "green magic",
	cast = function(cast)
		for _ = 1, math.random(2) do
			cast.player:hand(meals[math.random(#meals)])
		end
	end,
})

-- The floors that are not joined to the next: the last above the ground and the
-- first below it.
local GROUND, CELLAR = 7, 8

local function levitates(player, direction)
	local here = player:position()
	local ahead = here:ahead(player:direction())
	local over, to
	if direction == "up" and here.z ~= CELLAR and here.z > 0 then
		over, to = here:offset(0, 0, -1), ahead:offset(0, 0, -1)
	elseif direction == "down" and here.z ~= GROUND and here.z < 15 then
		over, to = ahead, ahead:offset(0, 0, 1)
	else
		return false
	end
	local between, tile = world.tile(over), world.tile(to)
	if between and (between:is("ground") or between:is(direction == "up" and "walled" or "blocked")) then
		return false
	end
	return tile and tile:is("ground") and not tile:is("walled") and not tile:changes_floor() and player:teleport(to)
end

spell("Levitate", {
	id = 81, words = "exani hur", group = "support",
	vocations = { "druid", "knight", "monk", "paladin", "sorcerer" }, level = 12, mana = 50,
	cooldown = 2,
	aim = "self", text = true,
	cast = function(cast)
		if not levitates(cast.player, (cast.text or ""):lower()) then
			return cast:refuse("Sorry, not possible.")
		end
		world.effect(cast.player:position(), "teleport")
	end,
})

spell("Magic Rope", {
	id = 76, words = "exani tera", group = "support",
	vocations = { "druid", "knight", "monk", "paladin", "sorcerer" }, level = 9, mana = 20,
	cooldown = 2,
	aim = "self",
	cast = function(cast)
		local climbed, reason = cast.player:climb_rope()
		if not climbed then
			return cast:refuse(reason)
		end
		world.effect(cast.at, "poff")
		world.effect(cast.player:position(), "teleport")
	end,
})
