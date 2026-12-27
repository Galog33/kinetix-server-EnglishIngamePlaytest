-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spells that heal and cure. How to write one: scripts/spells/README.md.
local areas = include("areas")

spell("Bruise Bane", {
	id = 175, words = "exura infir ico", group = "healing",
	vocations = { "knight" }, level = 1, mana = 10,
	cooldown = 2, group_cooldown = 2,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = { magic = { 1.795, 1.795 }, plus = { 0, 5 } },
})

spell("Magic Patch", {
	id = 174, words = "exura infir", group = "healing",
	vocations = { "druid", "monk", "paladin", "sorcerer" }, level = 1, mana = 6,
	cooldown = 1,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = function(caster)
		return caster.magic * 0.1614 + 8, caster.magic * 0.2468 + 15
	end,
})

spell("Practise Healing", {
	id = 166, words = "exura dis", group = "healing",
	vocations = { "none" }, level = 1, mana = 5,
	cooldown = 1,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = function()
		return 5, 9
	end,
})

spell("Light Healing", {
	id = 1, words = "exura", group = "healing",
	vocations = { "druid", "monk", "paladin", "sorcerer" }, level = 8, mana = 20,
	cooldown = 1,
	aim = "self", effect = "blue magic", cures = "paralysis",
	heal = { magic = { 1.4, 1.795 }, plus = { 8, 11 } },
})

spell("Wound Cleansing", {
	id = 123, words = "exura ico", group = "healing",
	vocations = { "knight" }, level = 8, mana = 60,
	cooldown = 2, group_cooldown = 2,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = { magic = { 4, 7.95 }, plus = { 25, 51 } },
})

spell("Cure Poison", {
	id = 29, words = "exana pox", group = "healing",
	vocations = { "druid", "knight", "monk", "paladin", "sorcerer" }, level = 10, mana = 30,
	cooldown = 6,
	aim = "self",
	effect = "blue magic", cures = "poison",
})

spell("Intense Healing", {
	id = 2, words = "exura gran", group = "healing",
	vocations = { "druid", "monk", "paladin", "sorcerer" }, level = 20, mana = 70,
	cooldown = 1,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = { magic = { 3.184, 5.59 }, plus = { 20, 35 } },
})

spell("Cure Electrification", {
	id = 146, words = "exana vis", group = "healing",
	vocations = { "druid" }, level = 22, mana = 30, premium = true,
	cooldown = 6,
	aim = "self",
	effect = "blue magic", cures = "energy",
})

spell("Cure Burning", {
	id = 145, words = "exana flam", group = "healing",
	vocations = { "druid" }, level = 30, mana = 30, premium = true,
	cooldown = 6,
	aim = "self",
	effect = "blue magic", cures = "fire",
})

spell("Ultimate Healing", {
	id = 3, words = "exura vita", group = "healing",
	vocations = { "druid", "sorcerer" }, level = 30, mana = 160,
	cooldown = 1,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = { magic = { 6.8, 12.9 }, plus = { 42, 90 } },
})

spell("Divine Healing", {
	id = 125, words = "exura san", group = "healing",
	vocations = { "paladin" }, level = 35, mana = 160,
	cooldown = 1,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = { magic = { 7.22, 12.79 }, plus = { 44, 79 } },
})

spell("Cure Bleeding", {
	id = 144, words = "exana kor", group = "healing",
	vocations = { "druid", "knight" }, level = 45, mana = 30, premium = true,
	cooldown = 6,
	aim = "self",
	effect = "blue magic", cures = "bleeding",
})

spell("Recovery", {
	id = 159, words = "utura", group = "healing",
	vocations = { "knight", "paladin" }, level = 50, mana = 75, premium = true,
	cooldown = 60,
	aim = "self",
	effect = "green magic",
	regeneration = { health = 20, every = 3, lasts = 60 },
})

-- TibiaWiki "Updates/15.25.3a4a52" (Vocation Adjustments Update 2026, June 16) and the spell page: base power 400 -> 500 (healing).
-- ASSUMED(15.40): the official base power formula is not public; the previous formula is scaled by the ratio.
spell("Salvation", {
	id = 36, words = "exura gran san", group = "healing",
	vocations = { "paladin" }, level = 60, mana = 210, premium = true,
	cooldown = 1,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = { magic = { 12 * 500 / 400, 20 * 500 / 400 }, plus = { 75 * 500 / 400, 125 * 500 / 400 } },
})

spell("Cure Curse", {
	id = 147, words = "exana mort", group = "healing",
	vocations = { "paladin" }, level = 80, mana = 40, premium = true,
	cooldown = 6,
	aim = "self",
	effect = "blue magic", cures = "curse",
})

spell("Intense Wound Cleansing", {
	id = 158, words = "exura gran ico", group = "healing",
	vocations = { "knight" }, level = 80, mana = 300, premium = true,
	cooldown = 120, group_cooldown = 2,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = { magic = { 70, 92 }, plus = { 438, 544 } },
})

spell("Spirit Mend", {
	id = 273, words = "exura gran tio", group = "healing",
	vocations = { "monk" }, level = 80, mana = 210, premium = true,
	cooldown = 1,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = { magic = { 7.22, 12.79 }, plus = { 44, 79 } },
})

spell("Intense Recovery", {
	id = 160, words = "utura gran", group = "healing",
	vocations = { "knight", "paladin" }, level = 100, mana = 165, premium = true,
	cooldown = 60,
	aim = "self",
	effect = "green magic",
	regeneration = { health = 40, every = 3, lasts = 60 },
})

spell("Fair Wound Cleansing", {
	id = 239, words = "exura med ico", group = "healing",
	vocations = { "knight" }, level = 300, mana = 135, premium = true,
	cooldown = 2, group_cooldown = 2,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = { magic = { 4, 7.95 }, plus = { 25, 51 }, times = 2 },
})

spell("Restoration", {
	id = 241, words = "exura max vita", group = "healing",
	vocations = { "druid", "sorcerer" }, level = 300, mana = 260, premium = true,
	cooldown = 6,
	aim = "self",
	effect = "blue magic", cures = "paralysis",
	heal = function(caster)
		local base = caster.level / 5
		return (base + caster.magic * 9.22 + 44) * 1.4, (base + caster.magic * 10.79 + 79) * 1.4
	end,
})

spell("Heal Friend", {
	id = 84, words = "exura sio", group = "healing",
	vocations = { "druid" }, level = 18, mana = 120, premium = true,
	cooldown = 1,
	aim = "named",
	effect = "green magic", cures = "paralysis",
	heal = { magic = { 10, 14 }, plus = { 3, 5 } },
	cast = function(cast)
		world.effect(cast.player:position(), "blue magic")
	end,
})

spell("Nature's Embrace", {
	id = 242, words = "exura gran sio", group = "healing",
	vocations = { "druid" }, level = 275, mana = 400, premium = true,
	cooldown = 60,
	aim = "named",
	effect = "blue magic", cures = "paralysis",
	heal = function(caster)
		-- The level counts more than in others, and the power is 2000 where it was 650.
		local power = 2000 / 650
		return caster.level / 2.5 + caster.magic * 20 * power, caster.level / 2.5 + caster.magic * 28 * power
	end,
})

spell("Restore Balance", {
	id = 297, words = "exura tio sio", group = "healing",
	vocations = { "monk" }, level = 18, mana = 120, premium = true,
	cooldown = 2,
	aim = "named", range = 7,
	effect = "green magic", cures = "paralysis",
	heal = function(caster)
		return caster.level * 0.5 + caster.magic * 10 + 3, caster.level * 0.5 + caster.magic * 14 + 5
	end,
})

-- Monsters that players have to keep alive, or heal to death.
local fragile = {
	"Leiden", "Ravennous Hunger", "Dorokoll the Mystic", "Eshtaba the Conjurer", "Eliz the Unyielding",
	"Mezlon the Defiler", "Malkhar Deathbringer", "Containment Crystal",
}

spell("Mass Healing", {
	id = 82, words = "exura gran mas res", group = "healing",
	vocations = { "druid" }, level = 36, mana = 150, premium = true,
	cooldown = 2,
	aim = "self", area = areas.circle3, wider = areas.circle4, also_heals = fragile,
	effect = "blue magic", cures = "paralysis",
	heal = { magic = { 5.7, 10.43 }, plus = { 26, 62 } },
})

spell("Mass Spirit Mend", {
	id = 296, words = "exura mas nia", group = "healing",
	vocations = { "monk" }, level = 150, mana = 400, premium = true,
	cooldown = 12,
	aim = "self", area = areas.circle4, also_heals = fragile,
	effect = "blue magic", cures = "paralysis",
	heal = function(caster)
		if caster.on_self then
			return caster.base + caster.magic * 7.22 + 44, caster.base + caster.magic * 12.79 + 79
		end
		local average = caster.base + caster.magic * 800 / 26 -- a power of 800
		return average * 0.9, average * 1.1
	end,
})
