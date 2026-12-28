local dreams = include("quests/threatened_dreams")

local npcHandler = npc("Ikassis", {
	outfit = { look = 28 },
	messages = {
		greet = "Nature's blessing, traveler!",
	},
})

local animals = dreams.animals

npcHandler:answers({
	animals.step({
		from = 4,
		says = {
			"One of my sisters, in the disguise of a nightingale, told me that {Alkestios} would send you. There is a problem which is not concerning me but a wolf mother on the small island Cormaya. ...",
			"As we, the fae, consider ourselves guardians and protectors of plants and animals, it is important for me to help this wolf. Unfortunately, I can't do it myself because at the moment I'm bound to this vessel, this snake. ...",
			"Thus I can't cross the ocean to reach Cormaya. Will you help me?",
		},
		yes = {
			reset = true,
			text = {
				"Nature's blessings! You may find the desperate wolf mother in the south of Cormaya. You will know the place because there is a big stone that looks like a grumpy face. ...",
				"At night it will weep bloody tears and only at night you will meet the ghost there. Take this talisman so you may be able to talk with animals and even plants and stones. Just don't expect that all of them will answer you.",
			},
			action = animals.moves({ to = 5, run = function(player) player:hand(dreams.TALISMAN, 1) end }),
		},
		no = "Then not.",
	}),
	animals.step({ from = { 5, 9 }, says = "Please help the wolf mother in the south of Cormaya. You will meet her ghost only at night." }),
	animals.step({
		from = 10, to = 11,
		says = "The wolf's ghost has found peace. Thank you, human being. However, there is someone else who needs help: A sister of mine who's bereft of something very precious. You'll find her in the guise of a swan at a small river south-east of here.",
	}),
	animals.step({ from = { 11, 14 }, says = "You'll find my sister in the guise of a swan at a small river south-east of here." }),
	{ "mission", text = "You are not on that mission.", reset = true },
})
