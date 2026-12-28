local NOTES = 9171

local WAY = "U8_4.InServiceOfYalahar.TheWayToYalahar"

npc("Timothy", {
	job = "trader",
	outfit = { look = 128, head = 58, body = 61, legs = 25, feet = 57 },
	messages = {
		greet = "Oh, hello! It's a pleasure to see a visitor from the continent.",
	},
	answers = {
		{
			"research notes",
			text = {
				"Oh, you are the contact person of the academy? Here are the notes that contain everything I have found out so far. ...",
				"This city is absolutely fascinating, I tell you! If there hadn't been all this trouble and chaos in the past, this city would certainly be the greatest centre of knowledge in the world. ...",
				"Oh, by the way, speaking about all the trouble here reminds me of Palimuth, a friend of mine. He is a native who was quite helpful in gathering all these information. ...",
				"I'd like to pay him back for his kindness by sending him some experienced helper that assists him in his effort to restore some order in this city. Maybe you are interested in this job?",
			},
			when = function(player)
				return player:own():quest(WAY) == 1
			end,
			yes = {
				text = "Excellent! You will find Palimuth near the entrance of the city centre. Just ask him if you can assist him in a few missions.",
				reset = true,
				action = function(player)
					player = player:own()
					if player:quest(WAY) == 1 and player:hand(NOTES, 1) then
						player:set_quest(WAY, 2)
					end
				end,
			},
		},
	},
})
