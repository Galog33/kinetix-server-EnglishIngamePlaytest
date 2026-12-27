local npcHandler = npc("The Blind Prophet", {
	job = "sailor",
	outfit = { look = 117, head = 10, body = 20, legs = 30, feet = 40 },
	answers = {
		-- Don't forget npcHandler = npcHandler in the parameters. It is required for all StdModule functions!
		{ "name", text = "Me put name away name long ago. Now only blind prophet of ape people are." },
		{ "blind prophet", text = "Me is who in dreams speak to holy banana. Me divine the will of banana." },
		{ "job", text = "Me {prophet} and {guardian} is." },
		{ "prophet", text = "Me is who in dreams speak to holy banana. Me divine the will of banana." },
		{ "guardian", text = "Me guard the forbidden land behind the great palisade. If any want to enter, he must ask me for transport." },
		{ "forbidden land", text = "Me guard the forbidden land behind the great palisade. If any want to enter, he must ask me for transport." },
		{ "hairycles", text = "Good ape he is. Has to work hard to make other apes listen but you helped a lot." },
		{ "bong", text = " Our holy ancestor he is. Big as mountain. Lizards say they built palisade to keep him but we not believe ... We think Bong palisade built to have peace from pesky lizards. We respect peace of Bong, keep people away from forbidden land." },
		{ "lizards", text = " The lizards evil and vengeful are. Ape people on guard must be." },
		{ "ape", text = "Our people a lot to learn have. One day we might live in peace with you hairless apes, who knows." },
		{ "excalibug", text = "Me not know. Me seldom have visions of not banana related objects." },
		{ "port hope", text = "Hairless apes strange people are. " },
	},
})

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	npcHandler:setMessage(MESSAGE_GREET, "Be greeted, friend of the apes.")
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "transport") or MsgContains(message, "passage") then
		npcHandler:say("You want me to transport you to forbidden land?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			local questlineValue = player:getStorageValue(Storage.Quest.U7_6.TheApeCity.Questline)
			if questlineValue >= 15 then
				npcHandler:say("Take care!", npc, creature)
				local destination = Position(33025, 32580, 6)
				player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
				player:teleportTo(destination)
				destination:sendMagicEffect(CONST_ME_TELEPORT)
			else
				npcHandler:say("You are not worthy to be transported there yet.", npc, creature)
			end
		elseif MsgContains(message, "no") then
			npcHandler:say("Wise decision maybe.", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
