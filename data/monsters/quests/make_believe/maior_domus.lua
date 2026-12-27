-- Maior Domus (primeira forma), Make Believe Quest, 15.30 (Summer Update 2026). Boss Difficulty System.
-- Fonte: TibiaWiki/Fandom (lido em 2026-12-05): experiencia 3.500.000, mitigation 2.53, Archfoe, cooldown 20 h,
-- dano recebido (fisico 70%, terra 85%, fogo 75%, morte 75%, energia 90%, sagrado 75%, gelo 80%), falas, loot
-- (Moonsilver Strike Helm, Moonsilver Trail Hood, figurine). raceId 2815 e lookType 1959 do staticdata do client 15.40.
-- ASSUMED(15.30): vida (wiki em branco; usada a da Mimar Haffar, mesma experiencia), ataques, velocidade, corpo,
-- loot comum e chances. Sala em world/custom/make-believe.otbm; fases em
-- scripts/quests/make_believe_quest/maior_domus_fight.lua.
monster("Maior Domus", {
	description = "Maior Domus",
	health = 460000, experience = 3500000, speed = 250, -- ASSUMED(15.30) -- ASSUMED(15.30)
	outfit = { look = 1959, addons = 2 },
	corpse = 18126, -- ASSUMED(15.30): corpo de gladiador
	reward_boss = true,

	boss = { number = 2815, rank = "archfoe" },

	shouts = { "HIYAAHH!", "WORTHLESS INTRUDER!", "KISS MY HAMMER!" },

	-- Loot comum ASSUMED(15.30) (mesmo perfil da Mimar Haffar); pecas e figurine da wiki, chances ASSUMED.
	-- Scraps of a Radiant Attire (nivel 7+) e Cloud in a Bottle (nivel 10+) pelo texto da janela.
	loot = {
		{ "crystal coin", count = { 11, 38 } },
		{ "platinum coin", count = { 32, 88 } },
		{ "ultimate mana potion", chance = 30, count = { 24, 32 } },
		{ "ultimate health potion", chance = 30, count = { 16, 19 } },
		{ "supreme health potion", chance = 20, count = { 4, 5 } },
		{ "ultimate spirit potion", chance = 20, count = { 11, 19 } },
		{ "giant emerald", chance = 20 },
		{ "blue gem", chance = 30 },
		{ 3039, chance = 30 }, -- red gem
		{ "green gem", chance = 20 },
		{ "yellow gem", chance = 20, count = 2 },
		{ "bullseye potion", chance = 30, count = { 6, 15 } },
		{ "mastermind potion", chance = 20, count = { 6, 14 } },
		{ "berserk potion", chance = 20, count = { 8, 13 } },
		{ "dragon figurine", chance = 10 },
		{ 54640, chance = 10, count = 20 }, -- scraps of a radiant attire (nivel 7+)
		{ 54651, chance = 0.5 }, -- cloud in a bottle (nivel 10+)
		{ 53233, chance = 1.5 }, -- moonsilver strike helm (pity)
		{ 53230, chance = 1.5 }, -- moonsilver trail hood (pity)
		{ 54269, chance = 0.4 }, -- figurine of Maior Domus
	},

	-- percent = 100 - dano recebido da wiki
	resists = { physical = 30, energy = 10, earth = 15, fire = 25, ice = 20, holy = 25, death = 25 },
	immune = { "paralysis", "invisibility" },

	-- ASSUMED(15.30): ataques nao publicados; boss de martelo (fala "KISS MY HAMMER!"), dano fisico na escala da Phosphorus.
	attacks = {
		{ "melee", damage = { 1500, 3600 } },
		{ element = "physical", damage = { 1800, 2800 }, chance = 20, radius = 3, effect = "groundshaker" },
		{ element = "physical", damage = { 1500, 2400 }, chance = 15, range = 7, radius = 2, effect = "stones", missile = "large rock", aim = "target" },
		{ element = "fire", damage = { 1600, 2400 }, chance = 10, length = 5, spread = 2, effect = "fire area" },
	},

	armor = 140, defense = 140, mitigation = 2.53,
	defenses = {
		{ heals = { 1500, 3000 }, every = 3, chance = 10, effect = "blue magic" },
	},
})
