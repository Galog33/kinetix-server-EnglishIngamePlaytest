local npcHandler = npc("Ustan", {
	outfit = { look = 144, body = 38, legs = 76, feet = 95, addons = 1 },
	shop = {
		{ "bear paw", sell = 100 },
		{ "wolf paw", sell = 70 },
		{ "wolf tooth chain", sell = 100 },
	},
	messages = {
		greet = "Crunor's blessing, traveller.",
	},
	answers = {
		{ teaches = "summon druid familiar", cost = 50000, premium = true },
		{ teaches = "nature's embrace", cost = 500000, premium = true },
		{ teaches = "restoration", cost = 500000, premium = true },
		{ teaches = "strong ice strike", cost = 6000, premium = true },
		{ teaches = "strong ice wave", cost = 7500, premium = true },
		{ teaches = "strong terra strike", cost = 6000, premium = true },
		{ teaches = "strong haste", cost = 1300, premium = true },
		{ "ultimate healing rune", teaches = "ultimate healing rune", cost = 1500 },
		{ teaches = "ultimate healing", cost = 1000 },
		{ teaches = "ultimate light", cost = 1600, premium = true },
		{ "intense healing rune", teaches = "intense healing rune", cost = 600 },
		{ teaches = "intense healing", cost = 350 },
		{ teaches = "light magic missile rune", cost = 500 },
		{ teaches = "heavy magic missile rune", cost = 1500 },
		{ "cure poison rune", teaches = "cure poison rune", cost = 600 },
		{ teaches = "cure bleeding", cost = 2500, premium = true },
		{ teaches = "cure burning", cost = 2000, premium = true },
		{ teaches = "cure electrification", cost = 1000, premium = true },
		{ teaches = "cure poison", cost = 150 },
		{ teaches = "cancel magic shield", cost = 450, premium = true },
		{ teaches = "energy wall rune", cost = 2500 },
		{ teaches = "energy field rune", cost = 700 },
		{ teaches = "energy strike", cost = 800 },
		{ teaches = "fire bomb rune", cost = 1500 },
		{ teaches = "fire wall rune", cost = 2000 },
		{ teaches = "fire field rune", cost = 500 },
		{ teaches = "flame strike", cost = 800 },
		{ teaches = "poison bomb rune", cost = 1000, premium = true },
		{ teaches = "poison wall rune", cost = 1600 },
		{ teaches = "poison field rune", cost = 300 },
		{ teaches = "stone shower rune", cost = 1100, premium = true },
		{ teaches = "soulfire rune", cost = 1800, premium = true },
		{ teaches = "stalagmite rune", cost = 1400 },
		{ teaches = "icicle rune", cost = 1700, premium = true },
		{ teaches = "avalanche rune", cost = 1200 },
		{ teaches = "explosion rune", cost = 1800 },
		{ teaches = "disintegrate rune", cost = 900 },
		{ teaches = "destroy field rune", cost = 700 },
		{ teaches = "Paralyse Rune", cost = 1900, premium = true },
		{ teaches = "animate dead rune", cost = 1200, premium = true, text = "Would you like to learn {animate dead} magic spell for 1200 gold?" },
		{ teaches = "chameleon rune", cost = 1300 },
		{ teaches = "Convince Creature Rune", cost = 800, text = "Would you like to learn {convince creature} magic spell for 800 gold?" },
		{ teaches = "creature illusion", cost = 1000 },
		{ teaches = "envenom", cost = 6000, premium = true },
		{ teaches = "food", cost = 300 },
		{ teaches = "great light", cost = 500 },
		{ teaches = "heal friend", cost = 800, premium = true },
		{ teaches = "ice strike", cost = 800 },
		{ teaches = "ice wave", cost = 850 },
		{ teaches = "Invisible", cost = 2000, premium = true },
		{ teaches = "mass healing", cost = 2200, premium = true },
		{ teaches = "physical strike", cost = 800 },
		{ teaches = "summon creature", cost = 2000 },
		{ teaches = "terra strike", cost = 800 },
		{ teaches = "terra wave", cost = 2500 },
		{ teaches = "apprentice's strike", cost = 0 },
		{ teaches = "chill out", cost = 0 },
		{ teaches = "find fiend", cost = 1000 },
		{ teaches = "find person", cost = 80 },
		{ teaches = "haste", cost = 600 },
		{ teaches = "levitate", cost = 500 },
		{ teaches = "light healing", cost = 0 },
		{ teaches = "light", cost = 0 },
		{ teaches = "magic patch", cost = 0 },
		{ teaches = "magic rope", cost = 200 },
		{ teaches = "magic shield", cost = 450, premium = true },
		{ teaches = "mud attack", cost = 0 },
		{ "spells", text = "I can teach you {attack} spells, {healing} spells, {support} spells and spells for {runes}. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "attack", text = "My attack spells are: {Apprentice's Strike}, {Chill Out}, {Creature Illusion}, {Energy Strike}, {Envenom}, {Flame Strike}, {Ice Strike}, {Ice Wave}, {Mud Attack}, {Physical Strike}, {Strong Ice Strike}, {Strong Ice Wave}, {Strong Terra Strike}, {Terra Strike} and {Terra Wave}." },
		{ "healing", text = "My healing spells are: {Cure Bleeding}, {Cure Burning}, {Cure Electrification}, {Cure Poison}, {Heal Friend}, {Intense Healing}, {Light Healing}, {Magic Patch}, {Mass Healing}, {Nature's Embrace}, {Restoration} and {Ultimate Healing}." },
		{ "support", text = "My support spells are: {Animate Dead}, {Cancel Magic Shield}, {Convince Creature}, {Find Fiend}, {Find Person}, {Food}, {Great Light}, {Haste}, {Invisible}, {Levitate}, {Light}, {Magic Rope}, {Magic Shield}, {Strong Haste}, {Summon Creature}, {Summon Druid Familiar} and {Ultimate Light}." },
		{ "runes", text = "My rune spells are: {Avalanche} Rune, {Chameleon} Rune, {Cure Poison Rune}, {Destroy Field} Rune, {Disintegrate} Rune, {Energy Field} Rune, {Energy Wall} Rune, {Explosion} Rune, {Fire Bomb} Rune, {Fire Field} Rune, {Fire Wall} Rune, {Heavy Magic Missile} Rune, {Icicle} Rune, {Intense Healing Rune}, {Light Magic Missile} Rune, {Paralyse} Rune, {Poison Bomb} Rune, {Poison Field} Rune, {Poison Wall} Rune, {Soulfire} Rune, {Stalagmite} Rune, {Stone Shower} Rune and {Ultimate Healing Rune}." },
		{
			"level",
			text = "I have spells for level {1}, {8}, {9}, {10}, {12}, {13}, {14}, {15}, {16}, {17}, {18}, {20}, {21}, {22}, {23}, {24}, {25}, {26}, {27}, {28}, {29}, {30}, {31}, {33}, {35}, {36}, {38}, {40}, {41}, {45}, {50}, {54}, {70}, {80}, {200} and {300}.",
			answers = {
				{ "300", text = "For level 300 I have {Nature's Embrace} for 500000 gold and {Restoration} for 500000 gold." },
				{ "200", text = "For level 200 I have {Summon Druid Familiar} for 50000 gold." },
				{ "80", text = "For level 80 I have {Strong Ice Strike} for 6000 gold." },
				{ "70", text = "For level 70 I have {Strong Terra Strike} for 6000 gold." },
				{ "54", text = "For level 54 I have {Paralyse} Rune for 1900 gold." },
				{ "50", text = "For level 50 I have {Envenom} for 6000 gold." },
				{ "45", text = "For level 45 I have {Cure Bleeding} for 2500 gold." },
				{ "41", text = "For level 41 I have {Energy Wall} Rune for 2500 gold." },
				{ "40", text = "For level 40 I have {Strong Ice Wave} for 7500 gold." },
				{ "38", text = "For level 38 I have {Terra Wave} for 2500 gold." },
				{ "36", text = "For level 36 I have {Mass Healing} for 2200 gold." },
				{ "35", text = "For level 35 I have {Invisible} for 2000 gold." },
				{ "33", text = "For level 33 I have {Fire Wall} Rune for 2000 gold." },
				{ "31", text = "For level 31 I have {Explosion} Rune for 1800 gold." },
				{ "30", text = "For level 30 I have {Avalanche} Rune for 1200 gold, {Cure Burning} for 2000 gold and {Ultimate Healing} for 1000 gold." },
				{ "29", text = "For level 29 I have {Poison Wall} Rune for 1600 gold." },
				{ "28", text = "For level 28 I have {Icicle} Rune for 1700 gold and {Stone Shower} Rune for 1100 gold." },
				{ "27", text = "For level 27 I have {Animate Dead} for 1200 gold, {Chameleon} Rune for 1300 gold, {Fire Bomb} Rune for 1500 gold and {Soulfire} Rune for 1800 gold." },
				{ "26", text = "For level 26 I have {Ultimate Light} for 1600 gold." },
				{ "25", text = "For level 25 I have {Find Fiend} for 1000 gold, {Heavy Magic Missile} Rune for 1500 gold, {Poison Bomb} Rune for 1000 gold and {Summon Creature} for 2000 gold." },
				{ "24", text = "For level 24 I have {Stalagmite} Rune for 1400 gold and {Ultimate Healing Rune} for 1500 gold." },
				{ "23", text = "For level 23 I have {Creature Illusion} for 1000 gold." },
				{ "22", text = "For level 22 I have {Cure Electrification} for 1000 gold." },
				{ "21", text = "For level 21 I have {Disintegrate} Rune for 900 gold." },
				{ "20", text = "For level 20 I have {Intense Healing} for 350 gold and {Strong Haste} for 1300 gold." },
				{ "18", text = "For level 18 I have {Energy Field} Rune for 700 gold, {Heal Friend} for 800 gold and {Ice Wave} for 850 gold." },
				{ "17", text = "For level 17 I have {Destroy Field} Rune for 700 gold." },
				{ "16", text = "For level 16 I have {Convince Creature} for 800 gold and {Physical Strike} for 800 gold." },
				{ "15", text = "For level 15 I have {Cure Poison Rune} for 600 gold, {Fire Field} Rune for 500 gold, {Ice Strike} for 800 gold, {Intense Healing Rune} for 600 gold and {Light Magic Missile} Rune for 500 gold." },
				{ "14", text = "For level 14 I have {Cancel Magic Shield} for 450 gold, {Flame Strike} for 800 gold, {Food} for 300 gold, {Haste} for 600 gold, {Magic Shield} for 450 gold and {Poison Field} Rune for 300 gold." },
				{ "13", text = "For level 13 I have {Great Light} for 500 gold and {Terra Strike} for 800 gold." },
				{ "12", text = "For level 12 I have {Energy Strike} for 800 gold and {Levitate} for 500 gold." },
				{ "10", text = "For level 10 I have {Cure Poison} for 150 gold." },
				{ "9", text = "For level 9 I have {Magic Rope} for 200 gold." },
				{ "8", text = "For level 8 I have {Apprentice's Strike} for free, {Find Person} for 80 gold, {Light} for free and {Light Healing} for free." },
				{ "1", text = "For level 1 I have {Chill Out} for free, {Magic Patch} for free and {Mud Attack} for free." },
			},
		},
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "cough syrup") then
		npcHandler:say("I had some cough syrup a while ago. It was stolen in an ape raid. I fear if you want more cough syrup you will have to buy it in the druids guild in carlin.", npc, creature)
	elseif MsgContains(message, "addon") then
		if player:getStorageValue(Storage.Quest.U7_8.DruidOutfits.DruidBodyAddon) < 1 then
			npcHandler:say("Would you like to wear bear paws like I do? No problem, just bring me 50 bear paws and 50 wolf paws and I'll fit them on.", npc, creature)
			player:setStorageValue(Storage.Quest.U7_8.DruidOutfits.DruidBodyAddon, 1)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "paws") or MsgContains(message, "bear paws") then
		if player:getStorageValue(Storage.Quest.U7_8.DruidOutfits.DruidBodyAddon) == 1 then
			npcHandler:say("Have you brought 50 bear paws and 50 wolf paws?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:getItemCount(5896) >= 50 and player:getItemCount(5897) >= 50 then
				npcHandler:say("Excellent! Like promised, here are your bear paws. ", npc, creature)
				player:removeItem(5896, 50)
				player:removeItem(5897, 50)
				player:setStorageValue(Storage.Quest.U7_8.DruidOutfits.DruidBodyAddon, 2)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				player:addOutfitAddon(148, 1)
				player:addOutfitAddon(144, 1)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
