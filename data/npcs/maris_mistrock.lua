npc("Maris (Mistrock)", {
	name = "Maris",
	job = "sailor",
	outfit = { look = 151, head = 78, body = 51, legs = 85, feet = 126 },
	messages = {
		greet = "Oh, you're still alive. Hello, |PLAYERNAME|.",
		farewell = "Yeah, bye or whatever.",
		walkaway = "Bye.",
	},
	answers = {
		{
			"yalahar",
			text = "Do you want go to back to Yalahar for |TRAVELCOST|?",
			cost = 100,
			yes = { travel = Position(32649, 31292, 6) },
			no = "Alright then!",
		},
		{
			"fenrock",
			text = "Do you want go to to the Fenrock for |TRAVELCOST|?",
			cost = 100,
			yes = { travel = Position(32563, 31313, 7) },
			no = "Alright then!",
		},
		-- Kick
		{ "kick", kicks = { Position(32634, 31437, 7), Position(32634, 31438, 7) } },
		{
			"mistrock",
			text = {
				"Do you smell this? It's the smell of fire... the fire of a forge. Many people searched this rock here for a hidden path, but they haven't found anything. ...",
				"I'd search on Fenrock if I were you. Even though there's snow on the surface, it's still warm underground. There are often caves under fresh lava streams.",
			},
			action = function(player)
				if player:getStorageValue(Storage.Quest.U8_4.TheHiddenCityOfBeregar.WayToBeregar) ~= 1 then
					player:setStorageValue(Storage.Quest.U8_4.TheHiddenCityOfBeregar.WayToBeregar, 1)
				end
			end,
		},
		{ "offer", text = "I can take you to {Yalahar} or {Fenrock}!" },
		{ "passage", text = "I can take you to {Yalahar} or {Fenrock}!" },
		{ "job", text = "I am Maris, Captain of this ship." },
		{ "captain", text = "I am Maris, Captain of this ship." },
	},
})
