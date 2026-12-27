local npcHandler = npc("Battlemart", {
	job = "trader",
	outfit = { look = 1020, head = 57, body = 113, legs = 95, feet = 113, addons = 3 },
	messages = {
		greet = "It is good to see you. I'm always at your {shop options}",
		farewell = "Farewell, |PLAYERNAME|, I'll be here if you need me again.",
		walkaway = "Come back soon!",
		trade = "Of course, just browse through my wares. Or do you want to look only at " .. GetFormattedShopCategoryNames(SupplyShopConfigTable) .. ".",
	},
})

local function creatureSayCallback(npc, player, type, message)
	local categoryTable = SupplyShopConfigTable[message:lower()]
	if MsgContains(message, "shop options") then
		npcHandler:say("I sell a selection of " .. GetFormattedShopCategoryNames(SupplyShopConfigTable), npc, player)
	elseif categoryTable then
		local remainingCategories = npc:getRemainingShopCategories(message:lower(), SupplyShopConfigTable)
		npcHandler:say("Of course, just browse through my wares. You can also look at " .. remainingCategories .. ".", npc, player)
		npc:openShopWindowTable(player, categoryTable)
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
