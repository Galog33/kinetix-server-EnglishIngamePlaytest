local newhaven, towns = include("newhaven"), include("towns")

npc("A Seagull", {
	outfit = { look = 223 },
	still = true,
	messages = {
		greet = "Squawk!",
		farewell = "Squawk!",
		walkaway = "Squawk!",
	},
	answers = {
		{
			"rookgaard",
			-- Only who has no vocation yet.
			when = function(player)
				return newhaven.may_choose(player:own())
			end,
			text = "Squawk! Long time I visited that isle. Why do you ask? Do you wish to go there?",
			answers = {
				{
					"yes",
					text = "Careful, it's a one-way ticket! Squawk! You can never come back here if you leave now! Are you {SURE} you want to go to Rookgaard?",
					answers = {
						{
							"sure",
							text = "Then enjoy your journey! Squawk!",
							goodbye = true,
							when = function(player)
								return newhaven.may_choose(player:own())
							end,
							action = function(player)
								newhaven.leave(player:own(), towns.ROOKGAARD)
							end,
						},
						{ "no", text = "Squawk!", reset = true },
					},
				},
				{ "no", text = "Squawk!", reset = true },
			},
		},
		{ "rookgaard", text = "Squawk!" },
	},
})
