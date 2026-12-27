local npcHandler = npc("Pig", {
	outfit = { look = 60 },
	messages = {
		greet = "Oink.",
		farewell = "Bye.",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "how are you", text = "Oh well. I am cursed to live in this unworthy shape but I still hope that the curse will be lifted one day." },
		{ "best kisser", text = "You probably have the potential. If your kiss does not lift the curse, travel the world to learn more about kissing." },
		{ "princess", text = "An evil witch has cursed me to live as a pig until the best kisser in the world gives me a kiss." },
		{ "kissing", text = "Learn as much about kissing as you can. I'm sure you can learn the basics in the major cities. To refine your skill you might need to travel to the countryside, explore sparsely populated areas and even face some dangers." },
		{ "curse", text = "An evil witch has cursed me to live as a pig until the best kisser in the world gives me a kiss." },
		{ "name", text = "My name is Shantalla." },
		{ "time", text = "Where do you think I'd wear a watch?" },
		{ "lift", text = "Only a kiss of the king of all kissers will break the curse." },
		{ "oink", text = "Don't kill me! I taste bad!" },
		{ "job", text = "Once I was a beautiful princess but now I'm only an ordinary pig without much dignity!" },
		{ "pig", text = "It's just the appearance. Inside I am still the beautiful princess I used to be." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "kiss") then
		npcHandler:say("Do you want to try to release me with a kiss?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Mhm Uhhh. Not bad, not bad at all! But you can still improve your skill a LOT.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
