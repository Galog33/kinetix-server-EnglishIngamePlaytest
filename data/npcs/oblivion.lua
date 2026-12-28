local npcHandler = npc("Oblivion", {
	outfit = { look = 552 },
	says = {
		"Hm.",
		"Yes. I listen, master.",
		"I understand.",
		"Not yet, my brothers. Wait.",
	},
	messages = {
		greet = "A shadow preceded you. You wish?",
	},
})

local drefia = include("quests/drefia")

local function at(from, to)
	return function(player)
		return drefia.between(player:own(), from, to or from)
	end
end

local function goes_to(step)
	return function(player)
		drefia.mark(player:own(), step)
	end
end

npcHandler:answers({
	{
		"scroll", also = { "mission" }, when = at(44),
		text = "Lost. Hidden. The keys are shadow names. Find them, they will talk to me and reveal what is hidden. Will you go on that quest?",
		yes = {
			action = goes_to(45), reset = true,
			text = {
				"Then into the vampire crypts, deep down, you must go. ...",
				"There... three graves where the shadows swirl, unseen. The first one: name the colour of the silent gong. Then ...",
				"The second: the name that is silent now in the halls of Darkstone ...",
				"The third: the lost beauty of Dunesea. It must be remembered, the shadows command it. Go now.",
			},
		},
	},
	{
		"scroll", also = { "mission" }, when = at(48),
		text = "Yes. Have you gone there and found what you sought?",
		yes = {
			text = "Tell me. Begin with the colour.",
			answers = {
				{
					"bronze",
					text = "Yes. The shadows say this is true. The beauty of House Dunesea, name it.",
					answers = {
						{
							"floating",
							text = "The floating gardens. Too beautiful to lie asleep in the memory of men. Yes. The name that is no more in Darkstone?",
							answers = {
								{
									"takesha antishu", action = goes_to(49), reset = true,
									text = {
										"Ah, the Lady of Darkstone. You have done well to remember her name. ...",
										"Now, the shadows say the thing you seek lies next to Akab, the Quarrelsome. ...",
										"No coal is burned in his honour. Find his resting place and dig near it. Now go.",
									},
								},
							},
						},
					},
				},
			},
		},
	},
})
