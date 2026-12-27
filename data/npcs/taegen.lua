local ThreatenedDreams = Storage.Quest.U11_40.ThreatenedDreams

local npcHandler = npc("Taegen", {
	outfit = { look = 980, head = 100, body = 41, legs = 94, feet = 41 },
	says = {
		"Id like to take a walk with Aurita.",
		"I miss Aurita golden hair.*sigh*",
		"Pas in boldly tyll thow com to an hall the feyrist undir sky ... *sings*",
	},
	shop = {
		{ "arrow", buy = 3 },
		{ "blue quiver", buy = 400 },
		{ "bolt", buy = 4 },
		{ "bow", buy = 400, sell = 100 },
		{ "crossbow", buy = 500, sell = 120 },
		{ "crystalline arrow", buy = 20 },
		{ "diamond arrow", id = 35901, buy = 130 },
		{ "drill bolt", buy = 12 },
		{ "earth arrow", buy = 5 },
		{ "envenomed arrow", buy = 12 },
		{ "flaming arrow", buy = 5 },
		{ "flash arrow", buy = 5 },
		{ "onyx arrow", buy = 7 },
		{ "piercing bolt", buy = 5 },
		{ "power bolt", buy = 7 },
		{ "prismatic bolt", buy = 20 },
		{ "quiver", buy = 400 },
		{ "red quiver", buy = 400 },
		{ "royal spear", buy = 15 },
		{ "shiver arrow", buy = 5 },
		{ "sniper arrow", buy = 5 },
		{ "spear", buy = 9, sell = 3 },
		{ "spectral bolt", id = 35902, buy = 70 },
		{ "tarsal arrow", buy = 6 },
		{ "throwing star", buy = 42 },
		{ "vortex bolt", buy = 6 },
	},
	messages = {
		greet = "Be greeted, mortal being!",
		farewell = "May enlightenment be your path, |PLAYERNAME|.",
		walkaway = "May enlightenment be your path, |PLAYERNAME|.",
		trade = " Im carving bolts and arrows and i also craft bows anda spears.If you'd like to buy some ammunition, take a look.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "mission") then
		if player:getStorageValue(ThreatenedDreams.Mission03[1]) < 1 then
			npcHandler:say({
				"Yes, there is something. It's a bit embarassing, you must promise not to tell anyone else. I'm in love with Aurita. Well, that wouldn't be a reson to be ashamed, but she is a mermaid. ...",
				"A faun on the other hand is inhabiting the forests, dancing with fairies and, well, nymphs. But I lost my heart to the lovely Aurita. I can't help it. We would love to spend some time together, but not just sitting on the beach. ...",
				"I'd love to show her the deep forest I love so much. I have an idea but I can't do it alone. Would you help me?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(ThreatenedDreams.Mission03[1]) == 1 then
			npcHandler:say({
				"There is a fairy who once told me about this spell. Perhaps she will share her knowledge. You can find her in a small fairy village in the southwest of Feyrist.",
			}, npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif player:getStorageValue(ThreatenedDreams.Mission03[1]) == 2 and player:getItemCount(25782) >= 1 then
			npcHandler:say({
				"We are so happy. Now Aurita can take a walk on the beach. But I still can't visit her secret underwater grotto. To achieve this, we need something else: a very rare plant called raven herb. ...",
				"If eaten it allows an air breathing creature to breathe underwater for a while. Please find this plant for me. But know that you'll only find it at night. It resembles a common fern but its leaves are of a lighter green.",
			}, npc, creature)
			player:removeItem(25782, 1)
			player:setStorageValue(ThreatenedDreams.Mission03[1], 3)
			player:setStorageValue(ThreatenedDreams.Mission03.UnlikelyCouple, 4)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say({
				"Thank you! We are so happy. Now Aurita can take a walk on the beach. And I can visit her secret underwater grotto.",
			}, npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "sun catcher") then
		if player:getStorageValue(ThreatenedDreams.Mission03[1]) == 3 then
			npcHandler:say({
				"Have you found some raven herb?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif player:getStorageValue(ThreatenedDreams.Mission03[1]) == 4 then
			npcHandler:say({
				"Thank you again, mortal being. A sun catcher is similar to a dream catcher but other than the latter it can preserve sunlight rather than bad dreams. I can craft one out of enchanted branches of a fairy tree as well as several enchanted gems. ...",
				"The branches are no problem, I will find some in the forest. But I don't have any gems. If you bring me some, I can craft a sun catcher for you. Do you have gems?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"That's very kind of you, my friend! Listen: I know there is a spell to transform her fishtail into legs. It is a temporary effect, so she could return to the ocean as soon as the spell ends. Unfortunately I don't know how to cast this spell. ...",
				"But there is a fairy who once told me about it. Perhaps she will share her knowledge. You can find her in a small fairy village in the southwest of Feyrist.",
			}, npc, creature)
			player:setStorageValue(ThreatenedDreams.Mission03[1], 1)
			player:setStorageValue(ThreatenedDreams.Mission03.UnlikelyCouple, 1)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:getItemCount(5953) > 0 then
				npcHandler:say({
					"Thank you, friend! Now I can visit Aurita in her underwater grotto!",
				}, npc, creature)
				player:removeItem(5953, 1)
				npcHandler:setTopic(playerId, 3)
				player:setStorageValue(ThreatenedDreams.Mission03[1], 4)
			else
				npcHandler:say({
					"Please find this plant for me. But know that you'll only find it at night. It resembles a common fern but its leaves are of a lighter green.",
				}, npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:getStorageValue(ThreatenedDreams.Mission03.DarkSunCatcher) == 1 then
				npcHandler:say({
					"I already crafted one sun catcher for you.",
				}, npc, creature)
			elseif player:getItemCount(675) >= 2 and player:getItemCount(676) >= 2 and player:getItemCount(677) >= 2 and player:getItemCount(678) >= 2 and player:getStorageValue(ThreatenedDreams.Mission03.DarkSunCatcher) < 1 then
				npcHandler:say({
					"Alright, I will craft a sun catcher for you.",
				}, npc, creature)
				player:removeItem(675, 2)
				player:removeItem(676, 2)
				player:removeItem(677, 2)
				player:removeItem(678, 2)
				player:addItem(25733, 1)
				player:setStorageValue(ThreatenedDreams.Mission03.DarkSunCatcher, 1)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say({
					"I don't have any gems. If you bring me some, I can craft a sun catcher for you. Do you have gems?",
				}, npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	elseif MsgContains(message, "no") then
		npcHandler:say("Then not.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
