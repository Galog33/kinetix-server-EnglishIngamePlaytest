-- Tibiadrome (12.70). Vida base e papel: TibiaWiki "Tibiadrome" e "Domestikion" (lidas em 2026-12-08).
-- Apoio corpo a corpo: aumenta o dano de todos os monstros (o buff fica em Tibiadrome.DOMESTIKION_BUFF e acumula).
-- A vida e trocada na criacao: base * 1.039 ^ onda (Tibiadrome.monsterHealth); o dano cresce no
-- onHealthChange dos lutadores (data/libs/systems/tibiadrome.lua).
-- ASSUMED(12.70): looktype (1422-1426 sao os unicos ids livres do appearances logo depois do Phant 1417 e do Carnisylvan 1418-1419, tambem da 12.70), velocidade, defesa e valores dos ataques nao sao publicados; a TibiaWiki so
-- lista os elementos. Conferir o visual em jogo e ajustar.
monster("Domestikion", {
	health = 750, experience = 0, speed = 220,
	outfit = { look = 1422 },

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 70, most_harmful = 30 },

	-- TibiaWiki: imune a paralisia e ve invisivel.
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 70 } },
		{ element = "holy", damage = { 30, 60 }, chance = 15, range = 5, effect = "holy", missile = "small holy" },
		{ element = "energy", damage = { 30, 60 }, chance = 15, range = 5, effect = "energy hit", missile = "energy" },
		{ element = "life drain", damage = { 20, 50 }, chance = 10, range = 5, effect = "red magic" },
		{ element = "mana drain", damage = { 20, 40 }, chance = 10, range = 5, effect = "blue magic" },
	},

	armor = 30, defense = 30, mitigation = 1,
})
