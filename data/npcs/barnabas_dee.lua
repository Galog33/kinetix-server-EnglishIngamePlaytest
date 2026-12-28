local oramond = include("quests/oramond")
local HARVESTED, POLLEN = "ThePowderOfTheStars.Harvested", 21089

local npcHandler = npc("Barnabas Dee", {
	job = "trader",
	outfit = { look = 432, body = 95, legs = 117, feet = 98, addons = 1 },
	messages = {
		greet = "Welcome to my humble abode. If you come for new sorcerer {spells}, you have come to the right place.",
		farewell = "Take care, child",
		walkaway = "'The impetuosity of youth', as my friend Mordecai would say.",
	},
	answers = {
		{ teaches = "summon sorcerer familiar", cost = 50000, premium = true },
		{ teaches = "restoration", cost = 500000, premium = true },
		{ teaches = "expose weakness", cost = 400000, premium = true },
		{ teaches = "sap strength", cost = 200000, premium = true },
		{ teaches = "strong energy strike", cost = 7500, premium = true },
		{ teaches = "strong flame strike", cost = 6000, premium = true },
		{ teaches = "strong haste", cost = 1300, premium = true },
		{ teaches = "great energy beam", cost = 1800 },
		{ teaches = "great fire wave", cost = 25000, premium = true },
		{ teaches = "great fireball rune", cost = 1200 },
		{ teaches = "great light", cost = 500 },
		{ teaches = "ultimate light", cost = 1600, premium = true },
		{ teaches = "ultimate healing", cost = 1000 },
		{ teaches = "intense healing", cost = 350 },
		{ teaches = "light magic missile rune", cost = 500 },
		{ teaches = "heavy magic missile rune", cost = 1500 },
		{ teaches = "cure poison", cost = 150 },
		{ teaches = "cancel magic shield", cost = 450, premium = true },
		{ teaches = "magic wall rune", cost = 2100, premium = true },
		{ teaches = "magic shield", cost = 450, premium = true },
		{ teaches = "magic rope", cost = 200 },
		{ teaches = "magic patch", cost = 0 },
		{ teaches = "summon creature", cost = 2000 },
		{ teaches = "energy bomb rune", cost = 2300, premium = true },
		{ teaches = "energy wall rune", cost = 2500 },
		{ teaches = "energy field rune", cost = 700 },
		{ teaches = "energy wave", cost = 2500 },
		{ teaches = "energy beam", cost = 1000 },
		{ teaches = "energy strike", cost = 800 },
		{ teaches = "fire bomb rune", cost = 1500 },
		{ teaches = "fire wall rune", cost = 2000 },
		{ teaches = "fire field rune", cost = 500 },
		{ teaches = "fire wave", cost = 850 },
		{ teaches = "fireball rune", cost = 1600, premium = true },
		{ teaches = "flame strike", cost = 800 },
		{ teaches = "poison wall rune", cost = 1600 },
		{ teaches = "poison field rune", cost = 300 },
		{ teaches = "soulfire rune", cost = 1800, premium = true },
		{ teaches = "stalagmite rune", cost = 1400 },
		{ teaches = "thunderstorm rune", cost = 1100, premium = true },
		{ teaches = "explosion rune", cost = 1800 },
		{ teaches = "disintegrate rune", cost = 900 },
		{ teaches = "destroy field rune", cost = 700 },
		{ teaches = "animate dead rune", cost = 1200, premium = true, text = "Would you like to learn {animate dead} magic spell for 1200 gold?" },
		{ teaches = "creature illusion", cost = 1000 },
		{ teaches = "curse", cost = 6000, premium = true },
		{ teaches = "death strike", cost = 800 },
		{ teaches = "electrify", cost = 2500, premium = true },
		{ teaches = "ice strike", cost = 800 },
		{ teaches = "ignite", cost = 1500, premium = true },
		{ teaches = "Invisible", cost = 2000, premium = true },
		{ teaches = "lightning", cost = 5000, premium = true },
		{ teaches = "sudden death rune", cost = 3000, premium = true },
		{ teaches = "terra strike", cost = 800 },
		{ teaches = "apprentice's strike", cost = 0 },
		{ teaches = "buzz", cost = 0 },
		{ teaches = "find fiend", cost = 1000 },
		{ teaches = "find person", cost = 80 },
		{ teaches = "haste", cost = 600 },
		{ teaches = "levitate", cost = 500 },
		{ teaches = "light healing", cost = 0 },
		{ teaches = "light", cost = 0 },
		{ teaches = "scorch", cost = 0 },
		{ "spells", text = "I can teach you {attack} spells, {healing} spells, {support} spells and spells for {runes}. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "attack", text = "My attack spells are: {Apprentice's Strike}, {Buzz}, {Creature Illusion}, {Curse}, {Death Strike}, {Electrify}, {Energy Beam}, {Energy Strike}, {Energy Wave}, {Fire Wave}, {Flame Strike}, {Great Energy Beam}, {Great Fire Wave}, {Ice Strike}, {Ignite}, {Invisible}, {Lightning}, {Scorch}, {Strong Energy Strike}, {Strong Flame Strike} and {Terra Strike}." },
		{ "healing", text = "My healing spells are: {Cure Poison}, {Intense Healing}, {Light Healing}, {Magic Patch}, {Restoration} and {Ultimate Healing}." },
		{ "support", text = "My support spells are: {Animate Dead}, {Cancel Magic Shield}, {Find Fiend}, {Find Person}, {Great Light}, {Haste}, {Levitate}, {Light}, {Magic Rope}, {Magic Shield}, {Strong Haste}, {Summon Creature}, {Summon Sorcerer Familiar} and {Ultimate Light}." },
		{ "runes", text = "My rune spells are: {Destroy Field} Rune, {Disintegrate} Rune, {Energy Bomb} Rune, {Energy Field} Rune, {Energy Wall} Rune, {Explosion} Rune, {Fire Bomb} Rune, {Fire Field} Rune, {Fire Wall} Rune, {Fireball} Rune, {Great Fireball} Rune, {Heavy Magic Missile} Rune, {Light Magic Missile} Rune, {Poison Field} Rune, {Poison Wall} Rune, {Soulfire} Rune, {Stalagmite} Rune, {Sudden Death} Rune and {Thunderstorm} Rune." },
		{
			"level",
			text = "I have spells for level {1}, {8}, {9}, {10}, {12}, {13}, {14}, {15}, {16}, {17}, {18}, {20}, {21}, {23}, {24}, {25}, {26}, {27}, {28}, {29}, {30}, {31}, {32}, {33}, {34}, {35}, {37}, {38}, {41}, {45}, {55}, {70}, {75}, {80}, {175}, {200}, {275} and {300}.",
			answers = {
				{ "300", text = "For level 300 I have {Restoration} for 500000 gold." },
				{ "275", text = "For level 275 I have {Expose Weakness} for 400000 gold." },
				{ "200", text = "For level 200 I have {Summon Sorcerer Familiar} for 50000 gold." },
				{ "175", text = "For level 175 I have {Sap Strength} for 200000 gold." },
				{ "80", text = "For level 80 I have {Strong Energy Strike} for 7500 gold." },
				{ "75", text = "For level 75 I have {Curse} for 6000 gold." },
				{ "70", text = "For level 70 I have {Strong Flame Strike} for 6000 gold." },
				{ "55", text = "For level 55 I have {Lightning} for 5000 gold." },
				{ "45", text = "For level 45 I have {Sudden Death} Rune for 3000 gold." },
				{ "41", text = "For level 41 I have {Energy Wall} Rune for 2500 gold." },
				{ "38", text = "For level 38 I have {Energy Wave} for 2500 gold and {Great Fire Wave} for 25000 gold." },
				{ "37", text = "For level 37 I have {Energy Bomb} Rune for 2300 gold." },
				{ "35", text = "For level 35 I have {Invisible} for 2000 gold." },
				{ "34", text = "For level 34 I have {Electrify} for 2500 gold." },
				{ "33", text = "For level 33 I have {Fire Wall} Rune for 2000 gold." },
				{ "32", text = "For level 32 I have {Magic Wall} Rune for 2100 gold." },
				{ "31", text = "For level 31 I have {Explosion} Rune for 1800 gold." },
				{ "30", text = "For level 30 I have {Great Fireball} Rune for 1200 gold and {Ultimate Healing} for 1000 gold." },
				{ "29", text = "For level 29 I have {Great Energy Beam} for 1800 gold and {Poison Wall} Rune for 1600 gold." },
				{ "28", text = "For level 28 I have {Thunderstorm} Rune for 1100 gold." },
				{ "27", text = "For level 27 I have {Animate Dead} for 1200 gold, {Fire Bomb} Rune for 1500 gold, {Fireball} Rune for 1600 gold and {Soulfire} Rune for 1800 gold." },
				{ "26", text = "For level 26 I have {Ignite} for 1500 gold and {Ultimate Light} for 1600 gold." },
				{ "25", text = "For level 25 I have {Find Fiend} for 1000 gold, {Heavy Magic Missile} Rune for 1500 gold and {Summon Creature} for 2000 gold." },
				{ "24", text = "For level 24 I have {Stalagmite} Rune for 1400 gold." },
				{ "23", text = "For level 23 I have {Creature Illusion} for 1000 gold and {Energy Beam} for 1000 gold." },
				{ "21", text = "For level 21 I have {Disintegrate} Rune for 900 gold." },
				{ "20", text = "For level 20 I have {Intense Healing} for 350 gold and {Strong Haste} for 1300 gold." },
				{ "18", text = "For level 18 I have {Energy Field} Rune for 700 gold and {Fire Wave} for 850 gold." },
				{ "17", text = "For level 17 I have {Destroy Field} Rune for 700 gold." },
				{ "16", text = "For level 16 I have {Death Strike} for 800 gold." },
				{ "15", text = "For level 15 I have {Fire Field} Rune for 500 gold, {Ice Strike} for 800 gold and {Light Magic Missile} Rune for 500 gold." },
				{ "14", text = "For level 14 I have {Cancel Magic Shield} for 450 gold, {Flame Strike} for 800 gold, {Haste} for 600 gold, {Magic Shield} for 450 gold and {Poison Field} Rune for 300 gold." },
				{ "13", text = "For level 13 I have {Great Light} for 500 gold and {Terra Strike} for 800 gold." },
				{ "12", text = "For level 12 I have {Energy Strike} for 800 gold and {Levitate} for 500 gold." },
				{ "10", text = "For level 10 I have {Cure Poison} for 150 gold." },
				{ "9", text = "For level 9 I have {Magic Rope} for 200 gold." },
				{ "8", text = "For level 8 I have {Apprentice's Strike} for free, {Find Person} for 80 gold, {Light} for free and {Light Healing} for free." },
				{ "1", text = "For level 1 I have {Buzz} for free, {Magic Patch} for free and {Scorch} for free." },
			},
		},
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if MsgContains(message, "mission") then
		if player:getStorageValue(Storage.Quest.U10_50.OramondQuest.ThePowderOfTheStars.Mission) == 1 then
			npcHandler:say("Do you already have 15 units of blue pollen with you?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(Storage.Quest.U10_50.OramondQuest.ThePowderOfTheStars.Mission) < 1 then
			npcHandler:say({
				"I am afraid my supplies of peppermoon bell powder have gone flat again. Please provide me with the pollen of this flower. ...",
				"It only blooms underground in a cavern to the northwest. I will need 15 units of pollen. Bring them to me and we shall conduct a seance.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U10_50.OramondQuest.ThePowderOfTheStars.Mission, 1)
			if player:getStorageValue(Storage.Quest.U10_50.OramondQuest.QuestLine) < 1 then
				player:setStorageValue(Storage.Quest.U10_50.OramondQuest.QuestLine, 1)
			end
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "seance") and player:getStorageValue(Storage.Quest.U10_50.OramondQuest.ThePowderOfTheStars.Mission) == 1 and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission16) < 1 then
		npcHandler:say("Ah! Did you bring me the peppermoon bell pollen I asked for?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if oramond.get(player:own(), HARVESTED) >= oramond.POLLEN then
				-- It counts what was harvested, and takes what is there.
				local own = player:own()
				local doses = math.min(oramond.POLLEN, own:carries(POLLEN))
				if doses > 0 then
					own:take(POLLEN, doses)
				end
				if player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission15) == 1 then
					npcHandler:say("Ah! Well done! Now we shall proceed with the seance, yes?", npc, creature)
					player:setStorageValue(Storage.Quest.U10_50.OramondQuest.ThePowderOfTheStars.Mission, -1)
					player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission15, 2)
					oramond.add(own, HARVESTED, -oramond.POLLEN)
					npcHandler:setTopic(playerId, 2)
				else
					npcHandler:say("Ah! Well done! These 15 doses will suffice for now. Here, take this vote for your effort.", npc, creature)
					player:setStorageValue(Storage.Quest.U10_50.OramondQuest.ThePowderOfTheStars.Mission, -1)
					oramond.vote(own, HARVESTED, oramond.POLLEN)
					npcHandler:setTopic(playerId, 0)
				end
			else
				npcHandler:say("No no no, I need 15 doses of freshly harvested pollen! Please, harvest those 15 doses yourself, to make absolutely sure you have first-rate quality. I am afraid nothing less will do.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Splendid. Let me make the final preparations... There. Are you ready, too?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif npcHandler:getTopic(playerId) == 3 then
			npcHandler:say({
				"So let us begin. Please concentrate with me. Concentrate! ...",
				"Concentrate! ...",
				"Concentrate! ...",
				"Concentrate! ...",
				"Concentrate! ...",
				"Do you feel something?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 4)
		elseif npcHandler:getTopic(playerId) == 4 then
			npcHandler:say("Yes, take care, the gate is opening! Can you see a bright light?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		elseif npcHandler:getTopic(playerId) == 5 then
			npcHandler:say("Ahhhhhhhh! ", npc, creature)
			player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission15, 3)
			player:teleportTo(Position(33467, 32048, 8))
			player:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
			npcHandler:setTopic(playerId, 0)
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
