local npcHandler = npc("Elvith", {
	job = "banker",
	outfit = { look = 159, head = 76, body = 3, feet = 76 },
	shop = {
		{ "drum", id = 14253, buy = 140 },
		{ "lute", buy = 195 },
		{ "lyre", buy = 120 },
		{ "simple fanfare", buy = 150 },
	},
	messages = {
		greet = "Ashari |PLAYERNAME|.",
		walkaway = "Asha Thrazi, |PLAYERNAME|!",
		farewell = "Asha Thrazi, |PLAYERNAME|!",
	},
	answers = {
		{ "job", text = "I sell musical instruments of many kinds." },
		{ "instruments", text = "I sell lyres, lutes, drums, and simple fanfares." },
		{ "music", text = "Music is an attempt to condensate emotions in harmonies and save them for the times to come." },
		{ "time", text = "Time has its own song. Close your eyes and listen to the symphony of the seasons." },
		{ "song", text = "Everything is a song. Life, death, history ... everything. To listen to the song of something is the first step to understand it." },
		{ "melody", text = "Everything is a song. Life, death, history ... everything. To listen to the song of something is the first step to understand it." },
		{ "elf", text = "We are the most graceful of all races. We feel the music of the universe in our hearts and souls." },
		{ "kuridai", text = "They could dig some halls for a big musical event, but they won't listen to me about that matter." },
		{ "teshial", text = "I bet they were great musicians." },
		{ "crunor", text = "That is some god the humans worship. Our pople are not interested in this gods anymore." },
		{ "human", text = "They are too loud and don't even understand the concept of a melody." },
		{ "deraisim", text = "The other deraisim are too much concerned with mastering the nature so they don't listen to its music anymore." },
		{ "cenath", text = "The Cenath think they know the 'art' but the only true art is the music." },
		{ "troll", text = "I went down to the mines and tried to lighten up their spirit, the foolish creatures did not listen to my songs, though." },
		{ "magic", text = "Sorry, I don't feel like teaching magic today." },
		{ "hellgate", text = "For the worst of crimes, criminals are cast into hellgate. It is said no one can return from there. Since it is not actually forbidden to enter hellgate, you might convince Elathriel to grant you entrance." },
		-- Greeting message
		{ "ashari", text = "Ashari, |PLAYERNAME|.", greets = true },
		--Farewell message
		{ "asgha thrazi", text = "Asha Thrazi, |PLAYERNAME|.", parts = true },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "songs of the forest") then
		npcHandler:say({
			"The last issue I had was bought by Randor Swiftfinger. He was banished through the hellgate and probably took the book with him ...",
			"I would not recommend seeking him or the book there, but of course it is possible.",
		}, npc, creature)
	elseif MsgContains(message, "love poem") then
		npcHandler:say("Do you want to buy a poem scroll for 200 gold?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:setTopic(playerId, 0)
			local player = Player(creature)
			if not player:removeMoneyBank(200) then
				npcHandler:say("You don't have enough money.", npc, creature)
				return true
			end

			player:addItem(6119, 1)
			npcHandler:say("Here it is.", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
