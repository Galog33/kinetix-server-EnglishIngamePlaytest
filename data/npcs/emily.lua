local merlay = include("quests/merlay")

npc("Emily", {
	outfit = { look = 140, head = 2, body = 114, legs = 76, feet = 38, addons = 3 },
	says = { "Oh, my love. I know you are alive, somewhere!", "<sigh>" },
	answers = {
		merlay.letter("Emily", "letter", "A letter... for me?", "This is his sigil! Oh, my love, you are alive! Thank you, thank you!"),
	},
})
