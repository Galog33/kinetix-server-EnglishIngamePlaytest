local npcHandler = npc("Harsky", {
	outfit = { look = 131, head = 79, body = 79, legs = 79, feet = 79 },
	still = true,
	messages = {
		walkaway = "LONG LIVE THE KING!",
		farewell = "LONG LIVE THE KING! You may leave now!",
	},
	answers = {
		{ "hi", text = "MIND YOUR MANNERS COMMONER! To address the king greet with his title!", before_hello = true },
		{ "hello", text = "MIND YOUR MANNERS COMMONER! To address the king greet with his title!", before_hello = true },
		-- Greeting
		{ "hail king", text = "HAIL TO THE KING!", greets = true },
		{ "salutations king", text = "HAIL TO THE KING!", greets = true },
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
