local npcHandler = npc("A Starving Dog", {
	job = "trader",
	outfit = { look = 258 },
	messages = {
		walkaway = "",
	},
	answers = {
		{ "sniffler", text = "<sniff>", greets = true },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "meat") then
		if player:removeItem(3577, 1) then
			npcHandler:say("<munch>", npc, creature)
			if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission01) == 1 then
				player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline, 2)
				player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission01, 2) -- Questlog The Ice Islands Quest, Befriending the Musher
			end
			npcHandler:removeInteraction(npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
