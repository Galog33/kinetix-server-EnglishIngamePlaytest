local pirats = include("quests/pirats")

local npcHandler = npc("Eustacio", {
	outfit = { look = 471, head = 97, body = 110, legs = 71, feet = 116, addons = 2 },
})

local function greetCallback(npc, creature)
	local player = Player(creature)

	if pirats.points(player:own()) >= pirats.PIED_PIPER then
		player:addAchievement("Pied Piper")
	end
	if player:getStorageValue(Storage.Quest.U12_60.APiratesTail.RascacoonShortcut) == 1 then
		npcHandler:setMessage(MESSAGE_GREET, {
			"Hello my friend. What a delight to see you, even on a {busy} day. I see you already talked to my agent. I'm willing to lend you my boat if you want to take a {shortcut}. ...",
		})
	else
		npcHandler:setMessage(MESSAGE_GREET, "Hello my friend. What a delight to see you, even on a busy day. You can check your status or ask me about the location of ongoing raids.")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	if MsgContains(message, "name") then
		npcHandler:say("I am Eustacio. At your service.", npc, creature)
	elseif MsgContains(message, "status") then
		-- ASSUMED(15.40): the words.
		npcHandler:say(("You have earned %d points in the fight against the pirats."):format(pirats.points(player:own())), npc, creature)
	elseif MsgContains(message, "time") then
		npcHandler:say("It's just the time to make a fortune.", npc, creature)
	elseif MsgContains(message, "busy") or MsgContains(message, "job") then
		npcHandler:say(" I am an aspiring businessman, who thrives to climb the ladder of success in the Venorean society.", npc, creature)
	elseif MsgContains(message, "shortcut") then
		if player:getStorageValue(Storage.Quest.U12_60.APiratesTail.RascacoonShortcut) == 1 then
			npcHandler:say({
				"You are trustworthy enough to take my boat. My agent made sure it takes me to their island. Do you want to take it?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			creature:teleportTo(Position(33774, 31347, 7))
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
