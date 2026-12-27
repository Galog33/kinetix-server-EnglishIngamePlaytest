-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Stances: they stay until ended by casting them again, or by another that does
-- not go together with them. What each does in a fight is in
-- base/scripts/eventcallbacks/creature/on_combat_stances.lua.
-- How to write one: scripts/spells/README.md.

local function stance(name, given)
	given.group, given.premium = "support", true
	given.aim, given.group_cooldown = "self", 2
	given.second_group, given.second_cooldown = given.second_group or "virtue", given.cooldown
	given.cast = function(cast)
		cast.player:toggle_stance(name)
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

virtue("Virtue of Harmony", { id = 274, words = "utori virtu", which = "harmony", effect = "blue blow" })
virtue("Virtue of Justice", { id = 275, words = "utito virtu", which = "justice", effect = "explosion" })
virtue("Virtue of Sustain", { id = 276, words = "utura tio", which = "sustain", effect = "green blow" })
