-- Tibiadrome (12.70). Vida base e papel: TibiaWiki "Tibiadrome" e "Murmillion" (lidas em 2026-12-08).
-- Tanque corpo a corpo; paralisa.
-- A vida e trocada na criacao: base * 1.039 ^ onda (Tibiadrome.monsterHealth); o dano cresce no
-- onHealthChange dos lutadores (data/libs/systems/tibiadrome.lua).
-- ASSUMED(12.70): looktype (1422-1426 sao os unicos ids livres do appearances logo depois do Phant 1417 e do Carnisylvan 1418-1419, tambem da 12.70), velocidade, defesa e valores dos ataques nao sao publicados; a TibiaWiki so
-- lista os elementos. Conferir o visual em jogo e ajustar.
monster("Murmillion", {
	health = 1100, experience = 0, speed = 190,
	outfit = { look = 1425 },

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 70, most_harmful = 30 },

	-- TibiaWiki: imune a paralisia e ve invisivel.
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 90 } },
		{ slows = { by = 0.3, lasts = 4 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 40, defense = 30, mitigation = 1,
})
