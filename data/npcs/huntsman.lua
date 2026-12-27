local npcHandler = npc("Huntsman", {
	job = "banker",
	outfit = { look = 129, head = 95, body = 40, legs = 40, feet = 57, addons = 1 },
	messages = {
		walkaway = "Good bye. Take care.",
		farewell = "I can still see you.",
		greet = "Howdy partner.",
	},
	answers = {
		{ "job", text = "I'm just a simple {huntsman}." },
		{ "name", text = "Sorry, I don't think telling a stranger your name is a smart thing to do." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "huntsman") then
		npcHandler:say("I hunt game of all sorts to earn a living. I respect the {balance} of nature though and take only as much as I need.", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "balance") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"To be honest, I don't care too much about that spiritual balance thing. Better talk to {Benevola} about such things. ...",
				"As a matter of fact though, if too many animals are killed, things might rapidly change for the worse. ...",
				"So it's only practical thinking to keep the balance in mind as long as I can afford it.",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "benevola") then
		if npcHandler:getTopic(playerId) == 2 then
			player:addMapMark(Position(32596, 31746, 7), MAPMARK_FLAG, "Benevola's Hut")
			npcHandler:say("She is a bit overly concerned about that nature and balance stuff but she has a good heart. She is living in the woods between Carlin and Ab'Dendriel. I'll mark her hut on your map.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "white deer") then
		npcHandler:say("The white deer are somewhat sacred to the elves. Though their fur and antlers are rumoured to earn a decent amount of {gold} on the market, it's probably not worth the trouble.", npc, creature)
		npcHandler:setTopic(playerId, 3)
	elseif MsgContains(message, "gold") then
		if npcHandler:getTopic(playerId) == 3 then
			npcHandler:say("Just between you and me, I heard a guy named {Cruleo} is offering some handsome cash for the trophies of a white deer.", npc, creature)
			npcHandler:setTopic(playerId, 4)
		end
	elseif MsgContains(message, "cruleo") then
		if npcHandler:getTopic(playerId) == 4 then
			player:addMapMark(Position(32723, 31793, 7), MAPMARK_FLAG, "Cruleo's Hut")
			npcHandler:say("He has a house in the wilderness. Just between Ab'Dendriel and the orcland. I'll mark his hut on your map.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
