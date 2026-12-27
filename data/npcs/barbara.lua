local npcHandler = npc("Barbara", {
	outfit = { look = 139, head = 78, body = 71, legs = 100, feet = 115 },
	still = true,
	messages = {
		walkaway = "LONG LIVE THE QUEEN!",
		farewell = "LONG LIVE THE QUEEN! You may leave now!",
	},
	answers = {
		{ "hi", text = "MIND YOUR MANNERS COMMONER! To address the queen greet with her title!", before_hello = true },
		{ "hello", text = "MIND YOUR MANNERS COMMONER! To address the queen greet with her title!", before_hello = true },
		-- Greeting
		{ "hail queen", text = "HAIL TO THE QUEEN!", greets = true },
		{ "salutations queen", text = "HAIL TO THE QUEEN!", greets = true },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "fuck", "idiot", "asshole", "ass", "fag", "stupid", "tyrant", "shit", "lunatic" }, message) then
		local player = Player(creature)
		local conditions = { CONDITION_POISON, CONDITION_FIRE, CONDITION_ENERGY, CONDITION_BLEEDING, CONDITION_PARALYZE, CONDITION_DROWN, CONDITION_FREEZING, CONDITION_DAZZLED, CONDITION_CURSED }
		for i = 1, #conditions do
			if player:getCondition(conditions[i]) then
				player:removeCondition(conditions[i])
			end
		end
		player:getPosition():sendMagicEffect(CONST_ME_EXPLOSIONAREA)
		player:addHealth(1 - player:getHealth())
		npcHandler:say("Take this!", npc, creature)
		npc:getPosition():sendMagicEffect(CONST_ME_YELLOW_RINGS)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
