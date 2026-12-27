local ThreatenedDreams = Storage.Quest.U11_40.ThreatenedDreams

local npcHandler = npc("Ghostly Wolf", {
	outfit = { look = 730 },
	-- In the official game it is only there at night, which is not done yet.
	messages = {
		greet = "You are speaking the language of animals? I'm surprised. But I'm not in the right mood for a chat.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "mission") then
		if player:getStorageValue(ThreatenedDreams.Mission01[1]) == 5 then
			npcHandler:say({
				"I'm heartbroken, traveler. Some months ago, I was taking care of my three newborn whelps. They just opened their eyes and started exploring the wilderness as a hunter came by. ...",
				"He shot me and took my three puppies with him. I have no idea where he brought them or whether they are still alive. This uncertainty harrows me and thus I'm unable to find peace. Will you help me?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(ThreatenedDreams.Mission01[1]) == 9 then
			npcHandler:say("I guess I will stick around for a time to watch over the grave. After this final watch I will find peace, I can feel this. Thank you, human being. You redeemed me.", npc, creature)
			player:setStorageValue(ThreatenedDreams.Mission01[1], 10)
			npcHandler:setTopic(playerId, 0)
		elseif player:getStorageValue(ThreatenedDreams.Mission01[1]) >= 10 then
			npcHandler:say("I guess I will stick around for a time to watch over the grave. After this final watch I will find peace, I can feel this. Thank you, human being. You redeemed me.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say("You are not on that mission.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"I didn't dare hope for it! The man told something about selling my babies to the orcs so they could train them as war wolves. ...",
				"I guess he mentioned Ulderek's Rock. Please search for them and - be they alive or not - return and tell me what happened to them.",
			}, npc, creature)
			player:setStorageValue(ThreatenedDreams.Mission01[1], 6)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "no") then
		npcHandler:say("Then not.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
