local yalahar = include("quests/yalahar")

npc("Maritima", {
	outfit = { item = 5811 },
	still = true,
	answers = {
		{
			"quara",
			text = {
				"The quara in this area are a strange race that seeks for inner perfection rather than physical one. ...",
				"Considering that they are quara, they are rather peaceful as long no one enters their territory. ...",
				"However, recently the quara got mad because their area is flooded with toxic sewage from the city. If you could inform someone about it, they might stop the sewage and the quara could return to their own business.",
			},
			-- Not for who already slew one of their leaders.
			when = function(player)
				player = player:own()
				local slain = yalahar.get(player, "QuaraInky") + yalahar.get(player, "QuaraSplasher") + yalahar.get(player, "QuaraSharptooth")
				return yalahar.at(player) == 41 and slain == 0
			end,
			action = yalahar.moves({ to = 42, sets = { Mission07 = 3, QuaraState = yalahar.PALIMUTH } }),
		},
	},
})
