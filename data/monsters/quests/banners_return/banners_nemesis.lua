-- Banner's Nemesis, Banner's Return Quest, 15.40.
-- Fonte: TibiaWiki/Fandom (lido em 2026-12-05): mitigation 3.69, terra 60% de dano recebido, tempo maximo de luta 900 s,
-- boss. raceId 2902 e lookType 1992 do staticdata do client 15.40.
-- Archfoe, espera de 20 h e dificuldade ajustavel confirmadas em 2026-12-21; loot de estatisticas da comunidade.
-- ASSUMED(15.40): vida, experiencia, ataques, defesas, velocidade e corpo (nenhuma fonte lida traz os valores).
-- As pecas "corrupted moonsilver" entram no pity "so ate o 1o drop" (regra do forum oficial). Os textos da janela por
-- nivel ainda faltam, e a sala fica no Red Gullet, que nao esta no mapa.
monster("Banner's Nemesis", {
	description = "Banner's Nemesis",
	health = 500000, experience = 4000000, speed = 250, -- ASSUMED(15.40) -- ASSUMED(15.40) -- ASSUMED(15.40)
	outfit = { look = 1992, addons = 1 },
	corpse = 18126, -- ASSUMED(15.40)
	reward_boss = true,

	boss = { number = 2902, rank = "archfoe" },

	-- Community statistics of few kills (read in 2026-12-21): the chances are rough. ASSUMED(15.40): chance of the moonsilver pieces.
	loot = {
		{ "crystal coin", count = { 18, 26 } },
		{ "platinum coin", count = { 42, 96 } },
		{ 55411 }, -- piece of corrupted moonstone
		{ "supreme health potion", chance = 67, count = { 4, 8 } },
		{ 32625, chance = 50 }, -- amber with a dragonfly
		{ 30059, chance = 50 }, -- giant ruby
		{ 3038, chance = 50 }, -- green gem
		{ "ultimate mana potion", chance = 50, count = { 21, 40 } },
		{ "ultimate spirit potion", chance = 50, count = { 11, 17 } },
		{ "great spirit potion", chance = 33, count = { 20, 30 } },
		{ 3369, chance = 33 }, -- warrior helmet
		{ "bar of gold", chance = 17, count = { 5, 9 } },
		{ 9056, chance = 17 }, -- black skull
		{ 3041, chance = 17 }, -- blue gem
		{ 3391, chance = 17 }, -- crusader helmet
		{ 39040, chance = 17 }, -- fiery tear
		{ "great mana potion", chance = 17, count = { 15, 25 } },
		{ 821, chance = 17 }, -- magma legs
		{ 5887, chance = 17 }, -- piece of royal steel
		{ "strong mana potion", chance = 17, count = { 10, 18 } },
		{ "ultimate health potion", chance = 17, count = { 10, 16 } },
		{ 55131, chance = 1 }, -- corrupted moonsilver sabatons
		{ 55132, chance = 1 }, -- corrupted moonsilver scorchsteps
		{ 55228, chance = 1 }, -- corrupted moonsilver footwraps
		{ 55229, chance = 1 }, -- corrupted moonsilver flamestrider
		{ 55230, chance = 1 }, -- corrupted moonsilver ashstrider
	},

	resists = { earth = 40 },
	immune = { "paralysis", "invisibility" },

	-- ASSUMED(15.40): a wiki nao publica os ataques; resistencia a terra sugere criatura de terra.
	attacks = {
		{ "melee", damage = { 1300, 3200 } },
		{ element = "earth", damage = { 1600, 2500 }, chance = 20, radius = 3, effect = "small plants" },
		{ element = "earth", damage = { 1400, 2300 }, chance = 15, range = 7, radius = 2, effect = "small plants", missile = "earth", aim = "target" },
		{ element = "physical", damage = { 1500, 2600 }, chance = 15, length = 5, effect = "explosion hit" },
	},

	armor = 140, defense = 140, mitigation = 3.69,
	defenses = {
		{ heals = { 1500, 3000 }, every = 3, chance = 10, effect = "blue magic" },
	},
})
