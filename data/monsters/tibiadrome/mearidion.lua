-- Tibiadrome (12.70). Vida base e papel: TibiaWiki "Tibiadrome" e "Mearidion" (lidas em 2026-12-08).
-- A distancia, dano constante em alvo unico.
-- A vida e trocada na criacao: base * 1.039 ^ onda (Tibiadrome.monsterHealth); o dano cresce no
-- onHealthChange dos lutadores (data/libs/systems/tibiadrome.lua).
-- ASSUMED(12.70): looktype (1422-1426 sao os unicos ids livres do appearances logo depois do Phant 1417 e do Carnisylvan 1418-1419, tambem da 12.70), velocidade, defesa e valores dos ataques nao sao publicados; a TibiaWiki so
-- lista os elementos. Conferir o visual em jogo e ajustar.
monster("Mearidion", {
	health = 850, experience = 0, speed = 200,
	outfit = { look = 1424 },

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 70, most_harmful = 30 },
	distance = 4,

	-- TibiaWiki: imune a paralisia e ve invisivel.
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "death", damage = { 40, 90 }, chance = 45, range = 6, effect = "death area", missile = "sudden death" },
	},

	armor = 30, defense = 30, mitigation = 1,
})
