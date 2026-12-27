local npcHandler = npc("Gnominus", {
	job = "banker",
	outfit = { look = 493, body = 85, legs = 85 },
	messages = {
		greet = "Hi there! Welcome to my little {tavern}.",
	},
})

-- transcript for buying fresh mushroom beer is probably wrong except for the case where you buy it
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "recruitment") then
		if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.QuestLine) == 3 then
			npcHandler:say("Your examination is quite easy. Just step through the green crystal apparatus in the south! We will examine you with what we call g-rays. Where g stands for gnome of course ...", npc, creature)
			npcHandler:say("Afterwards walk up to Gnomedix for your ear examination.", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "tavern") then
		npcHandler:say("I provide the population with some fresh alcohol-free mushroom {beer}!", npc, creature)
	elseif MsgContains(message, "beer") then
		npcHandler:say("Do you want some mushroom beer for 10 gold?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "apparatus") then
			npcHandler:say("Don't be afraid. It won't hurt! Just step in!", npc, creature)
			player:setStorageValue(Storage.Quest.U9_60.BigfootsBurden.QuestLine, 4)
			npcHandler:setTopic(playerId, 0)
		end
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			if player:getMoney() + player:getBankBalance() >= 10 then
				npcHandler:say("And here it is! Drink it quick, it gets stale quite fast!", npc, creature)
				player:removeMoneyBank(10)
				local beerItem = player:addItem(15794)
				if beerItem then
					beerItem:decay()
				end
			else
				npcHandler:say("You do not have enough money.", npc, creature)
			end
		else
			npcHandler:say("Come back later.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
