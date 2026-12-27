-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Stances: they stay until ended by casting them again, or by another that does
-- not go together with them, and come back with the player. What changes skills
-- and damage is told here; what they do to spells, dodges and healing is of the
-- server, by the name of the stance.
-- How to write one: scripts/spells/README.md.

-- Only one of each line at a time.
local together = {
	{ "Master of Decay", "Master of Flames", "Master of Thunder", vocations = { 1, 5 } },
	{ "Aura of Sapped Strength", "Aura of Exposed Weakness", vocations = { 1, 5 } },
	{ "Elemental Synthesis", "Shared Conservation", vocations = { 2, 6 } },
	{ "Blood Rage", "Protector", vocations = { 4, 8 } },
	{ "Sharpshooter", "Divine Defiance", vocations = { 3, 7 } },
}

local strengths = {
	["Blood Rage"] = { slot = 9, times = { melee = 1.25, received = 1.15 } },
	["Protector"] = { slot = 9, times = { shielding = 1.3, dealt = 0.85, received = 0.85 } },
	["Sharpshooter"] = { slot = 10, times = { distance = 1.32 } },
}

local KEPT = "spells.stances" -- names, with ";" between them

local function kept(player)
	local names = {}
	for name in (player:data(KEPT) or ""):gmatch("[^;]+") do
		names[name] = true
	end
	return names
end

local function keep(player, names)
	local list = {}
	for name in pairs(names) do
		list[#list + 1] = name
	end
	table.sort(list)
	player:set_data(KEPT, #list > 0 and table.concat(list, ";") or nil)
end

local function turn(player, name, active)
	player:set_stance(name, active)
	local strength = strengths[name]
	if strength and active then
		player:strengthen(strength)
	elseif strength then
		player:end_strength(strength.slot)
	end
end

local function toggle(player, name)
	local names = kept(player)
	local active = not names[name]
	for _, line in ipairs(together) do
		local is_mine = false
		for _, other in ipairs(line) do
			is_mine = is_mine or other == name
		end
		for _, other in ipairs(is_mine and line or {}) do
			if names[other] then
				names[other] = nil
				turn(player, other, false)
			end
		end
	end
	if active then
		names[name] = true
		turn(player, name, true)
	end
	keep(player, names)
	player:message(name .. (active and " activated." or " deactivated."), "look")
end

-- One of another vocation is forgotten.
on.login(function(player)
	local before, names = kept(player), {}
	for _, line in ipairs(together) do
		local fits = false
		for _, vocation in ipairs(line.vocations) do
			fits = fits or vocation == player:vocation()
		end
		for _, name in ipairs(fits and line or {}) do
			if before[name] then
				names[name] = true
				turn(player, name, true)
			end
		end
	end
	for name in pairs(before) do
		if not names[name] then
			keep(player, names)
			break
		end
	end
end)

on.logout(function(player)
	for _, strength in pairs(strengths) do
		player:end_strength(strength.slot)
	end
end)

local function stance(name, given)
	given.group, given.premium = "support", true
	given.aim, given.group_cooldown = "self", 2
	given.second_group, given.second_cooldown = given.second_group or "virtue", given.cooldown
	given.cast = function(cast)
		toggle(cast.player, name)
	end
	spell(name, given)
end

stance("Blood Rage", {
	id = 133, words = "utito tempo", vocations = { "elite knight" }, level = 20, mana = 20,
	cooldown = 2, effect = "explosion",
})

stance("Protector", {
	id = 132, words = "utamo tempo", vocations = { "elite knight" }, level = 20, mana = 20,
	cooldown = 2, effect = "green blow",
})

stance("Sharpshooter", {
	id = 313, words = "utori con", vocations = { "royal paladin" }, level = 20, mana = 250,
	cooldown = 10, effect = "explosion",
})

stance("Divine Defiance", {
	id = 314, words = "utori hur", vocations = { "royal paladin" }, level = 20, mana = 250,
	cooldown = 10, effect = "green blow",
})

stance("Master of Flames", {
	id = 304, words = "uteta flam", vocations = { "master sorcerer" }, level = 20, mana = 400,
	cooldown = 30, effect = "explosion",
})

stance("Master of Thunder", {
	id = 305, words = "uteta vis", vocations = { "master sorcerer" }, level = 20, mana = 400,
	cooldown = 30, effect = "blue blow",
})

stance("Master of Decay", {
	id = 306, words = "uteta mort", vocations = { "master sorcerer" }, level = 20, mana = 400,
	cooldown = 30, effect = "white blow",
})

stance("Aura of Exposed Weakness", {
	id = 312, words = "exori moe tempo", vocations = { "master sorcerer" }, level = 175, mana = 1500,
	cooldown = 30, second_group = "crippling", effect = "green blow",
})

stance("Aura of Sapped Strength", {
	id = 311, words = "exori kor tempo", vocations = { "master sorcerer" }, level = 175, mana = 1500,
	cooldown = 30, second_group = "crippling", effect = "pink blow",
})

stance("Elemental Synthesis", {
	id = 319, words = "utito dru", vocations = { "elder druid" }, level = 20, mana = 400,
	cooldown = 10, effect = "pink blow",
})

stance("Shared Conservation", {
	id = 309, words = "utura sio", vocations = { "elder druid" }, level = 20, mana = 400,
	cooldown = 10, effect = "blue blow",
})

-- Virtues of the monk: having one ends the other.
local JUSTICE = 13 -- slot of the strength it gives

local function virtue(name, given)
	local which = given.which
	given.which = nil
	given.group, given.premium, given.aim = "support", true, "self"
	given.vocations, given.level, given.mana = { "exalted monk" }, 20, 210
	given.cooldown, given.group_cooldown = 10, 2
	given.second_group, given.second_cooldown = "virtue", 10
	given.cast = function(cast)
		cast.player:end_strength(JUSTICE)
		cast.player:set_virtue(which)
		if which == "justice" then
			cast.player:strengthen({ slot = JUSTICE, times = { fist = cast.player:is_serene() and 1.3 or 1.15 } })
		end
	end
	spell(name, given)
end

-- The virtue is saved with the player, but not the strength of this one.
on.login(function(player)
	if player:has_virtue("justice") then
		player:strengthen({ slot = JUSTICE, times = { fist = 1.15 } })
	end
end)

virtue("Virtue of Harmony", { id = 274, words = "utori virtu", which = "harmony", effect = "blue blow" })
virtue("Virtue of Justice", { id = 275, words = "utito virtu", which = "justice", effect = "explosion" })
virtue("Virtue of Sustain", { id = 276, words = "utura tio", which = "sustain", effect = "green blow" })
