local pouches = include("world_changes").counter("swamp_fever.pouches")

local npcHandler = npc("Ottokar", {
	job = "trader",
	outfit = { look = 153, head = 132, body = 121, legs = 120, feet = 114, addons = 3 },
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "belongings of deceasead") or MsgContains(message, "medicine") then
		if player:getItemCount(12517) > 0 then
			npcHandler:say("Did you bring me the medicine pouch?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("I need a {medicine pouch}, to give you the {belongings of deceased}. Come back when you have them.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		if player:removeItem(12517, 1) then
			player:addItem(12413, 1)
			player:addAchievementProgress("Doctor! Doctor!", 100)
			pouches.add()
			npcHandler:say("Here you are", npc, creature)
		else
			npcHandler:say("You do not have the required items.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
