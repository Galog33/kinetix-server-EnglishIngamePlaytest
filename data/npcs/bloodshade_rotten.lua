local npcHandler = npc("Bloodshade Rotten", {
	name = "A Bloodshade",
	outfit = { look = 1414 },
	still = true,
	messages = {
		greet = "Mortal! If you are on a {quest} to serve the blood god, my master - be greeted!",
		walkaway = "Bye.",
		farewell = "Bye, |PLAYERNAME|.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if RottenBlood.onSayToBloodshade(npcHandler, npc, player, message:lower()) then
		return true
	end

	local access = player:kv():scoped("rotten-blood-quest"):get("access") or 0
	if access == 5 then
		npcHandler:say("You already have started this quest.", npc, creature)
		npcHandler:setTopic(playerId, 0)
		return true
	end

	message = message:lower()
	if MsgContains(message, "quest") then
		npcHandler:say({
			"First you must fight the two pairs of evil twins that lurk in the realm beyond here. ...",
			"Only when you are victorious over all four of them, your path to the source of vileness, the path to Bakragore will be opened. ...",
			"And even this victory will only be the beginning.",
		}, npc, creature)
		player:kv():scoped("rotten-blood-quest"):set("access", 5)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
