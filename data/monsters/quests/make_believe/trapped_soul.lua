-- Trapped Soul, luta de Mimar Haffar (Make Believe Quest, 15.30). So leva dano sagrado; quem a move e a luta.
-- Aparencia conferida com imagem da luta. ASSUMED(15.30): vida.
monster("Trapped Soul", {
	health = 2500, experience = 0, speed = 60,
	outfit = { look = 1219, head = 3, body = 3, legs = 3, feet = 3 },
	race = "undead",
	pushes_creatures = false,

	prefers = { nearest = 100 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, death = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	armor = 60, defense = 60,
})
