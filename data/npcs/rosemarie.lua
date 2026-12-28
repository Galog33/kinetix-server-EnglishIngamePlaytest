-- Five seeds and an empty flower pot for a planted one, as often as somebody wants. ASSUMED(15.40): her words
local SEEDS, EMPTY_POT, PLANTED_POT = 647, 306, 316

local npcHandler = npc("Rosemarie", {
	outfit = { look = 137, head = 63, body = 119, legs = 102, feet = 82, addons = 3 },
	messages = {
		greet = "Hello, |PLAYERNAME|. June is the month of the {flowers}!",
		farewell = "May your flowers bloom.",
		walkaway = "May your flowers bloom.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	if MsgContains(message, "flower") or MsgContains(message, "seed") or MsgContains(message, "pot") then
		npcHandler:say("If you bring me five seeds and an empty flower pot, I will plant a beautiful flower for you. Do you have them with you?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		if not MsgContains(message, "yes") then
			npcHandler:say("Come back when you want one.", npc, creature)
		elseif player:getItemCount(SEEDS) < 5 or player:getItemCount(EMPTY_POT) < 1 then
			npcHandler:say("I need five seeds and an empty flower pot, dear.", npc, creature)
		else
			player:removeItem(SEEDS, 5)
			player:removeItem(EMPTY_POT, 1)
			player:addItem(PLANTED_POT, 1)
			npcHandler:say("Here you are. Water it every day with a watering can, and you will see what grows in it!", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
