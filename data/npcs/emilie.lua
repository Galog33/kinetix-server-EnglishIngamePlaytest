local npcHandler = npc("Emilie", {
	-- ASSUMED(15.40): the sources do not show the clothes
	outfit = { look = 136, head = 78, body = 94, legs = 115, feet = 114 },
	messages = {
		greet = "Welcome, |PLAYERNAME|! It is time for the {vintage}!",
		farewell = "See you in the cellar!",
		walkaway = "See you in the cellar!",
	},
})

-- ASSUMED(15.40): her words
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	if MsgContains(message, "cellar") or MsgContains(message, "berr") or MsgContains(message, "vintage") then
		npcHandler:say("The Combined Magical Winterberry Society treads winterberries in its cellar. Do you want me to bring you there?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		if not MsgContains(message, "yes") then
			npcHandler:say("Maybe later.", npc, creature)
		elseif player:getItemCount(Vintage.config.berry) < Vintage.config.neededBerries then
			npcHandler:say("Come back with at least three bunches of winterberries. Many creatures carry them around.", npc, creature)
		else
			player:teleportTo(Vintage.config.cellar)
			Vintage.config.cellar:sendMagicEffect(CONST_ME_TELEPORT)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
