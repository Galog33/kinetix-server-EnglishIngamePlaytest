-- Mimar Haffar (primeira forma), Make Believe Quest, 15.30 (Summer Update 2026). Boss Difficulty System.
-- Fonte: TibiaWiki/Fandom (lido em 2026-12-05): vida 460.000, experiencia 3.500.000, Archfoe, cooldown 20 h,
-- sem empurrar, empurra itens, ve invisivel, loot (Moonsilver Battle Visor, Moonsilver Spirit Mask, figurine,
-- dirty turban e o loot comum das estatisticas). raceId 2812 e lookType 1953 do staticdata do client 15.40.
-- ASSUMED(15.30): ataques, defesas, velocidade, corpo, resistencias (wiki: "100%?") e chances do loot.
-- Sala em world/custom/make-believe.otbm; fases da luta em scripts/quests/make_believe_quest/mimar_haffar_fight.lua.
-- Tipos de dano (sagrado, fisico e life drain): relato de fansite da estreia; os valores sao ASSUMED(15.30).
monster("Mimar Haffar", {
	description = "Mimar Haffar",
	health = 460000, experience = 3500000, speed = 250, -- ASSUMED(15.30)
	outfit = { look = 1953 },
	corpse = 6033, -- ASSUMED(15.30): corpo de djinn
	reward_boss = true,

	boss = { number = 2812, rank = "archfoe" },

	-- Chances: loot comum pelas estatisticas do Fandom (10 amostras); pecas, figurine e itens do Boss Difficulty ASSUMED(15.30).
	-- Scraps of a Radiant Attire e Cloud in a Bottle so entram a partir do nivel da janela (BossDifficulty.lootItemFactors).
	loot = {
		{ "crystal coin", count = { 11, 38 } },
		{ "platinum coin", count = { 32, 88 } },
		{ "emerald bangle", chance = 60 },
		{ "bullseye potion", chance = 60, count = { 6, 15 } },
		{ "strong mana potion", chance = 60, count = { 15, 23 } },
		{ "great mana potion", chance = 50, count = { 25, 28 } },
		{ "amber with a bug", chance = 40 },
		{ "giant emerald", chance = 40 },
		{ "ultimate mana potion", chance = 30, count = { 24, 32 } },
		{ "wand of defiance", chance = 30 },
		{ 3039, chance = 30 }, -- red gem
		{ "great spirit potion", chance = 30, count = { 26, 30 } },
		{ "blue gem", chance = 30 },
		{ "ultimate health potion", chance = 20, count = { 16, 19 } },
		{ "supreme health potion", chance = 20, count = { 4, 5 } },
		{ "ultimate spirit potion", chance = 20, count = { 11, 19 } },
		{ "yellow gem", chance = 20, count = 2 },
		{ "wooden spellbook", chance = 20 },
		{ "moonstone", chance = 20 },
		{ "amber with a dragonfly", chance = 20 },
		{ "green gem", chance = 20 },
		{ "mastermind potion", chance = 20, count = { 6, 14 } },
		{ "berserk potion", chance = 20, count = { 8, 13 } },
		{ "gold ring", chance = 20 },
		{ "dragon figurine", chance = 10 },
		{ "spellbook of mind control", chance = 10 },
		{ "dirty turban", chance = 10 },
		{ 54640, chance = 10, count = 20 }, -- scraps of a radiant attire (nivel 5+)
		{ 54651, chance = 0.5 }, -- cloud in a bottle (nivel 10+)
		{ 53229, chance = 1.5 }, -- moonsilver battle visor (pity)
		{ 53232, chance = 1.5 }, -- moonsilver spirit mask (pity)
		{ 53231, chance = 1.5 }, -- moonsilver nimbus hat (pity) ASSUMED(15.30): a wiki nao diz qual boss o dropa
		{ 54268, chance = 0.4 }, -- figurine of Mimar Haffar
	},

	immune = { "paralysis", "invisibility" },

	-- ASSUMED(15.30): a wiki nao publica os ataques; valores na escala dos da Phosphorus (melee 1500~3600).
	attacks = {
		{ "melee", damage = { 1200, 3200 } },
		{ element = "holy", damage = { 1500, 2600 }, chance = 20, length = 6, effect = "holy area" },
		{ element = "physical", damage = { 1800, 2600 }, chance = 15, radius = 3, effect = "groundshaker" },
		{ element = "holy", damage = { 1400, 2200 }, chance = 15, range = 7, radius = 2, effect = "holy", missile = "holy", aim = "target" },
		{ element = "life drain", damage = { 900, 1600 }, chance = 10, range = 7, effect = "red magic" },
	},

	armor = 120, defense = 120, mitigation = 2.53,
	defenses = {
		{ heals = { 1500, 3000 }, every = 3, chance = 10, effect = "blue magic" },
	},
})
