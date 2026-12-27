-- Tibiadrome (12.70). Vida base e papel: TibiaWiki "Tibiadrome" e "Scissorion" (lidas em 2026-12-08).
-- Corpo a corpo com dano alto em alvo unico; fica invisivel de vez em quando.
-- A vida e trocada na criacao: base * 1.039 ^ onda (Tibiadrome.monsterHealth); o dano cresce no
-- onHealthChange dos lutadores (data/libs/systems/tibiadrome.lua).
-- ASSUMED(12.70): looktype (1422-1426 sao os unicos ids livres do appearances logo depois do Phant 1417 e do Carnisylvan 1418-1419, tambem da 12.70), velocidade, defesa e valores dos ataques nao sao publicados; a TibiaWiki so
-- lista os elementos. Conferir o visual em jogo e ajustar.
monster("Scissorion", {
	health = 950, experience = 0, speed = 230,
	outfit = { look = 1426 },

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 70, most_harmful = 30 },

	-- TibiaWiki: imune a paralisia e ve invisivel.
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 160 } },
		{ element = "earth", damage = { 40, 100 }, chance = 15, range = 1, effect = "green rings" },
	},

	armor = 30, defense = 30, mitigation = 1,
	defenses = {
		{ invisible = 10, chance = 10, effect = "blue magic" },
	},
})
