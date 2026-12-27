local npcHandler = npc("Robson", {
	job = "banker",
	outfit = { look = 66 },
	says = {
		"<mumbles>",
		"Just great. Getting stranded on a remote underground isle was not that bad but now I'm becoming a tourist attraction!",
	},
	messages = {
		greet = "Hrmpf, I'd say welcome if I felt like lying.",
		farewell = "See you next time!",
		walkaway = "No patience at all!",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "steamboat", text = "What an irony. I was stranded here for years and now my isle becomes part of an regular shipping route. But so I have the best of both worlds. My solitude and provisions. That's enough for me." },
		{ "goblin", text = "You mean the little guy over there? I call him Lunch. He is my ... uhm friend ... I guess." },
		{ "lunch", text = "You won't believe it, but I found him in a giant fish that I captured. When I cut the beast in pieces, I saw a little goblin cowering inside. ... He did not seem to be a threat and I kind of adopted him. Since I captured the fish for lunch and it was lunchtime I named him Lunch. ... He learnt our language quite fast. Well at least the basics. He never bothered to improve his grammar but I'm no teacher anyway." },
		{ "name", text = "I'm Robson Stonespitter, Son of Earth of the Dragoneater fellowship." },
		{ "isle", text = "It seems there was once a building in the centre of the isle. The ruins are still there. Some of the pillars outside remind me of what I've seen in a bonelord hideout that we've raided when I was younger. ... The rest of the ruins here, though, does not fit into that. Either the isle has been populated by different inhabitants, or by some race that I don't know at all. ... Be it as it may, there has to be something about this isle that attracted inhabitants before me and I wonder what that might be. ... I could not figure it out in all those years though. So I doubt anyone can do that during my lifetime." },
		{ "job", text = "I was once a trader but after some years stranded on this remote isle, I felt that I liked that kind of life better and just stayed here even after steamships found that isle." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "parcel") then
		npcHandler:say("Do you want to buy a parcel for 15 gold?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "label") then
		npcHandler:say("Do you want to buy a label for 1 gold?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "yes") then
		local player = Player(creature)
		if npcHandler:getTopic(playerId) == 1 then
			if not player:removeMoneyBank(15) then
				npcHandler:say("Sorry, that's only dust in your purse.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:addItem(3503, 1)
			npcHandler:say("Fine.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			if not player:removeMoneyBank(1) then
				npcHandler:say("Sorry, that's only dust in your purse.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:addItem(3507, 1)
			npcHandler:say("Fine.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "no") then
		if table.contains({ 1, 2 }, npcHandler:getTopic(playerId)) then
			npcHandler:say("I knew I would be stuck with that stuff.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
