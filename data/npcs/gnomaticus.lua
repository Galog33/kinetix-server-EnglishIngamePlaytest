local bigfoots = include("quests/bigfoots")

npc("Gnomaticus", {
	outfit = { look = 493, head = 1, body = 86, legs = 1, feet = 95 },
	messages = {
		greet = "Hi there! Are you here for the {shooting} test or to {report} your success?",
	},
}):answers({
	bigfoots.step({
		word = "shooting",
		from = 11,
		says = {
			"To the left you see our shooting range. Grab a cannon and shoot at the targets. You need five hits to succeed. ...",
			"Shoot at the villain targets that will pop up. DON'T shoot innocent civilians since this will reset your score and you have to start all over. {Report} to me afterwards.",
		},
		to = 13,
		sets = { Shooting = 0 },
	}),
	bigfoots.step({
		word = "shooting",
		from = 13,
		says = "Shoot at the villain targets that will pop up. DON'T shoot innocent civilians since this will reset your score and you have to start all over. {Report} to me afterwards.",
	}),
	bigfoots.step({ word = "report", from = { 0, 12 }, says = "You have nothing to report at all." }),
	bigfoots.step({ word = "report", from = 13, says = "Sorry you are not done yet." }),
	bigfoots.step({
		word = "report",
		from = 14,
		says = "You are showing some promise! Now continue with the recruitment and talk to Gnomewart to the south for your endurance test!",
		to = 15,
		run = function(player)
			-- Past the five, so that the quest log takes the mission as done.
			bigfoots.set(player, { Shooting = 6 })
		end,
	}),
})
