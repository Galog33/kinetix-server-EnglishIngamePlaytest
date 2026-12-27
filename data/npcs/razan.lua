local topic = {}
local config = {
	["ape fur"] = {
		itemId = 5883,
		count = 100,
		storageValue = 1,
		text = {
			"Have you really managed to fulfil the task and brought me 100 pieces of ape fur?",
			"Only ape fur is good enough to touch the feet of our Caliph.",
			"Ahhh, this softness! I'm impressed, |PLAYERNAME|. You're on the best way to earn that turban. Now, please retrieve 100 fish fins.",
		},
	},
	["fish fins"] = {
		itemId = 5895,
		count = 100,
		storageValue = 2,
		text = {
			"Were you able to discover the undersea race and retrieved 100 fish fins?",
			"I really wonder what the explorer society is up to. Actually I have no idea how they managed to dive unterwater.",
			"I never thought you'd make it, |PLAYERNAME|. Now we only need two enchanted chicken wings to start our waterwalking test!",
		},
	},
	["enchanted chicken wings"] = {
		itemId = 5891,
		count = 2,
		storageValue = 3,
		text = {
			"Were you able to get hold of two enchanted chicken wings?",
			"Enchanted chicken wings are actually used to make boots of haste, so they could be magically extracted again. Djinns are said to be good at that.",
			"Great, thank you very much. Just bring me 100 pieces of blue cloth now and I will happily show you how to make a turban.",
		},
	},
	["blue cloth"] = {
		itemId = 5912,
		count = 100,
		storageValue = 4,
		text = {
			"Ah, have you brought the 100 pieces of blue cloth?",
			"It's a great material for turbans.",
			"Ah! Congratulations - even if you are not a true weaponmaster, you surely deserve to wear this turban. Here, I'll tie it for you.",
		},
	},
}

local function onReleaseFocus(npc, creature)
	local playerId = creature:getId()
	topic[playerId] = nil
end

local npcHandler = npc("Razan", {
	job = "trader",
	outfit = { look = 146, head = 19, body = 19, legs = 9, feet = 58, addons = 3 },
	messages = {
		greet = "Greetings |PLAYERNAME|. What leads you to me?",
		farewell = "Daraman's blessings.",
	},
	answers = {
		{ teaches = "summon knight familiar", cost = 50000 },
		{ teaches = "summon paladin familiar", cost = 50000 },
		{ teaches = "strong ethereal spear", cost = 10000 },
		{ teaches = "chivalrous challenge", cost = 250000 },
		{ teaches = "fair wound cleansing", cost = 500000 },
		{ teaches = "fierce berserk", cost = 7500 },
		{ teaches = "intense recovery", cost = 10000 },
		{ teaches = "intense wound cleansing", cost = 6000 },
		{ teaches = "conjure explosive arrow", cost = 1000 },
		{ teaches = "divine caldera", cost = 3000 },
		{ teaches = "divine healing", cost = 3000 },
		{ teaches = "divine missile", cost = 1800 },
		{ teaches = "ethereal spear", cost = 1100 },
		{ teaches = "front sweep", cost = 4000 },
		{ teaches = "groundshaker", cost = 1500 },
		{ teaches = "holy flash", cost = 7500 },
		{ teaches = "inflict wound", cost = 2500 },
		{ teaches = "salvation", cost = 8000 },
		{ teaches = "swift foot", cost = 6000 },
		{ teaches = "whirlwind throw", cost = 1500 },
		{ teaches = "annihilation", cost = 20000 },
		{ teaches = "berserk", cost = 2500 },
		{ teaches = "brutal strike", cost = 1000 },
		{ teaches = "cancel invisibility", cost = 1600 },
		{ teaches = "charge", cost = 1300 },
		{ teaches = "conjure arrow", cost = 450 },
		{ teaches = "cure bleeding", cost = 2500 },
		{ teaches = "cure curse", cost = 6000 },
		{ teaches = "cure poison", cost = 150 },
		{ teaches = "destroy field rune", cost = 700 },
		{ teaches = "disintegrate rune", cost = 900 },
		{ teaches = "enchant spear", cost = 2000 },
		{ teaches = "find fiend", cost = 1000 },
		{ teaches = "find person", cost = 80 },
		{ teaches = "great light", cost = 500 },
		{ teaches = "haste", cost = 600 },
		{ teaches = "holy missile rune", cost = 1600 },
		{ teaches = "intense healing", cost = 350 },
		{ teaches = "lesser front sweep", cost = 0 },
		{ teaches = "levitate", cost = 500 },
		{ teaches = "light healing", cost = 0 },
		{ teaches = "light", cost = 0 },
		{ teaches = "magic patch", cost = 0 },
		{ teaches = "magic rope", cost = 200 },
		{ teaches = "recovery", cost = 4000 },
		{ teaches = "wound cleansing", cost = 0 },
		{ teaches = "arrow call", cost = 0 },
		{ teaches = "bruise bane", cost = 0 },
		{ "spells", text = "I can teach you {attack} spells, {healing} spells and {support} spells. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "attack", text = "My attack spells are: {Annihilation}, {Berserk}, {Brutal Strike}, {Chivalrous Challenge}, {Divine Caldera}, {Divine Missile}, {Ethereal Spear}, {Fierce Berserk}, {Front Sweep}, {Groundshaker}, {Holy Flash}, {Inflict Wound}, {Lesser Front Sweep}, {Strong Ethereal Spear} and {Whirlwind Throw}." },
		{ "healing", text = "My healing spells are: {Bruise Bane}, {Cure Bleeding}, {Cure Curse}, {Cure Poison}, {Divine Healing}, {Fair Wound Cleansing}, {Intense Healing}, {Intense Recovery}, {Intense Wound Cleansing}, {Light Healing}, {Magic Patch}, {Recovery}, {Salvation} and {Wound Cleansing}." },
		{ "support", text = "My support spells are: {Arrow Call}, {Cancel Invisibility}, {Charge}, {Conjure Arrow}, {Conjure Explosive Arrow}, {Enchant Spear}, {Find Fiend}, {Find Person}, {Great Light}, {Haste}, {Levitate}, {Light}, {Magic Rope}, {Summon Knight Familiar}, {Summon Paladin Familiar} and {Swift Foot}." },
		{ "runes", text = "My rune spells are: {Destroy Field} Rune, {Disintegrate} Rune and {Holy Missile} Rune." },
		{
			"level",
			text = "I have spells for level {1}, {8}, {9}, {10}, {12}, {13}, {14}, {16}, {17}, {20}, {21}, {23}, {25}, {26}, {27}, {28}, {33}, {35}, {40}, {45}, {50}, {55}, {60}, {70}, {80}, {90}, {100}, {110}, {150}, {200} and {300}.",
			answers = {
				{ "300", text = "For level 300 I have {Fair Wound Cleansing} for 500000 gold." },
				{ "200", text = "For level 200 I have {Summon Knight Familiar} for 50000 gold and {Summon Paladin Familiar} for 50000 gold." },
				{ "150", text = "For level 150 I have {Chivalrous Challenge} for 250000 gold." },
				{ "110", text = "For level 110 I have {Annihilation} for 20000 gold." },
				{ "100", text = "For level 100 I have {Intense Recovery} for 10000 gold." },
				{ "90", text = "For level 90 I have {Fierce Berserk} for 7500 gold and {Strong Ethereal Spear} for 10000 gold." },
				{ "80", text = "For level 80 I have {Cure Curse} for 6000 gold and {Intense Wound Cleansing} for 6000 gold." },
				{ "70", text = "For level 70 I have {Front Sweep} for 4000 gold and {Holy Flash} for 7500 gold." },
				{ "60", text = "For level 60 I have {Salvation} for 8000 gold." },
				{ "55", text = "For level 55 I have {Swift Foot} for 6000 gold." },
				{ "50", text = "For level 50 I have {Divine Caldera} for 3000 gold and {Recovery} for 4000 gold." },
				{ "45", text = "For level 45 I have {Cure Bleeding} for 2500 gold and {Enchant Spear} for 2000 gold." },
				{ "40", text = "For level 40 I have {Divine Missile} for 1800 gold and {Inflict Wound} for 2500 gold." },
				{ "35", text = "For level 35 I have {Berserk} for 2500 gold and {Divine Healing} for 3000 gold." },
				{ "33", text = "For level 33 I have {Groundshaker} for 1500 gold." },
				{ "28", text = "For level 28 I have {Whirlwind Throw} for 1500 gold." },
				{ "27", text = "For level 27 I have {Holy Missile} Rune for 1600 gold." },
				{ "26", text = "For level 26 I have {Cancel Invisibility} for 1600 gold." },
				{ "25", text = "For level 25 I have {Charge} for 1300 gold, {Conjure Explosive Arrow} for 1000 gold and {Find Fiend} for 1000 gold." },
				{ "23", text = "For level 23 I have {Ethereal Spear} for 1100 gold." },
				{ "21", text = "For level 21 I have {Disintegrate} Rune for 900 gold." },
				{ "20", text = "For level 20 I have {Intense Healing} for 350 gold." },
				{ "17", text = "For level 17 I have {Destroy Field} Rune for 700 gold." },
				{ "16", text = "For level 16 I have {Brutal Strike} for 1000 gold." },
				{ "14", text = "For level 14 I have {Haste} for 600 gold." },
				{ "13", text = "For level 13 I have {Conjure Arrow} for 450 gold and {Great Light} for 500 gold." },
				{ "12", text = "For level 12 I have {Levitate} for 500 gold." },
				{ "10", text = "For level 10 I have {Cure Poison} for 150 gold." },
				{ "9", text = "For level 9 I have {Magic Rope} for 200 gold." },
				{ "8", text = "For level 8 I have {Find Person} for 80 gold, {Light} for free, {Light Healing} for free and {Wound Cleansing} for free." },
				{ "1", text = "For level 1 I have {Arrow Call} for free, {Bruise Bane} for free, {Lesser Front Sweep} for free and {Magic Patch} for free." },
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

	if player:getSex() == PLAYERSEX_MALE and MsgContains(message, "outfit") then
		npcHandler:say("My turban? Eh no, you can't have it. Only oriental weapon masters may wear it after having completed a difficult task.", npc, creature)
	elseif player:getSex() == PLAYERSEX_MALE and MsgContains(message, "task") then
		if player:getStorageValue(Storage.Quest.U7_8.OrientalOutfits.SecondOrientalAddon) < 1 then
			npcHandler:say("You mean, you would like to prove that you deserve to wear such a turban?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif config[message] and npcHandler:getTopic(playerId) == 0 then
		if player:getStorageValue(Storage.Quest.U7_8.OrientalOutfits.SecondOrientalAddon) == config[message].storageValue then
			npcHandler:say(config[message].text[1], npc, creature)
			npcHandler:setTopic(playerId, 3)
			topic[playerId] = message
		else
			npcHandler:say(config[message].text[2], npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"Alright, then listen to the following requirements. We are currently in dire need of ape fur since the Caliph has requested a new bathroom carpet. ...",
				"Thus, please bring me 100 pieces of ape fur. Secondly, it came to our ears that the explorer society has discovered a new undersea race of fishmen. ...",
				"Their fins are said to allow humans to walk on water! Please bring us 100 of these fish fin. ...",
				"Third, if the plan of walking on water should fail, we need enchanted chicken wings to prevent the testers from drowning. Please bring me two. ...",
				"Last but not least, just drop by with 100 pieces of blue cloth and I will happily show you how to make a turban. ...",
				"Did you understand everything I told you and are willing to handle this task?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:getStorageValue(Storage.OutfitQuest.DefaultStart) ~= 1 then
				player:setStorageValue(Storage.OutfitQuest.DefaultStart, 1)
			end
			player:setStorageValue(Storage.Quest.U7_8.OrientalOutfits.SecondOrientalAddon, 1)
			npcHandler:say("Excellent! Come back to me once you have collected 100 pieces of ape fur.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 3 then
			local targetMessage = config[topic[playerId]]
			if not player:removeItem(targetMessage.itemId, targetMessage.count) then
				npcHandler:say("That is a shameless lie.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:setStorageValue(Storage.Quest.U7_8.OrientalOutfits.SecondOrientalAddon, player:getStorageValue(Storage.Quest.U7_8.OrientalOutfits.SecondOrientalAddon) + 1)
			if player:getStorageValue(Storage.Quest.U7_8.OrientalOutfits.SecondOrientalAddon) == 5 then
				player:addOutfitAddon(146, 2) -- male addon
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
			end
			npcHandler:say(targetMessage.text[3], npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) ~= 0 then
		npcHandler:say("What a pity.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, onReleaseFocus)
