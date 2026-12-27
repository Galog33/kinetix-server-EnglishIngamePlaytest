local npcHandler = npc("Elane", {
	outfit = { look = 137, head = 96, body = 101, legs = 120, feet = 120, addons = 3 },
	shop = {
		{ "sniper gloves", sell = 2000 },
	},
	messages = {
		greet = "Welcome to the paladins' guild, |PLAYERNAME|! How can I help you?",
		farewell = "Bye, |PLAYERNAME|.",
		walkaway = "Bye, |PLAYERNAME|.",
	},
	answers = {
		-- Sniper Gloves
		{
			"sniper gloves",
			text = "We are always looking for sniper gloves. They are supposed to raise accuracy. If you find a pair, bring them here. Maybe I can offer you a nice trade.",
			when = function(player)
				return player:getItemCount(5875) == 0
			end,
		},
		-- Free Account
		{
			"sniper gloves",
			text = "You found sniper gloves?! Incredible! I would love to grant you the sniper gloves accessory, but I can only do that for premium warriors. However, I would pay you 2000 gold pieces for them. How about it?",
			when = function(player)
				return not player:isPremium()
			end,
			answers = {
				{
					"yes",
					text = "Maybe another time.",
					reset = true,
					when = function(player)
						return player:getItemCount(5875) == 0
					end,
				},
				{
					"yes",
					text = "Alright! Here is your money, thank you very much.",
					reset = true,
					action = function(player)
						player:removeItem(5875, 1)
						player:addMoney(2000)
					end,
				},
				{ "no", text = "Maybe another time.", reset = true },
			},
		},
		-- Premium account with addon
		{
			"sniper gloves",
			text = "Did you find sniper gloves AGAIN?! Incredible! I cannot grant you other accessories, but would you like to sell them to me for 2000 gold pieces?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.HunterOutfits.Hunter.AddonGlove) == 1
			end,
			answers = {
				{
					"yes",
					text = "Maybe another time.",
					reset = true,
					when = function(player)
						return player:getItemCount(5875) == 0
					end,
				},
				{
					"yes",
					text = "Alright! Here is your money, thank you very much.",
					reset = true,
					action = function(player)
						player:removeItem(5875, 1)
						player:addMoney(2000)
					end,
				},
				{ "no", text = "Maybe another time.", reset = true },
			},
		},
		{
			"sniper gloves",
			text = "You found sniper gloves?! Incredible! Listen, if you give them to me, I will grant you the right to wear the sniper gloves accessory. How about it?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.HunterOutfits.Hunter.AddonGlove) == -1
			end,
			answers = {
				{
					"yes",
					text = "No problem, maybe another time.",
					reset = true,
					when = function(player)
						return player:getItemCount(5875) == 0
					end,
				},
				{
					"yes",
					text = "Great! I hereby grant you the right to wear the sniper gloves as an accessory. Congratulations!",
					reset = true,
					action = function(player)
						player:removeItem(5875, 1)
						player:setStorageValue(Storage.Quest.U7_8.HunterOutfits.Hunter.AddonGlove, 1)
						player:addOutfitAddon(129, 2)
						player:addOutfitAddon(137, 1)
						player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
					end,
				},
				{ "no", text = "No problem, maybe another time.", reset = true },
			},
		},
		{ teaches = "conjure explosive arrow", cost = 1000 },
		{ teaches = "conjure arrow", cost = 450 },
		{ "destroy field rune", teaches = "destroy field rune", cost = 700, text = "Would you like to learn {Destroy Field} Rune spell for 700 gold?" },
		{ teaches = "divine healing", cost = 3000 },
		{ teaches = "great light", cost = 500 },
		{ teaches = "intense healing", cost = 350 },
		{ teaches = "lesser ethereal spear", cost = 0 },
		{ teaches = "light healing", cost = 0 },
		{ teaches = "magic patch", cost = 0 },
		{ teaches = "arrow call", cost = 0 },
		{ teaches = "cure poison", cost = 150 },
		{ teaches = "find fiend", cost = 1000 },
		{ teaches = "find person", cost = 80 },
		{ teaches = "light", cost = 0 },
		{ "spells", text = "I can teach you {attack} spells, {healing} spells, {support} spells and spells for {runes}. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "attack", text = "My attack spells is: {Lesser Ethereal Spear}." },
		{ "healing", text = "My healing spells are: {Cure Poison}, {Divine Healing}, {Intense Healing}, {Light Healing} and {Magic Patch}." },
		{ "support", text = "My support spells are: {Arrow Call}, {Conjure Arrow}, {Conjure Explosive Arrow}, {Find Fiend}, {Find Person}, {Great Light} and {Light}." },
		{ "runes", text = "My rune spells are: {Destroy Field} Rune." },
		{
			"level",
			text = "I have spells for level {1}, {8}, {10}, {13}, {17}, {20}, {25} and {35}.",
			answers = {
				{ "35", text = "For level 35 I have {Divine Healing} for 3000 gold." },
				{ "25", text = "For level 25 I have {Conjure Explosive Arrow} for 1000 gold and {Find Fiend} for 1000 gold." },
				{ "20", text = "For level 20 I have {Intense Healing} for 350 gold." },
				{ "17", text = "For level 17 I have {Destroy Field} Rune for 700 gold." },
				{ "13", text = "For level 13 I have {Conjure Arrow} for 450 gold and {Great Light} for 500 gold." },
				{ "10", text = "For level 10 I have {Cure Poison} for 150 gold." },
				{ "8", text = "For level 8 I have {Find Person} for 80 gold, {Light} for free and {Light Healing} for free." },
				{ "1", text = "For level 1 I have {Arrow Call} for free, {Lesser Ethereal Spear} for free and {Magic Patch} for free." },
			},
		},
		{ "help", text = "I am the leader of the Paladins. I help our members." },
		{ "job", text = "I am the leader of the Paladins. I help our members." },
		{ "paladins", text = "Paladins are great warriors and magicians. Besides that we are excellent missile fighters. Many people in Tibia want to join us." },
		{ "warriors", text = "Of course, we aren't as strong as knights, but no druid or sorcerer will ever defeat a paladin with a sword." },
		{ "magicians", text = "There are many magic spells and runes paladins can use." },
		{ "missile", text = "Paladins are the best missile fighters in Tibia!" },
		{ "news", text = "I am a paladin, not a storyteller." },
		{ "members", text = "Every paladin profits from his vocation. It has many advantages to be a paladin." },
		{ "advantages", text = "We will help you to improve your skills. Besides I offer spells for paladins." },
		{ "general", text = "Harkath Bloodblade is the royal general." },
		{ "army", text = "Some paladins serve in the kings army." },
		{ "baxter", text = "He has some potential." },
		{ "bozo", text = "How spineless do you have to be to become a jester?" },
		{ "mcronald", text = "The McRonalds are simple farmers." },
		{ "eclesius", text = "He must have been skilled before he became the way he is now. Such a pity." },
		{ "elane", text = "Yes?" },
		{ "frodo", text = "The alcohol he sells shrouds the mind and the eye." },
		{ "galuna", text = "One of the most important members of our guild. She makes all the bows and arrows we need." },
		{ "gorn", text = "He sells a lot of useful equipment." },
		{ "gregor", text = "He and his guildfellows lack the grace of a true warrior." },
		{ "harkath bloodblade", text = "A fine warrior and a skilled general." },
		{ "king tibianus", text = "King Tibianus is a wise ruler." },
		{ "lugri", text = "A follower of evil that will get what he deserves one day." },
		{ "lynda", text = "Mhm, a little too nice for my taste. Still, it's amazing how she endures all those men stalking her, especially this creepy Oswald." },
		{ "marvik", text = "A skilled healer, that's for sure." },
		{ "muriel", text = "Just another arrogant sorcerer." },
		{ "oswald", text = "If there wouldn't be higher powers to protect him..." },
		{ "quentin", text = "A humble monk and a wise man." },
		{ "sam", text = "Strong man. But a little shy." },
		-- Dialogue keywords the NPC answers on the official server
		{ "the first dragon", text = "So many claimed to have found and slain him but they had nothing to prove it." },
		{ "hooded cloak", text = "Those are traditionally awarded after having completed a difficult task for our guild." },
		{ "excalibug", text = "A weapon of myth. I don't believe that this weapon exists." },
		{ "ferumbras", text = "Someday I will slay that bastard!" },
		{ "vocation", text = "Your vocation is your profession. There are four vocations in Tibia: Paladins, knights, sorcerers, and druids." },
		{ "name", text = "My name is Elane. I am the famous leader of the Paladins." },
		{ "time", text = "Oops. I have forgotten my watch." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "addon") or MsgContains(message, "outfit") then
		if player:getStorageValue(Storage.Quest.U7_8.HunterOutfits.HunterHatAddon) < 1 then
			npcHandler:say("Oh, my winged tiara? Those are traditionally awarded after having completed a difficult {task} for our guild, only to female aspirants though. Male warriors will receive a hooded cloak.", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "task") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("So you are saying that you would like to prove that you deserve to wear such a hooded cloak?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "crossbow") then
		if player:getStorageValue(Storage.Quest.U7_8.HunterOutfits.HunterHatAddon) == 1 then
			npcHandler:say("I'm so excited! Have you really found my crossbow?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		end
	elseif MsgContains(message, "leather") then
		if player:getStorageValue(Storage.Quest.U7_8.HunterOutfits.HunterHatAddon) == 2 then
			npcHandler:say("Did you bring me 100 pieces of lizard leather and 100 pieces of red dragon leather?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		end
	elseif MsgContains(message, "chicken wing") then
		if player:getStorageValue(Storage.Quest.U7_8.HunterOutfits.HunterHatAddon) == 3 then
			npcHandler:say("Were you able to get hold of 5 enchanted chicken wings?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		end
	elseif MsgContains(message, "steel") then
		if player:getStorageValue(Storage.Quest.U7_8.HunterOutfits.HunterHatAddon) == 4 then
			npcHandler:say("Ah, have you brought one piece of royal steel, draconian steel and hell steel each?", npc, creature)
			npcHandler:setTopic(playerId, 7)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say({
				"Alright, I will give you a chance. Pay close attention to what I'm going to tell you now. ...",
				"Recently, one of our members moved to Liberty Bay out of nowhere, talking about some strange cult. That is not the problem, but he took my favourite crossbow with him. ...",
				"Please find my crossbow. It has my name engraved on it and is very special to me. ...",
				"Secondly, we need a lot of leather for new quivers. 100 pieces of lizard leather and 100 pieces of red dragon leather should suffice. ...",
				"Third, since we are giving out tiaras, we are always in need of enchanted chicken wings. Please bring me 5, that would help us tremendously. ...",
				"Lastly, for our arrow heads we need a lot of steel. Best would be one piece of royal steel, one piece of draconian steel and one piece of hell steel. ...",
				"Did you understand everything I told you and are willing to handle this task?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif npcHandler:getTopic(playerId) == 3 then
			npcHandler:say("That's the spirit! I hope you will find my crossbow, |PLAYERNAME|!", npc, creature)
			player:setStorageValue(Storage.Quest.U7_8.HunterOutfits.HunterHatAddon, 1)
			player:setStorageValue(Storage.OutfitQuest.DefaultStart, 1) --this for default start of Outfit and Addon Quests
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 4 then
			if player:removeItem(5947, 1) then
				npcHandler:say("Yeah! I could kiss you right here and there! Besides, you're a handsome one. <giggles> Please bring me 100 pieces of lizard leather and 100 pieces of red dragon leather now!", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.HunterOutfits.HunterHatAddon, 2)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have it...", npc, creature)
			end
		elseif npcHandler:getTopic(playerId) == 5 then
			if player:getItemCount(5876) >= 100 and player:getItemCount(5948) >= 100 then
				npcHandler:say("Good work, |PLAYERNAME|! That is enough leather for a lot of sturdy quivers. Now, please bring me 5 enchanted chicken wings.", npc, creature)
				player:removeItem(5876, 100)
				player:removeItem(5948, 100)
				player:setStorageValue(Storage.Quest.U7_8.HunterOutfits.HunterHatAddon, 3)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have it...", npc, creature)
			end
		elseif npcHandler:getTopic(playerId) == 6 then
			if player:removeItem(5891, 5) then
				npcHandler:say("Great! Now we can create a few more Tiaras. If only they weren't that expensive... Well anyway, please obtain one piece of royal steel, draconian steel and hell steel each.", npc, creature)
				player:setStorageValue(Storage.Quest.U7_8.HunterOutfits.HunterHatAddon, 4)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have it...", npc, creature)
			end
		elseif npcHandler:getTopic(playerId) == 7 then
			if player:getItemCount(5887) >= 1 and player:getItemCount(5888) >= 1 and player:getItemCount(5889) >= 1 then
				npcHandler:say("Wow, I'm impressed, |PLAYERNAME|. Your really are a valuable member of our paladin guild. I shall grant you your reward now. Wear it proudly!", npc, creature)
				player:removeItem(5887, 1)
				player:removeItem(5888, 1)
				player:removeItem(5889, 1)
				player:setStorageValue(Storage.Quest.U7_8.HunterOutfits.HunterHatAddon, 5)
				player:addOutfitAddon(129, 1)
				player:addOutfitAddon(137, 2)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have it...", npc, creature)
			end
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) > 1 then
			npcHandler:say("Then no.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
		return true
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
