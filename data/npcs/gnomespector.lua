local npcHandler = npc("Gnomespector", {
	outfit = { look = 493, head = 59, body = 59, legs = 59, feet = 58 },
	messages = {
		greet = "Hello fearless {recruit}.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if not player then
		return false
	end

	if MsgContains(message, "recruit") then
		if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.QuestLine) == 6 then
			npcHandler:say({
				"Your examination is quite easy. Just step through the green crystal {apparatus} in the south! We will examine you with what we call g-rays. Where g stands for gnome of course ...",
				"Afterwards walk up to Gnomedix for your ear examination.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U9_60.BigfootsBurden.QuestLine, 8)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "apparatus") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Don't be afraid. It won't hurt! Just step in!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
