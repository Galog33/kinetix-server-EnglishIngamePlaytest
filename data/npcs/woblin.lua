local npcHandler = npc("Woblin", {
	job = "trader",
	outfit = { look = 297 },
	says = {
		"Stinky Old Nasty.",
		"Mine precious!",
	},
	messages = {
		greet = "Hi there human!",
		farewell = "Bye, bye!",
		walkaway = "Bye, bye!",
	},
	answers = {
		{ "goblins", text = "No part of clan. Me prefer company of {precious}. Or mirror image. Always nice to see pretty me!" },
		{ "minotaur", text = "Me not like minos either. Huge mean bullies! Woblin peaceful here." },
		{ "troll", text = "Me not like trolls. Big furry stinky trolls!" },
		{ "dwarf", "dwarves", text = "Mean short people, make Woblin's clan do slave work for them." },
		{ "cyclops", text = "Ugly stomping giants, always busy hammering stone." },
		{ "quest", text = "What you on quest for? Go leave Woblin alone with {precious}." },
		{ "help", text = "Fish good. Fish quiet and tasty. Woblin try to catch fishes, but... hm you could earn yourself {reward}!" },
		{ "trade", "offer", text = "Me not trade! Goods my precious now! By old goblin law all that one has in his pockets for two days is family heirloom! Me no part with my goods ... hm unless you provide Woblin with some {reward}!" },
		{ "key", text = "Lost what? Key?" },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "precious") then
		if player:getStorageValue(Storage.Quest.U10_55.Dawnport.TheDormKey) < 1 then
			npcHandler:say("Me not give key! Key my precious now!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
		if player:getStorageValue(Storage.Quest.U10_55.Dawnport.TheDormKey) == 1 then
			npcHandler:say(
				"Me not give key! Key my precious now! \z
				By old goblin law all that one has in his pockets for two days is family heirloom! \z
				Me no part with my precious ... hm unless you provide Woblin with some {reward}!",
				npc,
				creature
			)
			npcHandler:setTopic(playerId, 1)
		end
		if player:getStorageValue(Storage.Quest.U10_55.Dawnport.TheDormKey) >= 4 then
			npcHandler:say("You can keep lousy key! Didn't like it anymore anyway.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end

	if MsgContains(message, "reward") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say(
				"Me good angler but one fish eludes me since many many weeks. I call fish ''Old Nasty''. \z
				You might catch him in this cave, in that pond there. Bring me {Old Nasty} and I'll give you key!",
				npc,
				creature
			)
			player:setStorageValue(Storage.Quest.U10_55.Dawnport.TheDormKey, 2)
			npcHandler:setTopic(playerId, 0)
		end
	end

	if MsgContains(message, "old nasty") then
		if player:getStorageValue(Storage.Quest.U10_55.Dawnport.TheDormKey) >= 2 then
			npcHandler:say("You bring me Old Nasty?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	end

	if MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 2 then
			if player:getItemCount(21402) >= 1 then
				if player:removeItem(21402, 1) then
					npcHandler:say("You did it! That's my old arch enemy! Here take lousy key. Didn't like it anymore anyway.", npc, creature)
					local TheDormKey = player:addItem(21392, 1)
					TheDormKey:setActionId(103)
					player:setStorageValue(Storage.Quest.U10_55.Dawnport.TheDormKey, 4)
					npcHandler:setTopic(playerId, 0)
				end
			else
				npcHandler:say("You have not Old Nasty! Odd, you stink just like him though!", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
