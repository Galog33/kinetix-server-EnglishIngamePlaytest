npc("Nina", {
	outfit = { look = 152, head = 114, body = 95, legs = 95, feet = 95, addons = 3 },
	messages = {
		greet = "Beware, if you go any further you will have to fight a large group of Chosen. This place is called the Fire Dragon Dojo. Tread carefully since these are lizard training grounds.",
		farewell = "Goodbye. Human. Being!",
		walkaway = "Goodbye. Human. Being!",
	},
	answers = {
		{ "chosen", also = { "lizard" }, text = "The lizards here are the chosen ones of their kind. We believe them to be the strongest warriors in these lands.So I lead my people here to learn their ways. We are mere assassins but they are using foreign techniques and seem to be far more efficient" },
		{ "fire dragon dojo", text = "We of the Grey Shadow clan are studying the ways of the Chosen. Our training is hard, encounters with the lizards often deadly. Every one of us fights on his own. Each one more deadly than the other. Under my lead we wil rise renewed, as the Shadow Nina." },
		{ "name", also = { "shadow nina", "nina", "grey shadow clan" }, text = "I am Nina, leader of the Grey Shadow clan. Me and my followers, the Shadow Nina, are exploring the largely uncharted parts of the continent Zao." },
	},
})
