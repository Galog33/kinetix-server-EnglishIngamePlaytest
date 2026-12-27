local tomes = Storage.Quest.U8_54.TheNewFrontier.TomeofKnowledge

local npcHandler = npc("Swolt", {
	outfit = { look = 160, head = 77, body = 80, legs = 79, feet = 97 },
	shop = {
		{ "bread", buy = 4 },
		{ "bunch of ripe rice", sell = 75 },
		{ "cheese", buy = 6 },
		{ "ectoplasmic sushi", sell = 300 },
		{ "ham", buy = 8 },
		{ "meat", buy = 5 },
		{ "mug of beer", id = 2880, buy = 2, count = 3 },
		{ "mug of water", id = 2880, buy = 1, count = 1 },
		{ "terramite eggs", sell = 50 },
	},
	messages = {
		trade = "Take a look, but not a sip before you've paid. And I hope it stays like this and you don't get any strange ideas about {rice}.",
	},
	answers = {
		{ "job", text = "Well, you see me standing behind a bar. Selling drinks. Food. And stuff. Now try figuring out what I could be making a living of down here." },
		{ "food", also = { "offer%f[%A]", "drinks", "buy", "sell", "equipment", "goods", "stuff", "ware" }, text = "I can offer you bread, cheese, ham, or meat. And as drinks we serve beer and water. If you'd like to see what we have to offer, just ask me for a trade." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "rice") and player:getStorageValue(tomes) > 3 then
		npcHandler:say("Aaargh! Cael and his strange thoughts! He bugged me so long about the lizard culture that I eventually agreed to prepare that rice for you if you need it. I need one ripe rice plant to prepare ten rice balls. OK?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		if player:getItemCount(10328) > 0 then
			npcHandler:say(string.format("Here you go. %d rice balls. Hope you buy a beer with them at least.", player:getItemCount(10328) * 10), npc, creature)
			player:addItem(10329, player:getItemCount(10328) * 10)
			player:removeItem(10328, player:getItemCount(10328))
		else
			npcHandler:say("You don't have a ripe rice plant. Thank fire and earth I was spared.", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
