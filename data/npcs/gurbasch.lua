-- Travel
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

npc("Gurbasch", {
	job = "sailor",
	outfit = { look = 66 },
	says = { "Passages to Kazordoon! Gotta try the beer there." },
	messages = {
		greet = "Welcome, |PLAYERNAME|! Lovely steamboat, ain't it? I can even offer you a {passage} if you like.",
		farewell = "Until next time.",
		walkaway = "Until next time.",
	},
	answers = {
		{
			"farmine",
			text = {
				"Well, you might be just the hero they need there. To tell you the truth, some our most reliable ore mines have started to run low. ...",
				"This is why we developed new steamship technologies to be able to further explore and cartograph the great subterraneous rivers. Our brothers have established a base on a continent far, far away. ...",
				"We call that the far, far away base. But since it will hopefully become a flourishing mine one day, most of us started to call it {Farmine}. The dwarfs there could really use some help right now.",
			},
			when = function(player)
				return player:getStorageValue(TheNewFrontier.FarmineFirstTravel) < 1
			end,
			action = function(player)
				if player:getStorageValue(TheNewFrontier.FarmineFirstTravel) < 1 then
					player:setStorageValue(TheNewFrontier.FarmineFirstTravel, 1)
				end
			end,
		},
		{
			"farmine",
			text = "Do you seek a ride to Farmine for |TRAVELCOST|?",
			cost = 110,
			discount = { "postman", "new frontier" },
			yes = {
				text = "Hold on!",
				travel = function(player)
					local destination = Position(33025, 31553, 14)
					if player:getStorageValue(TheNewFrontier.Mission05[1]) == 2 then --if The New Frontier Quest 'Mission 05: Getting Things Busy' complete then Stage 3
						destination.z = 10
					elseif player:getStorageValue(TheNewFrontier.Mission03) >= 2 then --if The New Frontier Quest 'Mission 03: Strangers in the Night' complete then Stage 2
						destination.z = 12
					end
					return destination
				end,
			},
			no = "You shouldn't miss the experience.",
		},
		{
			"kazordoon",
			text = "Do you want to go to Kazordoon to try the beer there? |TRAVELCOST|?",
			cost = 160,
			discount = "postman",
			yes = { text = "Set the sails!", travel = Position(32660, 31957, 15) },
			no = "Then not.",
		},
		{
			"gnomprona",
			text = "Would you like to travel to Gnomprona for |TRAVELCOST|?",
			cost = 200,
			discount = "postman",
			yes = { text = "Full steam ahead!", travel = Position(33516, 32856, 14) },
			no = "Then not.",
		},
		{ "passage", text = "Where do you want me to take you? To {Kazordoon}, {Farmine} or {Gnomprona}?" },
	},
})
