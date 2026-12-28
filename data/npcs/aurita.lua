local dreams = include("quests/threatened_dreams")

local npcHandler = npc("Aurita", {
	job = "trader",
	outfit = { item = 5811 },
	still = true,
	messages = {
		greet = "Greetings, traveller!",
		farewell = "May your path always be even.",
		walkaway = "May your path always be even.",
	},
})

local couple = dreams.couple
local NOTES, VIAL = 25782, 25731

local function wants_the_notes(player)
	return couple.get(player, "UnlikelyCouple") >= 2
end

npcHandler:answers({
	couple.step({
		from = 0,
		says = {
			"Yes, there is something. I'm in love with {Taegen}, but he is a faun. As such he's inhabiting the forests, dancing with fairies. And I, being a mermaid, am living in the ocean, swimming with the fish between coral reefs. ...",
			"But I lost my heart to Taegen, I can't help it. We would love to spend some time together, but not just sitting on the beach. ...",
			"I'd love to show him my homestead beneath the waves. I have an idea but I can't do it alone. Would you help me?",
		},
		yes = {
			reset = true,
			text = {
				"That's very kind of you, my friend! Listen: I know there is a spell to transform my fishtail into legs. It is a temporary effect, so I could return to the ocean as soon as the spell ends. Unfortunately I don't know how to cast this spell. ...",
				"But there is a fairy who once told me about it. Perhaps she will share her knowledge. You can find her in a small fairy village in the southwest of Feyrist.",
			},
			action = couple.moves({ to = 1, sets = { UnlikelyCouple = 1 } }),
		},
		no = "Then not.",
	}),
	couple.step({
		from = 1, to = 2, sets = { UnlikelyCouple = 4 }, also = { "notes" },
		when = function(player) return wants_the_notes(player) and player:carries(NOTES) >= 1 end,
		run = function(player) player:take(NOTES, 1) end,
		says = "The spell works! At last I can take a walk on the beach in the moonlight. Please talk to {Taegen} now, he may have another request.",
	}),
	couple.step({
		from = 1, when = wants_the_notes,
		says = "Please play the panpipes near the magical fountain, on the island in the lake, and bring me the music notes before they fade away.",
	}),
	couple.step({ from = 1, says = "There is a fairy who once told me about this spell. Perhaps she will share her knowledge. You can find her in a small fairy village in the southwest of Feyrist." }),
	couple.step({ from = { 2, 3 }, says = "The spell works! I already took a walk on the beach last night in the moonlight. Please talk to {Taegen} now, he may have another request." }),
	couple.step({ from = 4, says = "Thank you again, friend! Taegen and I we're so happy now." }),
	couple.step({
		from = 4, word = "vial", also = { "starlight" }, sets = { EmptyStarlightVial = 1 },
		when = function(player) return couple.get(player, "EmptyStarlightVial") < 1 end,
		run = function(player) player:hand(VIAL, 1) end,
		says = {
			"Thank you, friend! Please take the starlight vial. It is made of a very rare kind of enchanted glass and magical metals, so it is able to preserve starlight. ...",
			"A long time ago a pixie knight of Maelyrra carried it with her. But when she was flying above the waves she accidentally dropped it and it sunk. I found it but now you may take it and use it to help Feyrist.",
		},
	}),
	couple.step({ from = 4, word = "vial", also = { "starlight" }, says = "I already gave you the empty starlight vial." }),
})
