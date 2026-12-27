-- Charged Cannon, luta de Mimar Haffar (Make Believe Quest, 15.30). Fica parado e nao leva dano; o script troca a peca do lado leste.
monster("Charged Cannon", {
	health = 100, experience = 0, speed = 0,
	outfit = { item = 53680 },
	race = "undead",
	hostile = false, pushes_items = false, pushes_creatures = false,

	prefers = { nearest = 100 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	armor = 60, defense = 60,
})
