local npcHandler = npc("Willard", {
	outfit = { look = 131, head = 58, body = 104, feet = 116 },
	says = { "Selling weapons, ammunition and armor. Special offers only available here, have a look!" },
	shop = {
		{ "arrow", buy = 3 },
		{ "axe", buy = 20, sell = 7 },
		{ "barbarian axe", buy = 590, sell = 185 },
		{ "battle axe", buy = 235, sell = 80 },
		{ "battle hammer", buy = 350, sell = 120 },
		{ "battle shield", sell = 95 },
		{ "blue quiver", buy = 400 },
		{ "bolt", buy = 4 },
		{ "bone club", sell = 5 },
		{ "bone sword", buy = 75, sell = 20 },
		{ "bow", buy = 400, sell = 100 },
		{ "brass armor", buy = 450, sell = 150 },
		{ "brass helmet", buy = 120, sell = 30 },
		{ "brass legs", buy = 195, sell = 49 },
		{ "brass shield", buy = 65, sell = 25 },
		{ "carlin sword", buy = 473, sell = 118 },
		{ "chain armor", buy = 200, sell = 70 },
		{ "chain helmet", buy = 52, sell = 17 },
		{ "chain legs", buy = 80, sell = 25 },
		{ "clerical mace", buy = 540, sell = 170 },
		{ "club", buy = 5, sell = 1 },
		{ "coat", buy = 8, sell = 1 },
		{ "copper shield", sell = 50 },
		{ "crimson sword", id = 7385, buy = 610 },
		{ "crossbow", buy = 500, sell = 120 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "crystalline arrow", buy = 20 },
		{ "dagger", buy = 5, sell = 2 },
		{ "diamond arrow", id = 35901, buy = 130 },
		{ "double axe", sell = 260 },
		{ "doublet", buy = 16, sell = 3 },
		{ "drill bolt", buy = 12 },
		{ "durable exercise axe", buy = 1562500, count = 1800 },
		{ "durable exercise bow", buy = 1562500, count = 1800 },
		{ "durable exercise club", buy = 1562500, count = 1800 },
		{ "durable exercise shield", buy = 1562500, count = 1800 },
		{ "durable exercise sword", buy = 1562500, count = 1800 },
		{ "dwarven shield", buy = 500, sell = 100 },
		{ "earth arrow", buy = 5 },
		{ "envenomed arrow", buy = 12 },
		{ "exercise axe", buy = 434028, count = 500 },
		{ "exercise bow", buy = 434028, count = 500 },
		{ "exercise club", buy = 434028, count = 500 },
		{ "exercise shield", buy = 434028, count = 500 },
		{ "exercise sword", buy = 434028, count = 500 },
		{ "fire sword", sell = 1000 },
		{ "flaming arrow", buy = 5 },
		{ "flash arrow", buy = 5 },
		{ "halberd", sell = 400 },
		{ "hand axe", buy = 8, sell = 4 },
		{ "hatchet", sell = 25 },
		{ "iron helmet", buy = 390, sell = 150 },
		{ "jacket", buy = 12, sell = 1 },
		{ "katana", sell = 35 },
		{ "lasting exercise axe", buy = 12500000, count = 14400 },
		{ "lasting exercise bow", buy = 12500000, count = 14400 },
		{ "lasting exercise club", buy = 12500000, count = 14400 },
		{ "lasting exercise shield", buy = 12500000, count = 14400 },
		{ "lasting exercise sword", buy = 12500000, count = 14400 },
		{ "leather armor", buy = 35, sell = 12 },
		{ "leather boots", buy = 10, sell = 2 },
		{ "leather helmet", buy = 12, sell = 4 },
		{ "leather legs", buy = 10, sell = 9 },
		{ "legion helmet", sell = 22 },
		{ "longsword", buy = 160, sell = 51 },
		{ "mace", buy = 90, sell = 30 },
		{ "morning star", buy = 430, sell = 100 },
		{ "onyx arrow", buy = 7 },
		{ "orcish axe", sell = 350 },
		{ "piercing bolt", buy = 5 },
		{ "plate armor", buy = 1200, sell = 400 },
		{ "plate legs", sell = 115 },
		{ "plate shield", buy = 125, sell = 45 },
		{ "power bolt", buy = 7 },
		{ "prismatic bolt", buy = 20 },
		{ "quiver", buy = 400 },
		{ "rapier", buy = 15, sell = 5 },
		{ "red quiver", buy = 400 },
		{ "royal spear", buy = 15 },
		{ "sabre", buy = 35, sell = 12 },
		{ "scale armor", buy = 260, sell = 75 },
		{ "shiver arrow", buy = 5 },
		{ "short sword", buy = 26, sell = 10 },
		{ "sickle", buy = 7, sell = 3 },
		{ "small axe", sell = 5 },
		{ "sniper arrow", buy = 5 },
		{ "soldier helmet", buy = 110, sell = 16 },
		{ "spear", buy = 9, sell = 3 },
		{ "spectral bolt", id = 35902, buy = 70 },
		{ "spike sword", buy = 8000, sell = 240 },
		{ "steel helmet", buy = 580, sell = 293 },
		{ "steel shield", buy = 240, sell = 80 },
		{ "studded armor", buy = 90, sell = 25 },
		{ "studded club", sell = 10 },
		{ "studded helmet", buy = 63, sell = 20 },
		{ "studded legs", buy = 50, sell = 15 },
		{ "studded shield", buy = 50, sell = 16 },
		{ "swampling club", sell = 40 },
		{ "sword", buy = 85, sell = 25 },
		{ "tarsal arrow", buy = 6 },
		{ "throwing knife", buy = 25, sell = 2 },
		{ "throwing star", buy = 42 },
		{ "two handed sword", buy = 950, sell = 450 },
		{ "viking helmet", buy = 265, sell = 66 },
		{ "viking shield", buy = 260, sell = 85 },
		{ "vortex bolt", buy = 6 },
		{ "war hammer", buy = 10000, sell = 470 },
		{ "wooden shield", buy = 15, sell = 5 },
	},
	messages = {
		greet = "Greetings and Banor be with you, |PLAYERNAME|! May I interest you in a {trade} for weapons, ammunition or armor?",
		farewell = "Farewell, |PLAYERNAME|.",
		walkaway = "Farewell, |PLAYERNAME|.",
		trade = "Of course, just browse through my wares. If you're only interested in {distance} equipment, let me know.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "package for rashid") then
		if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02) >= 1 and player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02) < 3 then
			npcHandler:say({
				"Oooh, damn, I completely forgot about that. I was supposed to pick it up from the Outlaw Camp. ...",
				"I can't leave my shop here right now, please go and talk to Snake Eye about that package... I promise he won't make any trouble. ...",
				"Don't tell Rashid! I really don't want him to know that I forgot his order. Okay?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Thank you, I appreciate it. Don't forget to mention the package to Snake.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02, player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02) + 1)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
