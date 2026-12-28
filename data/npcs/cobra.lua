local npcHandler = npc("Cobra", {
	outfit = { item = 2054 },
	still = true,
})

local TREASURE = "U7_4.TheAncientTombs.ThalasTreasure"

-- It never talks: whoever comes poisoned bears the mark and is let in.
npcHandler:setCallback(CALLBACK_GREET, function(npc, player)
	local own = player:own()
	if not own:is_ill("poison") then
		npcHandler:say("Begone! Hissssss! You bear not the mark of the cobra!", npc, player)
		return false
	end
	own:message("Venture the path of decay!")
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	player:teleportTo(Position(33396, 32836, 14))
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	if own:quest(TREASURE) <= 1 then
		own:set_quest(TREASURE, 2)
	end
	return false
end)
