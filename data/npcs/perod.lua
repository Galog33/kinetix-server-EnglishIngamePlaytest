local npcHandler = npc("Perod", {
	job = "banker",
	outfit = { look = 128, head = 39, body = 125, legs = 29, feet = 114 },
	says = { "Stop by before embarking on your great adventure! Distance weapons and general equipment on sale today!" },
	shop = {
		{ "arrow", buy = 3 },
		{ "basket", id = 2855, buy = 6 },
		{ "black book", id = 2838, buy = 15 },
		{ "blue book", id = 2844, sell = 20 },
		{ "blue quiver", buy = 400 },
		{ "bolt", buy = 4 },
		{ "bottle", buy = 3 },
		{ "bow", buy = 400, sell = 100 },
		{ "brown book", id = 2837, buy = 15 },
		{ "bucket", buy = 4 },
		{ "camouflage backpack", buy = 20 },
		{ "camouflage bag", buy = 5 },
		{ "candelabrum", buy = 8 },
		{ "candlestick", buy = 2 },
		{ "closed trap", buy = 280, sell = 75 },
		{ "crossbow", buy = 500, sell = 120 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "crusher", buy = 500 },
		{ "crystalline arrow", buy = 20 },
		{ "cup", id = 2881, buy = 2 },
		{ "diamond arrow", id = 35901, buy = 130 },
		{ "document", id = 2834, buy = 12 },
		{ "drill bolt", buy = 12 },
		{ "earth arrow", buy = 5 },
		{ "envenomed arrow", buy = 12 },
		{ "firestorm arrow", buy = 75 },
		{ "fishing rod", buy = 150, sell = 40 },
		{ "flaming arrow", buy = 5 },
		{ "flash arrow", buy = 5 },
		{ "froststorm arrow", buy = 75 },
		{ "gemmed book", id = 2842, sell = 100 },
		{ "green book", id = 2846, sell = 15 },
		{ "greeting card", buy = 30 },
		{ "grey small book", id = 2839, buy = 15 },
		{ "hand auger", buy = 25 },
		{ "inkwell", buy = 10, sell = 8 },
		{ "jug", id = 2882, buy = 10 },
		{ "machete", buy = 35, sell = 6 },
		{ "mug", buy = 4 },
		{ "net", id = 31489, buy = 50 },
		{ "onyx arrow", buy = 7 },
		{ "orange book", id = 2843, sell = 30 },
		{ "parchment", id = 2814, buy = 8, sell = 5 },
		{ "parchment", id = 2835, buy = 8 },
		{ "pick", buy = 50, sell = 15 },
		{ "piercing bolt", buy = 5 },
		{ "plate", buy = 6 },
		{ "power bolt", buy = 7 },
		{ "present", id = 2856, buy = 10 },
		{ "prismatic bolt", buy = 20 },
		{ "quiver", buy = 400 },
		{ "red quiver", buy = 400 },
		{ "refined bow", buy = 600 },
		{ "rope", buy = 50, sell = 15 },
		{ "royal spear", buy = 15 },
		{ "scroll", id = 2815, buy = 5 },
		{ "scythe", buy = 50, sell = 10 },
		{ "shatterstorm arrow", buy = 45 },
		{ "shiver arrow", buy = 5 },
		{ "shovel", buy = 50, sell = 8 },
		{ "sniper arrow", buy = 5 },
		{ "spear", buy = 9, sell = 3 },
		{ "spectral bolt", id = 35902, buy = 70 },
		{ "tarsal arrow", buy = 6 },
		{ "terrastorm arrow", buy = 75 },
		{ "throwing star", buy = 42 },
		{ "thunderstorm arrow", buy = 75 },
		{ "torch", buy = 2 },
		{ "valentine's card", buy = 30 },
		{ "vortex bolt", buy = 6 },
		{ "watch", buy = 20, sell = 6 },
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
