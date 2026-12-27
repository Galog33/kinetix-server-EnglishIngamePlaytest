local npcHandler = npc("Faloriel", {
	job = "banker",
	outfit = { look = 159, head = 113, body = 100, legs = 29, feet = 97 },
	still = true,
	says = {
		"Health potions! Mana potions! Buy them here!",
		"All kinds of potions available here!",
	},
	shop = {
		{ "empty potion flask", sell = 5 },
		{ "empty potion flask", id = 284, sell = 5 },
		{ "empty potion flask", id = 285, sell = 5 },
		{ "great health potion", buy = 225 },
		{ "great mana potion", buy = 158 },
		{ "superior mana potion", buy = 254 },
		{ "distilled superior mana potion", buy = 381 },
		{ "distilled ultimate mana potion", buy = 732 },
		{ "great spirit potion", buy = 254 },
		{ "health potion", buy = 50 },
		{ "mana potion", buy = 56 },
		{ "strong health potion", buy = 115 },
		{ "strong mana potion", buy = 108 },
		{ "supreme health potion", buy = 650 },
		{ "ultimate health potion", buy = 379 },
		{ "ultimate mana potion", buy = 488 },
		{ "ultimate spirit potion", buy = 488 },
		{ "vial", sell = 5 },
	},
	messages = {
		greet = "Greetings, dear guest and welcome to my {potion} shop.",
		walkaway = "Well, bye then.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "ring") then
		if player:getStorageValue(Storage.Quest.U12_20.KilmareshQuest.Fifth.Memories) == 1 then
			npcHandler:say("So, the Librarian sent you. Well, yes, I have a vial of the hallucinogen you need. I'll give it to you for 1000 gold. Do you agree?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("I don't have anything to offer you regarding a ring.", npc, creature)
		end
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		if player:getMoney() + player:getBankBalance() >= 1000 then
			npcHandler:say("Great. Here, take it.", npc, creature)
			player:removeMoneyBank(1000)
			player:addItem(31350, 1)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say("You do not have enough money.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_SET_INTERACTION, onAddFocus)

npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, onReleaseFocus)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
