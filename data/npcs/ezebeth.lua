local rathleton = include("quests/rathleton")

local npcHandler = npc("Ezebeth", {
	outfit = { look = 140, head = 96, body = 31, legs = 34, feet = 94, addons = 1 },
	messages = {
		greet = "Hello! I guess you are here for a {mission}.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "mission") then
		if player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission01) == -1 then
			npcHandler:say("Well, there is little where we need help beyond the normal tasks you can do for the city. However, there is one thing out of the ordinary where some {assistance} would be appreciated.", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("You already asked for a mission, go to the next.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "assistance") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("It's nothing really important, so no one has yet found the time to look it up. It concerns the town's beggars that have started to behave {strange} lately.", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "strange") then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("They usually know better than to show up in the streets and harass our citizens, but lately they've grown more bold or desperate or whatever. I ask you to investigate what they are up to. If necessary, you may scare them away a bit.", npc, creature)
			player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission01, 1) -- Mission 1 start
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "outfit") then
		if player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission18) == 1 and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Outfit) < 1 then
			npcHandler:say("Nice work, take your outfit.", npc, creature)
			player:addOutfit(610, 0)
			player:addOutfit(618, 0)
			player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Outfit, 1)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say("You already have the outfit.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "addon") then
		if player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Outfit) == 1 then
			local own = player:own()
			if player:getStorageValue(Storage.Quest.U10_50.GloothEngineerOutfits.Addon1) < 1 and rathleton.has_chosen_all(own, "shortcut") and rathleton.has_chosen_all(own, "dungeon") then
				npcHandler:say("Receive the first addon.", npc, creature)
				player:addOutfit(610, 1)
				player:addOutfit(618, 1)
				player:setStorageValue(Storage.Quest.U10_50.GloothEngineerOutfits.Addon1, 1)
				npcHandler:setTopic(playerId, 0)
			elseif player:getStorageValue(Storage.Quest.U10_50.GloothEngineerOutfits.Addon2) < 1 and rathleton.has_chosen_all(own, "boss") then
				npcHandler:say("Receive the second addon.", npc, creature)
				player:addOutfit(610, 2)
				player:addOutfit(618, 2)
				player:setStorageValue(Storage.Quest.U10_50.GloothEngineerOutfits.Addon2, 1)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say({
					"We provide addons to people dedicated to our city. So the first addon is granted to someone who has voted for each of the available shortcuts and each dungeon at least once. ...",
					"The second addon is granted to someone who has voted for each bossfight at least once.",
				}, npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
