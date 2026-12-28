local npcHandler = npc("Zarifan", {
	outfit = { look = 560 },
	says = {
		"<sigh> lost... word...",
		"<sigh> ohhhh.... memories...",
		"The secrets... too many... sleep...",
		"Loneliness...",
	},
	messages = {
		greet = "... ... hello...magic... words?",
	},
	answers = {
		{ "mission", text = "..what about {magic}.." },
	},
})

local drefia = include("quests/drefia")

local function was_sent(player)
	return drefia.between(player:own(), 70, 70)
end

local function goes_to(step)
	return function(player)
		drefia.mark(player:own(), step)
	end
end

npcHandler:answers({
	{
		"magic", when = was_sent, text = "...Tell me...the first... magic word.",
		answers = {
			{
				"friendship", text = "Yes... YES... friendship... now... second word?",
				answers = {
					{
						"lives", text = "Yes... YES... friendship... lives... now third word?",
						answers = {
							{
								"forever", action = goes_to(71), reset = true,
								text = {
									"Yes... YES... friendship... lives... FOREVER. ...",
									"What you seek.... is buried. Beneath the sand. No graves. ...",
									"Between a triangle of big stones you must dig... in the eastern caves. ...",
									"And say hello... to... my old friend... Omrabas.",
								},
							},
						},
					},
				},
			},
		},
	},
	{ "", text = "...continue with your mission..." },
})
