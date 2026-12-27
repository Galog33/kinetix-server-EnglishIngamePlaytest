local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline) >= 2 then
		player:setStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.GuardcaughtYou, 1)
		player:removeCondition(CONDITION_OUTFIT)
		player:removeItem(11328, 1)
		player:teleportTo(Position(33361, 31206, 8))
		player:say("The guards have spotted you. You were forcibly dragged into a small cell. It looks like you need to build another disguise.", TALKTYPE_MONSTER_SAY)
	end
	return true
end

local npcHandler = npc("Lizard Tunnel Guard", {
	job = "trader",
	outfit = { look = 338 },
	still = true,
})

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
