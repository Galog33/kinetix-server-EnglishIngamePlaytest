local npcHandler = npc("Demon Mother", {
	-- ASSUMED(15.40): the sources do not show the clothes
	outfit = { look = 35 },
	walks = { squares = 1 },
	messages = {
		greet = "Shhh! My {babies} are crying already!",
		farewell = "Quiet at last.",
		walkaway = "Quiet at last.",
	},
})

-- ASSUMED(15.40): her words
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	if MsgContains(message, "return") or MsgContains(message, "pleased") or (MsgContains(message, "baby") and player:getItemCount(DemonsLullaby.PLEASED) > 0) then
		npcHandler:say(DemonsLullaby.returnBaby(player), npc, creature)
	elseif MsgContains(message, "baby") or MsgContains(message, "babies") then
		if DemonsLullaby.quest:getMark(player, "returned") > 0 or DemonsLullaby.quest:getMark(player, "taken") > 0 then
			npcHandler:say("You already have one of my babies in your care, or you had one this year.", npc, creature)
		else
			npcHandler:say("They cry and cry, and I am so tired! Will you take one of them and please it for me?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		if not MsgContains(message, "yes") then
			npcHandler:say("Then go away before I lose my temper!", npc, creature)
		elseif DemonsLullaby.giveBaby(player) then
			npcHandler:say("Listen to it, then give it what it wants. Bring it back when it is {pleased}!", npc, creature)
		else
			npcHandler:say("You have no room for my baby!", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
