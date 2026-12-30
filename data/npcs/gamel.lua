local npcHandler = npc("Gamel", {
	outfit = { look = 129, head = 79, body = 115, legs = 115, feet = 116 },
	says = { "Pssst!" },
	shop = {
		{ "axe", buy = 20, sell = 7 },
		{ "battle axe", buy = 235, sell = 80 },
		{ "battle hammer", buy = 350, sell = 120 },
		{ "bone club", sell = 5 },
		{ "bone sword", buy = 75, sell = 20 },
		{ "brass helmet", buy = 120, sell = 30 },
		{ "carlin sword", buy = 473, sell = 118 },
		{ "chain helmet", buy = 52, sell = 17 },
		{ "club", buy = 5, sell = 1 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "dagger", buy = 5, sell = 2 },
		{ "double axe", sell = 260 },
		{ "durable exercise axe", buy = 1562500, count = 1800 },
		{ "durable exercise bow", buy = 1562500, count = 1800 },
		{ "durable exercise club", buy = 1562500, count = 1800 },
		{ "durable exercise shield", buy = 1562500, count = 1800 },
		{ "durable exercise sword", buy = 1562500, count = 1800 },
		{ "durable exercise wraps", buy = 1562500, count = 1800 },
		{ "exercise axe", buy = 434028, count = 500 },
		{ "exercise bow", buy = 434028, count = 500 },
		{ "exercise club", buy = 434028, count = 500 },
		{ "exercise shield", buy = 434028, count = 500 },
		{ "exercise sword", buy = 434028, count = 500 },
		{ "exercise wraps", buy = 434028, count = 500 },
		{ "fire sword", sell = 1000 },
		{ "halberd", sell = 400 },
		{ "hand axe", buy = 8, sell = 4 },
		{ "hatchet", sell = 25 },
		{ "iron helmet", buy = 390, sell = 150 },
		{ "katana", sell = 35 },
		{ "lasting exercise axe", buy = 12500000, count = 14400 },
		{ "lasting exercise bow", buy = 12500000, count = 14400 },
		{ "lasting exercise club", buy = 12500000, count = 14400 },
		{ "lasting exercise shield", buy = 12500000, count = 14400 },
		{ "lasting exercise sword", buy = 12500000, count = 14400 },
		{ "lasting exercise wraps", buy = 12500000, count = 14400 },
		{ "leather helmet", buy = 12, sell = 4 },
		{ "legion helmet", sell = 22 },
		{ "longsword", buy = 160, sell = 51 },
		{ "mace", buy = 90, sell = 30 },
		{ "morning star", buy = 430, sell = 100 },
		{ "nunchaku", buy = 405, sell = 135 },
		{ "orcish axe", sell = 350 },
		{ "pair of monk fists", buy = 270, sell = 90 },
		{ "rapier", buy = 15, sell = 5 },
		{ "sabre", buy = 35, sell = 12 },
		{ "sai", buy = 540, sell = 180 },
		{ "short sword", buy = 26, sell = 10 },
		{ "sickle", buy = 7, sell = 3 },
		{ "small axe", sell = 5 },
		{ "soldier helmet", buy = 110, sell = 16 },
		{ "spike sword", buy = 8000, sell = 240 },
		{ "staff", buy = 335 },
		{ "steel helmet", buy = 580, sell = 293 },
		{ "studded club", sell = 10 },
		{ "studded helmet", buy = 63, sell = 20 },
		{ "swampling club", sell = 40 },
		{ "sword", id = 3264, buy = 85, sell = 25 },
		{ "throwing knife", buy = 25, sell = 2 },
		{ "two handed sword", buy = 950, sell = 450 },
		{ "viking helmet", buy = 265, sell = 66 },
		{ "war hammer", buy = 10000, sell = 470 },
	},
	messages = {
		walkaway = "Bye. Tell others about... my little shop here.",
		farewell = "Bye. Tell others about... my little shop here.",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "first dragon", text = "My grandfather had seen it with his own eyes!" },
		{ "berfasmur", text = "So, you are a new recruit in the ranks of the rebellion! To proof your worthyness, go and get us a magic crystal." },
		{ "eclesius", text = "Shhh! That's of no concern to me." },
		{ "gamel", text = "Oh, you know my name. Please don't tell it to the others." },
		{ "name", text = "Names don't matter." },
		{ "job", text = "I am selling some... things." },
	},
})

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	local player = Player(creature)

	if player:getStorageValue(Storage.Quest.U8_1.SecretService.AVINMission01) == 1 and player:getItemCount(402) > 0 then
		player:setStorageValue(Storage.Quest.U8_1.SecretService.AVINMission01, 2)
		npcHandler:say("I don't like the way you look. Help me boys!", npc, creature)
		for i = 1, 2 do
			Game.createMonster("Bandit", npc:getPosition())
		end
		npcHandler:setTopic(playerId, 0)
	else
		npcHandler:setMessage(MESSAGE_GREET, "Pssst! Be silent. Do you wish to {buy} something?")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "letter") then
		if player:getStorageValue(Storage.Quest.U8_1.SecretService.AVINMission01) == 2 then
			npcHandler:say("You have a letter for me?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeItem(402, 1) then
				player:setStorageValue(Storage.Quest.U8_1.SecretService.AVINMission01, 3)
				npcHandler:say("Oh well. I guess I am still on the hook. Tell your 'uncle' I will proceed as he suggested.", npc, creature)
			else
				npcHandler:say("You don't have any letter!", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
