local dreams = include("quests/threatened_dreams")

local npcHandler = npc("Dancing Fairy", {
	outfit = { item = 25747 },
	still = true,
	messages = {
		greet = "Nature's blessing!",
		farewell = "May your path always be even.",
		walkaway = "May your path always be even.",
	},
})

local couple = dreams.couple

npcHandler:answers({
	couple.step({
		from = 1, word = "spell", also = { "fishtail" },
		says = {
			"So, you are searching for a way to transform {Aurita}'s fishtail into legs temporarily. As you might already have figured out you need some magic for this purpose. There is a place on Feyrist where you can find the arcane energies you need. ...",
			"Northeast from here you'll discover a big lake with a small island. Take a swim there and you will find a magical fountain. If you play the panpipes while standing near this fountain, you will create some magical music notes. ...",
			"Collect them and give them to Aurita. Each of those notes will grant her a walk on the beach with Taegen.",
		},
		run = function(player)
			if couple.get(player, "UnlikelyCouple") < 2 then
				couple.set(player, { UnlikelyCouple = 2 })
			end
		end,
	}),
	{ "spell", also = { "fishtail" }, text = "Each of those notes will grant her a walk on the beach with Taegen.", reset = true },
})
