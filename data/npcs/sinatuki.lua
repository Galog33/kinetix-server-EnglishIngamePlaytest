local fishsID = { 7158, 7159 }

local npcHandler = npc("Sinatuki", {
	job = "trader",
	outfit = { look = 260 },
	answers = {
		{ "chuqua", text = "Chuqua jamjam!! Tiyopa Sinatuki?" },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)

	if MsgContains(message, "Nupi") then
		if player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) >= 3 and player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) >= 5 then
			for i = 1, #fishsID do
				if player:getItemCount(fishsID[i]) >= 100 then
					player:removeItem(fishsID[i], 100)
					player:addItem(7290, 5)
					player:addAchievement("Jamjam")
					npcHandler:say("Jinuma, suvituka siq chuqua!! Nguraka, nguraka! <happily takes the food from you and gives you five glimmering crystals>", npc, creature)
					break
				elseif player:getItemCount(fishsID[i]) >= 99 then
					player:removeItem(fishsID[i], 99)
					player:addItem(7290, 5)
					player:addAchievement("Jamjam")
					npcHandler:say("Jinuma, suvituka siq chuqua!! Nguraka, nguraka! <happily takes the food from you>", npc, creature)
					break
				else
					npcHandler:say("Kisavuta! <giggles>", npc, creature)
				end
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
