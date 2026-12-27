local npcHandler = npc("Sebastian", {
	job = "banker",
	outfit = { look = 151, head = 57, body = 52, legs = 109, feet = 115, addons = 3 },
	messages = {
		greet = "Greetings, daring adventurer. If you need a {passage}, let me know.",
		farewell = "Good bye.",
		walkaway = "Oh well.",
	},
	answers = {
		{
			"liberty bay",
			text = "Do you want to sail Liberty Bay for |TRAVELCOST|?",
			cost = 50,
			discount = "postman",
			yes = { travel = Position(32316, 32702, 7) },
			no = "We would like to serve you some time.",
		},
		{
			"nargor",
			text = "Do you want to sail Nargor for |TRAVELCOST|?",
			cost = 50,
			discount = "postman",
			yes = { travel = Position(32025, 32812, 7) },
			no = "We would like to serve you some time.",
		},
		{ "passage", text = "Where do you want to go? To {Liberty bay} or to {Nargor}?" },
		{ "job", text = "I am the captain of this ship." },
		{ "captain", text = "I am the captain of this ship." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if MsgContains(message, "nargor") then
		if player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.AccessToNargor) == 1 then
			npcHandler:say("Do you want to sail Nargor for 50 gold coins?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.AccessToNargor) == 1 then
				if player:removeMoneyBank(50) then
					npcHandler:say("Set the sails!", npc, creature)
					player:teleportTo(Position(32024, 32813, 7))
					player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
					npcHandler:setTopic(playerId, 0)
				end
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
