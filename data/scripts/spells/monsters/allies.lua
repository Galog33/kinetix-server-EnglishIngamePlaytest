-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What does something of its own to some creatures, by their names: monsters
-- leave each other alone otherwise.
-- How to write one: README.md in this folder.

local areas = include("areas")

monster_spell("aggressivelavawave", {
	area = areas.circle2, element = "fire", effect = 16,
	heals = {
		["the baron from below"] = { 0, 650 }, ["the hungry baron from below"] = { 0, 650 },
		["the duke of the depths"] = { 0, 650 }, ["the fire empowered duke"] = { 0, 650 }, ["fiery heart"] = { 0, 650 },
	},
})

monster_spell("emberBeastArea", {
	area = areas.square1, element = "fire", effect = "explosion hit",
	heals = { ["the count of the core"] = { 0, 1500 } },
})

monster_spell("emberBeastHur", {
	area = areas.beam[6], element = "fire", effect = "explosion hit",
	heals = { ["the count of the core"] = { 0, 1500 } },
})

monster_spell("unchained fire beam", {
	area = areas.beam[8], element = "fire", effect = "fire area",
	heals = { ["magma bubble"] = { 2000, 5000 } },
})

monster_spell("Freed Soul Spell", {
	aim = "ahead", area = areas.circle3, element = "energy", effect = "purple energy",
	hurts = { ["the souldespoiler"] = { 500, 2000 } },
})

monster_spell("ravennousLavaLurkerTarget", {
	aim = "target", area = areas.circle3, element = "fire", effect = "fire attack",
	hurts = { ["lost gnome"] = { 0, 1000 }, ["gnome pack crawler"] = { 0, 1000 } },
})

monster_spell("ravennousLavaLurkerWave", {
	area = areas.circle2, element = "fire", effect = 16,
	hurts = { ["lost gnome"] = { 0, 1000 }, ["gnome pack crawler"] = { 0, 1000 } },
})

monster_spell("Remorseless Wave", {
	aim = "ahead", area = areas.circle5, element = "death", effect = "black smoke",
	hurts = { player = { 0, 600 }, ["stolen soul"] = { 700, 1500 } },
})

monster_spell("Source of Corruption Wave", {
	aim = "ahead", area = areas.wave(3), element = "energy", effect = "purple energy",
	hurts = { player = { 0, 600 }, ["stolen soul"] = { 700, 1500 } },
})

-- Heals monsters and hurts everybody else.
monster_spell("frozen minion beam", {
	aim = "ahead", area = areas.beam[7], element = "ice", effect = "poff",
	damage = { 200, 700 }, heals = { monster = { 200, 700 } },
})

monster_spell("frozen minion wave", {
	aim = "ahead", area = areas.narrow_wave, element = "ice", effect = "poff",
	damage = { 200, 700 }, heals = { monster = { 200, 700 } },
})

monster_spell("frozen minion heal", { area = areas.circle2, effect = "blue magic", heals = { monster = { 100, 200 } } })

monster_spell("plagirath heal", { area = areas.round5, effect = "blue magic", heals = { monster = { 300, 700 } } })

monster_spell("spawn of the welter heal", {
	area = areas.round5, effect = "green magic", heals = { monster = { 200, 700 } },
})

monster_spell("Minotaur Cult Prophet Mass Healing", {
	area = areas.circle3, effect = "green magic",
	heals = {
		["minotaur cult prophet"] = { 200, 350 }, ["minotaur cult follower"] = { 200, 350 },
		["minotaur cult zealot"] = { 200, 350 },
	},
})

monster_spell("icicle heal", { area = areas.circle3, effect = "blue magic", hurts = { ["dragon egg"] = 100 } })

-- Familiars draw the monsters around to themselves.
monster_spell("summon challenge", {
	area = areas.circle2, effect = "blue magic",
	reached = function(caster, other)
		if other:is_monster() then
			caster:challenge(other)
		end
	end,
})

-------------------------------------------------------------- healing the others

monster_spell("Heal Malice", {
	aim = "ahead", area = areas.circle3, effect = "red magic", cures = "paralysis",
	heals = { ["goshnar's malice"] = { 15000, 30000 } },
})

monster_spell("Heal Monster", {
	aim = "ahead", area = areas.circle3, effect = "blue magic", cures = "paralysis", heals = { monster = { 100, 300 } },
})

monster_spell("Heal Monster 9x9", {
	aim = "ahead", area = areas.circle6, effect = "blue magic", cures = "paralysis", heals = { monster = { 0, 1000 } },
})
