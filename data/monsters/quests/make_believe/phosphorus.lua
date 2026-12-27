-- Phosphorus, Make Believe Quest, 15.30 (Summer Update 2026). Boss Difficulty System.
-- No oficial a luta tem 3 estagios: a forma inicial (estagio 1) e a final, Phosphorus (Final), no estagio 3, que e a
-- que da o loot. E o mesmo monstro na luta toda (o nome tambem e o mesmo), com as
-- fases em scripts/quests/make_believe_quest/phosphorus_fight.lua: ataques da forma inicial, experiencia e loot da final.
-- Fonte: TibiaWiki/Fandom (lido em 2026-12-05): ataques da forma inicial (melee 1500~3600+, Holy Strike 1500+,
-- Ice Spear 2100+, Fire Wave 2300~2700+, Mana Drain Beam 400+, Ice Beam 3000+, Paralyze Ring), dano recebido
-- (terra 105%, fogo 95%, energia 100%, gelo 95%), fala, experiencia da final (16.000.000), Nemesis, cooldown 68 h, loot
-- da final (Moonsilver Claymore, Epee, Sceptre, Channeler, Bow, figurine, auric moon sigil). raceId 2826 e lookType 1963
-- do staticdata do client 15.40.
-- ASSUMED(15.30): vida (wiki "?"), teto dos danos ("+" = minimo visto), velocidade, defesas, corpo, loot comum,
-- chances e as outras armas Moonsilver (a wiki nao diz quem as dropa).
monster("Phosphorus", {
	description = "Phosphorus",
	health = 1000000, experience = 16000000, speed = 250, -- ASSUMED(15.30) -- ASSUMED(15.30)
	outfit = { look = 1963, addons = 1 },
	race = "undead",
	corpse = 31394, -- ASSUMED(15.30): corpo de lamassu
	light = { level = 4, color = 213 },
	reward_boss = true,

	boss = { number = 2826, rank = "nemesis" },

	shouts = { "MY POWER IS ENDLESS!" },

	-- Cloud in a Bottle (nivel 10+) e Scraps of a Radiant Attire (nivel 5+) pelo texto da janela; auric moon sigil so no
	-- nivel 25+ com a chance do texto da janela (1,25% + 0,05% por nivel; BossDifficulty.lootItemFactors).
	loot = {
		{ "crystal coin", count = { 30, 60 } },
		{ "ultimate mana potion", chance = 40, count = { 30, 50 } },
		{ "supreme health potion", chance = 30, count = { 10, 20 } },
		{ "ultimate spirit potion", chance = 30, count = { 15, 25 } },
		{ "giant emerald", chance = 20 },
		{ "giant sapphire", chance = 20 },
		{ "giant topaz", chance = 20 },
		{ "bullseye potion", chance = 30, count = { 10, 20 } },
		{ "mastermind potion", chance = 30, count = { 10, 20 } },
		{ "berserk potion", chance = 30, count = { 10, 20 } },
		{ 54640, chance = 10, count = 20 }, -- scraps of a radiant attire (nivel 5+)
		{ 54651, chance = 0.5 }, -- cloud in a bottle (nivel 10+)
		{ 54480, chance = 1.25 }, -- auric moon sigil (nivel 25+)
		{ 53209, chance = 1 }, -- moonsilver claymore (pity)
		{ 53207, chance = 1 }, -- moonsilver epee (pity)
		{ 53221, chance = 1 }, -- moonsilver sceptre (pity)
		{ 53219, chance = 1 }, -- moonsilver channeler (pity)
		{ 53225, chance = 1 }, -- moonsilver bow (pity)
		-- ASSUMED(15.30): armas Moonsilver sem fonte de drop na wiki
		{ 53211, chance = 1 }, -- moonsilver axe
		{ 53213, chance = 1 }, -- moonsilver chopper
		{ 53215, chance = 1 }, -- moonsilver crusher
		{ 53217, chance = 1 }, -- moonsilver mace
		{ 53223, chance = 1 }, -- moonsilver katar
		{ 53227, chance = 1 }, -- moonsilver crossbow
		{ 54270, chance = 0.4 }, -- figurine of Phosphorus
	},

	-- percent = 100 - dano recebido da wiki
	resists = { earth = -5, fire = 5, ice = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 1500, 3600 } },
		-- Holy Strike (3 sqm, alvo)
		{ element = "holy", damage = { 1500, 2200 }, chance = 15, range = 3, effect = "holy" },
		-- Ice Spear (3 sqm, alvo, missil de lanca)
		{ element = "ice", damage = { 2100, 2800 }, chance = 15, range = 3, effect = "ice attack", missile = "enchanted spear" },
		-- Fire Wave
		{ element = "fire", damage = { 2300, 2700 }, chance = 15, length = 5, spread = 2, effect = "fire area" },
		-- Mana Drain Beam (5 sqm)
		{ element = "mana drain", damage = { 400, 700 }, chance = 10, length = 5, effect = "purple energy" },
		-- Ice Beam (5 sqm)
		{ element = "ice", damage = { 3000, 3600 }, chance = 10, length = 5, effect = "water splash" },
		-- Paralyze Ring (raio 3)
		{ slows = { by = 0.6, lasts = 6 }, chance = 10, radius = 3, effect = "ice area" },
	},

	armor = 140, defense = 140, mitigation = 3,
	defenses = {
		{ heals = { 2000, 4000 }, every = 3, chance = 10, effect = "holy area" },
	},
})
