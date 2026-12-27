local condition = Condition(CONDITION_FIRE)
condition:setParameter(CONDITION_PARAM_DELAYED, 1)
condition:addDamage(10, 1000, -10)

local npcHandler = npc("Busty Bonecrusher", {
	outfit = { look = 139, head = 96, legs = 66, feet = 95 },
	says = { "Behave yourself as long as you are in Carlin, commoner!" },
	messages = {
		greet = "LONG LIVE THE QUEEN!",
		farewell = "LONG LIVE THE QUEEN!",
		walkaway = "LONG LIVE THE QUEEN!",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "fuck", "idiot", "asshole", "ass", "fag", "stupid", "tyrant", "shit", "lunatic" }, message) then
		npcHandler:say("Take this!", npc, creature)
		local player = Player(creature)
		player:getPosition():sendMagicEffect(CONST_ME_EXPLOSIONAREA)
		player:addCondition(condition)
		npcHandler:removeInteraction(npc, creature)
		npcHandler:resetNpc(npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
