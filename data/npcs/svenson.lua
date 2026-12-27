local npcHandler = npc("Svenson", {
	job = "banker",
	outfit = { look = 129, head = 77, body = 113, legs = 105, feet = 86 },
	answers = {
		{
			"tibia",
			text = "Do you want to sail back to Tibia?",
			cost = 0,
			yes = { travel = Position(32235, 31674, 7) },
			no = "We would like to serve you some time.",
		},
		{
			"senja",
			text = "Do you want to sail Senja for |TRAVELCOST|?",
			cost = 10,
			yes = { travel = Position(32128, 31664, 7) },
			no = "We would like to serve you some time.",
		},
		{
			"vega",
			text = "Do you want to sail Vega for |TRAVELCOST|?",
			cost = 10,
			yes = { travel = Position(32020, 31692, 7) },
			no = "We would like to serve you some time.",
		},
		{ "passage", text = "Where do you want to go? To {Tibia}, {Senja} or {Vega}?" },
		{ "job", text = "I am the captain of this ship." },
		{ "captain", text = "I am the captain of this ship." },
		-- Dialogue keywords the NPC answers on the official server
		{ "ferries", text = "Our ferries are strong enough to stand the high waves of the Nordic Ocean." },
		{ "ferry", text = "Our ferries are strong enough to stand the high waves of the Nordic Ocean." },
		{ "ice islands", text = "We serve the routes to Senja, Folda, and Vega, and back to Tibia." },
		{ "folda", text = "This island is Folda." },
		{ "name", text = "My name is Svenson from the Nordic Tibia Ferries." },
		{ "anderson", text = "The four of us are the captains of the Nordic Tibia Ferries." },
		{ "carlson", text = "The four of us are the captains of the Nordic Tibia Ferries." },
		{ "nielson", text = "The four of us are the captains of the Nordic Tibia Ferries." },
		{ "svenson", text = "The four of us are the captains of the Nordic Tibia Ferries." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "heavy ball") then
		npcHandler:say("Do you want to buy a heavy ball for 123 gold?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			local player = Player(creature)
			if player:getMoney() + player:getBankBalance() >= 123 then
				npcHandler:say("Here it is.", npc, creature)
				player:addItem(10340, 1)
				player:removeMoneyBank(123)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
