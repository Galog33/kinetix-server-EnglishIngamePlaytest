local npcHandler = npc("Perod", {
	job = "banker",
	outfit = { look = 128, head = 39, body = 125, legs = 29, feet = 114 },
	says = { "Stop by before embarking on your great adventure! Distance weapons and general equipment on sale today!" },
	shop = {
		{ "arrow", buy = 3 },
		{ "black book", id = 2838, buy = 15 },
		{ "blue book", id = 2844, sell = 20 },
		{ "blue quiver", buy = 400 },
		{ "bolt", buy = 4 },
		{ "bottle", buy = 3 },
		{ "bow", buy = 400, sell = 400 },
		{ "brown book", id = 2837, buy = 15 },
		{ "bucket", buy = 4 },
		{ "camouflage backpack", buy = 20 },
		{ "camouflage bag", buy = 5 },
		{ "candelabrum", id = 2912, buy = 8 },
		{ "candlestick", buy = 2 },
		{ "closed trap", buy = 280 },
		{ "crossbow", buy = 500, sell = 500 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "crusher", buy = 500 },
		{ "crystalline arrow", buy = 20 },
		{ "cup", id = 2884, buy = 2 },
		{ "diamond arrow", id = 35901, buy = 130 },
		{ "document", id = 2818, buy = 12 },
		{ "drill bolt", buy = 12 },
		{ "earth arrow", buy = 5 },
		{ "envenomed arrow", buy = 12 },
		{ "fishing rod", buy = 150, sell = 40 },
		{ "flaming arrow", buy = 5 },
		{ "flash arrow", buy = 5 },
		{ "gemmed book", id = 2842, sell = 100 },
		{ "green book", id = 2846, sell = 15 },
		{ "greeting card", buy = 30 },
		{ "grey small book", id = 2839, buy = 15 },
		{ "hand auger", buy = 25 },
		{ "inkwell", buy = 10, sell = 8 },
		{ "jug", id = 7244, buy = 10 },
		{ "machete", buy = 40, sell = 6 },
		{ "mug", buy = 4 },
		{ "net", id = 31489, buy = 50 },
		{ "onyx arrow", buy = 7 },
		{ "orange book", id = 2843, sell = 30 },
		{ "parchment", id = 2817, buy = 8 },
		{ "pick", buy = 50, sell = 15 },
		{ "piercing bolt", buy = 5 },
		{ "plate", buy = 6 },
		{ "power bolt", buy = 7 },
		{ "present", id = 2856, buy = 10 },
		{ "prismatic bolt", buy = 20 },
		{ "quiver", buy = 400 },
		{ "red quiver", buy = 400 },
		{ "rope", buy = 50, sell = 15 },
		{ "royal spear", buy = 15 },
		{ "scroll", id = 2815, buy = 5 },
		{ "scythe", buy = 50, sell = 10 },
		{ "shiver arrow", buy = 5 },
		{ "shovel", buy = 50, sell = 8 },
		{ "sniper arrow", buy = 5 },
		{ "spear", buy = 9, sell = 3 },
		{ "spectral bolt", id = 35902, buy = 70 },
		{ "tarsal arrow", buy = 6 },
		{ "throwing star", buy = 42 },
		{ "torch", buy = 2 },
		{ "vortex bolt", buy = 6 },
		{ "watch", id = 6092, buy = 20 },
		{ "wooden hammer", sell = 15 },
		{ "worm", buy = 1 },
	},
	messages = {
		farewell = "Good bye, |PLAYERNAME|.",
		walkaway = "Good bye, |PLAYERNAME|.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "football") then
		npcHandler:say("Do you want to buy a football for 111 gold?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			local player = Player(creature)
			if player:getMoney() + player:getBankBalance() >= 111 then
				npcHandler:say("Here it is.", npc, creature)
				player:addItem(2990, 1)
				player:removeMoneyBank(111)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
