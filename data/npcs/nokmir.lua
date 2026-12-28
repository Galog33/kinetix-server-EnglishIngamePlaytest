local npcHandler = npc("Nokmir", {
	outfit = { look = 160, head = 57, body = 87, legs = 59, feet = 114 },
	messages = {
		walkaway = "See you my friend.",
		farewell = "See you my friend.",
		greet = "You are....kind of tall! Hello.",
	},
})

local BEREGAR = "U8_4.TheHiddenCityOfBeregar."

local function at(quest, step)
	return function(player)
		return player:own():quest(BEREGAR .. quest) == step
	end
end

local function goes_to(quest, step, starts)
	return function(player)
		player:own():set_quest(BEREGAR .. quest, step)
		if starts then
			player:own():set_quest(BEREGAR .. "DefaultStart", 1)
		end
	end
end

local function is_new(quest)
	return function(player)
		return player:own():quest(BEREGAR .. quest) < 1
	end
end

npcHandler:answers({
	{
		"mission", when = is_new("JusticeForAll"),
		text = "I don't see how you could help me. I'm in deep, deep trouble. I'm accused of having stolen a {ring} from Rerun, but I haven't.",
		answers = { {
			"ring",
			text = {
				"He said he still had it after work. On that evening, {Grombur}, {Rerun} and me opened a cask of beer in one of the mine tunnels. We had a fun evening there. ...",
				"On the next day, the guards brought me to emperor {Rehal}, and Rerun was there, too. He said I had stolen his ring. I'd never steal, you have to believe me.",
			},
			answers = { {
				"grombur",
				text = "Maybe Grombur knows more than me. The thing is he won't talk to me, and he will surely not accuse his best friend as a liar. What a dilemma!",
				answers = { {
					"rerun",
					text = "He's a miner in the southern wing. Maybe he has lost the ring there... but even if I find the ring, no one will believe me. Someone should talk to Grombur. He's Rerun's best friend.",
					answers = { {
						"rehal",
						text = "He's a good emperor but I doubt he is wise enough to see the truth behind that false accusation against me. If just someone would find out the truth about that whole mess.",
						action = goes_to("JusticeForAll", 1, true), reset = true,
					} },
				} },
			} },
		} },
	},
	{
		"mission", when = at("JusticeForAll", 5),
		text = "WHAT?! I can't believe it. You saved my life... well, at least one week of it 'cause that would have been the time I had to spend in jail. If you want to, you can pass the door now and take a look at the northern mines. Have fun!",
		action = function(player)
			goes_to("JusticeForAll", 6)(player)
			goes_to("DoorNorthMine", 1)(player)
		end,
	},
})
