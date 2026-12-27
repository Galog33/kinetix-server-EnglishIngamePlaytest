local npcHandler = npc("Edron Guardsman", {
	outfit = { look = 131, head = 38, body = 19, legs = 57, feet = 95, addons = 1 },
	still = true,
})

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	npcHandler:say("Move on!", npc, creature)
	npcHandler:removeInteraction(npc, creature)
	npcHandler:resetNpc(npc, creature)
	return false
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
