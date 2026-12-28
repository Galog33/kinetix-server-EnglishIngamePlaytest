local errands = include("quests/errands")

local BEER, PRICE = 15794, 10 -- it gets stale after 20 seconds

npc("Gnominus", {
	job = "banker",
	outfit = { look = 493, body = 85, legs = 85 },
	messages = {
		greet = "Hi there! Welcome to my little {tavern}.",
	},
}):answers({
	{ "tavern", text = "I provide the population with some fresh alcohol-free mushroom {beer}!" },
	{
		"beer",
		text = "Do you want some mushroom beer for 10 gold?",
		answers = errands.deal({
			price = PRICE,
			gives = { { BEER, 1 } },
			thanks = "And here it is! Drink it quick, it gets stale quite fast!",
			poor = "You do not have enough money.",
			refuses = "Come back later.",
		}),
	},
})
