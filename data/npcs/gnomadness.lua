local npcHandler = npc("Gnomadness", {
	job = "trader",
	outfit = { look = 493, head = 110, body = 65, legs = 110, feet = 110 },
	says = {
		" I'll have to write that idea down.",
		"So many ideas, so little time",
		"Muhahaha!",
	},
	messages = {
		greet = "Hello and welcome in the Gnomprona Gardens",
	},
	answers = {
		{
			"hi",
			also = { "hello" },
			text = "Hello and welcome in the Gnomprona Gardens. If you want to change your {hazard} level, I 'm who you're looking for.",
			greets = true,
		},
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local hazard = Hazard.getByName("hazard.gnomprona-gardens")
	local current = hazard:getPlayerCurrentLevel(player)
	local maximum = hazard:getPlayerMaxLevel(player)

	if MsgContains(message, "hazard") then
		npcHandler:say("I can change your hazard level to spice up your hunt in the gardens. Your current level is set to " .. current .. ". And your maximum unlocked level is {" .. maximum .. "}. What level would you like to hunt in?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	else
		if npcHandler:getTopic(playerId) == 1 then
			local desiredLevel = tonumber(message:match("%d+")) or 0
			if desiredLevel <= 0 then
				npcHandler:say("I'm sorry, I don't understand. What hazard level would you like to set?", npc, creature)
				npcHandler:setTopic(playerId, 2)
				return true
			end
			if hazard:setPlayerCurrentLevel(player, desiredLevel) then
				npcHandler:say("Your hazard level has been set to " .. desiredLevel .. ". Good luck!", npc, creature)
				if desiredLevel >= 6 and not player:kv():scoped("primal-ordeal"):get("received-prize") then
					player:addMount(202)
					player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Congratulations you received the Noxious Ripptor mount.")
					player:addAchievement("Ripp-Ripp Hooray!")
					player:addItem(39546, 1)
					player:kv():scoped("primal-ordeal"):set("received-prize", true)
					npcHandler:say("You've achieved the necessary hazard level. As a reward, you've received the Noxious Ripptor mount and a primal bag.", npc, creature)
				end
			else
				npcHandler:say("You can't set your hazard level higher than your maximum unlocked level.", npc, creature)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
