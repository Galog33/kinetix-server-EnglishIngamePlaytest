-- Travel
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

npc("Uzon", {
	job = "sailor",
	outfit = { look = 130, head = 95, body = 4, legs = 17, feet = 95 },
	says = { "Feel the wind in your hair during one of my carpet rides!" },
	messages = {
		greet = "Daraman's blessings, traveller |PLAYERNAME|.",
		farewell = "Daraman's blessings",
		walkaway = "Daraman's blessings",
	},
	answers = {
		{
			"eclipse",
			text = "Never heard about a place like this.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_2.TheInquisitionQuest.Questline) ~= 4 and player:getStorageValue(Storage.Quest.U8_2.TheInquisitionQuest.Questline) ~= 5
			end,
		},
		{
			"eclipse",
			text = "Oh no, so the time has come? Do you really want me to fly you to this unholy place?",
			cost = 110,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32659, 31915, 0) },
			no = "You shouldn't miss the experience.",
		},
		{
			"farmine",
			text = "Never heard about a place like this.",
			when = function(player)
				return player:getStorageValue(TheNewFrontier.Mission10[1]) ~= 2
			end,
		},
		{
			"farmine",
			text = "Do you seek a ride to Farmine for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32983, 31539, 1) },
			no = "You shouldn't miss the experience.",
		},
		{
			"zao",
			text = "Never heard about a place like this.",
			when = function(player)
				return player:getStorageValue(TheNewFrontier.Mission10[1]) ~= 2
			end,
		},
		{
			"zao",
			text = "Do you seek a ride to Farmine for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32983, 31539, 1) },
			no = "You shouldn't miss the experience.",
		},
		{
			"edron",
			text = "Do you seek a ride to Edron for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = {
				text = "Hold on!",
				travel = Position(33193, 31783, 3),
				action = function(player)
					if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission01) == 2 then
						player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission01, 3)
					end
				end,
			},
			no = "You shouldn't miss the experience.",
		},
		{
			"darashia",
			text = "Do you seek a ride to Darashia on Darama for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33270, 32441, 6) },
			no = "You shouldn't miss the experience.",
		},
		{
			"darama",
			text = "Do you seek a ride to Darashia on Darama for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33270, 32441, 6) },
			no = "You shouldn't miss the experience.",
		},
		{
			"svargrond",
			text = "Do you seek a ride to Svargrond for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32253, 31097, 4) },
			no = "You shouldn't miss the experience.",
		},
		{
			"kazordoon",
			text = "Do you seek a ride to Kazordoon for |TRAVELCOST|?",
			cost = 70,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32588, 31942, 0) },
			no = "You shouldn't miss the experience.",
		},
		{
			"kazor",
			text = "Do you seek a ride to Kazordoon for |TRAVELCOST|?",
			cost = 70,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32588, 31942, 0) },
			no = "You shouldn't miss the experience.",
		},
		{
			"issavi",
			text = "Do you seek a ride to Issavi for |TRAVELCOST|?",
			cost = 100,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33957, 31515, 0) },
			no = "You shouldn't miss the experience.",
		},
		{ "name", text = "I am known as Uzon Ibn Kalith." },
		{ "job", text = "I am a licensed Darashian carpet pilot. I can bring you to {Darashia}, {Kazordoon}, {Svargrond} or {Edron}." },
		{ "caliph", text = "The caliph welcomes travellers to his land." },
		{ "kazzan", text = "The caliph welcomes travellers to his land." },
		{ "daraman", text = "Oh, there is so much to tell about Daraman. You better travel to Darama to learn about his teachings." },
		{ "ferumbras", text = "I would never transport this one." },
		{ "drefia", text = "So you heard about haunted Drefia? Many adventures travel there to test their skills against the undead: vampires, mummies, and ghosts." },
		{ "excalibug", text = "Some people claim it is hidden somewhere under the endless sands of the devourer desert in Darama." },
		{ "thais", text = "Thais is noisy and overcrowded. That's why I like Darashia more." },
		{ "tibia", text = "I have seen almost every place on the continent." },
		{ "continent", text = "I could retell the tales of my travels for hours. Sadly another flight is scheduled soon." },
		{ "carlin", text = "Just another Thais but with women to lead them." },
		{ "flying", text = "You can buy flying carpets only in Darashia." },
		{ "fly", text = "I transport travellers to the continent of Darama for a small fee. So many want to see the wonders of the desert and learn the secrets of Darama." },
		{ "new", text = "I heard too many news to recall them all." },
		{ "rumors", text = "I heard too many news to recall them all." },
		{ "passage", text = "I can fly you to {Darashia} on Darama, {Kazordoon}, {Svargrond}, {Issavi}, {Farmine} or {Edron} if you like. Where do you want to go?" },
		{ "transport", text = "I can fly you to {Darashia} on Darama, {Kazordoon}, {Svargrond} or {Edron} if you like. Where do you want to go?" },
		{ "ride", text = "I can fly you to {Darashia} on Darama, {Kazordoon}, {Svargrond} or {Edron} if you like. Where do you want to go?" },
		{ "trip", text = "I can fly you to {Darashia} on Darama, {Kazordoon}, {Svargrond} or {Edron} if you like. Where do you want to go?" },
		{ "time", text = "It's 3:42 pm right now. The next flight is scheduled soon." },
	},
})
