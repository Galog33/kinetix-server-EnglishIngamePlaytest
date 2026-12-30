local woods = include("lumberjack")

local npcHandler = npc("Queen Eloise", {
	job = "queen",
	outfit = { look = 331 },
	greets = false,
	messages = {
		farewell = "Farewell, |PLAYERNAME|!", walkaway = "Farewell, |PLAYERNAME|!",
	},
	answers = {
		-- Promotion
		{
			"promot",
			text = "I can promote you for 20000 gold coins. Do you want me to promote you?",
			yes = { run = StdModule.promotePlayer, with = { monk = true, cost = 20000, level = 20, text = "Congratulations! You are now promoted." } },
			no = "Alright then, come back when you are ready.",
		},
		-- Postman
		{
			"uniforms",
			text = "I remember about those uniforms, they had a camouflage inlay so they could be worn the inside out too. I will send some color samples via mail to Mr. Postner.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission06) == 5
			end,
			action = function(player)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission06, 6)
			end,
		},
		-- The lumberjack in the royal woods
		{ "lumberjack", also = { "chip" }, when = woods.is_reported, text = "Yes, I know. I've sent some of my amazons to get rid of him." },
		{
			"lumberjack", also = { "chip" }, when = woods.has_met,
			text = "What do you mean, there's a commoner in my royal woods stealing my trees? Are you serious about this?",
			yes = { text = "Well, thank you for telling me. I will see to it that he will be taken care of immediately.", action = woods.report, reset = true },
			no = "Then do not waste my time.", -- ASSUMED(15.40): the words
		},
		{ "lumberjack", also = { "chip" }, when = woods.is_there, text = "How would you know?" },
		-- Greeting
		{ "hail queen", text = "I greet thee, my loyal {subject}.", greets = true },
		{ "salutations queen", text = "I greet thee, my loyal {subject}.", greets = true },
		{ "uniforms", text = "The uniforms of our guards and soldiers are of unparraleled quality of course." },
		{ "subject", also = { "job" }, text = "I am {Queen} Eloise. It is my duty to reign over this marvellous {city} and the {lands} of the north." },
		{ "justice", text = "We women try to bring justice and wisdom to all, even to males." },
		{ "name", text = "I am Queen Eloise. For you it's 'My Queen' or 'Your Majesty', of course." },
		{ "news", text = "I don't care about gossip like a simpleminded male would do." },
		{ "tibia", also = { "land" }, text = "Soon the whole land will be ruled by women at last!" },
		{ "how", "are", "you", text = "Thank you, I'm fine." },
		{ "castle", text = "It's my humble domain." },
		{ "sell", text = "Sell? Your question shows that you are a typical member of your gender!" },
		{ "god", text = "We honor the gods of good in our fair city, especially Crunor, of course." },
		{ "citizen", text = "All citizens of Carlin are my subjects. I see them more as my childs, though, epecially the male population." },
		{ "thais", text = "This beast scared my cat away on my last diplomatic mission in this filthy town." },
		{ "ferumbras", text = "He is the scourge of the whole continent!" },
		{ "treasure", text = "The royal treasure is hidden beyond the grasps of any thieves by magical means." },
		{ "monster", text = "Go and hunt them! For queen and country!" },
		{ "help", text = "Visit the church or the townguards for help." },
		{ "quest", also = { "mission" }, text = "I will call for heroes as soon as the need arises again." },
		{ "gold", also = { "money", "tax" }, text = "Our city is rich and prospering." },
		{ "sewer", text = "I don't want to talk about 'sewers'." },
		{ "dungeon", text = "Dungeons are places where males crawl around and look for trouble." },
		{ "equipment", also = { "food" }, text = "Feel free to visit our town's magnificent shops." },
		{ "time", text = "Don't worry about time in the presence of your Queen." },
		{ "hero", also = { "adventure" }, text = "We need the assistance of heroes now and then. Even males prove useful now and then." },
		{ "collector", text = "The taxes in Carlin are not high, more a symbol than a sacrifice." },
		{ "queen", text = "I am the Queen, the only rightful ruler on the continent!" },
		{ "army", text = "Ask one of the soldiers about that." },
		{ "enemy", also = { "enemies" }, text = "Our enemies are numerous. We have to fight vile monsters and have to watch this silly king in the south carefully." },
		{ "thais", also = { "south" }, text = "They dare to reject my reign over them!" },
		{ "carlin", also = { "city" }, text = "Isn't our city marvellous? Have you noticed the lovely gardens on the roofs?" },
		{ "shop", text = "My subjects maintain many fine shops. Go and have a look at their wares." },
		{ "merchant", also = { "craftsmen" }, text = "Ask around about them." },
		{ "guild", text = "The four major guilds are the Knights, the Paladins, the Druids, and the Sorcerers." },
		{ "minotaur", text = "They haven't troubled our city lately. I guess, they fear the wrath of our druids." },
		{ "paladin", also = { "legola" }, text = "The paladins are great hunters." },
		{ "elane", text = "It's a shame that the High Paladin does not reside in Carlin." },
		{ "knight", also = { "trisha" }, text = "The knights of Carlin are the bravest." },
		{ "sorc", also = { "lea" }, text = "The sorcerers have a small isle for their guild. So if they blow something up it does not burn the whole city to ruins." },
		{ "druid", also = { "padreia" }, text = "The druids of Carlin are our protectors and advisors. Their powers provide us with wealth and food." },
		{ "good", text = "Carlin is a center of the forces of good, of course." },
		{ "evil", text = "The forces of evil have a firm grip on this puny city to the south." },
		{ "order", text = "The order, Crunor gives the world, is essential for survival." },
		{ "chaos", text = "Chaos is common in the southern regions, where they allow a man to reign over a realm." },
		{ "excalibug", text = "A mans tale ... that means 'nonsense', of course." },
		{ "reward", text = "If you want a reward, go and bring me something this silly King Tibianus wants dearly!" },
		{ "tbi", text = "A dusgusting organisation, which could be only created by men." },
		{ "eremo", text = "It is said that he lives on a small island near Edron. Maybe the people there know more about him." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if (MsgContains(message, "outfit")) or (MsgContains(message, "addon")) then
		npcHandler:say("In exchange for a truly generous donation, I will offer a special outfit. Do you want to make a donation?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		-- vamos tratar todas condições para YES aqui
		if npcHandler:getTopic(playerId) == 1 then
			-- para o primeiro Yes, o npc deve explicar como obter o outfit
			npcHandler:say({
				"Excellent! Now, let me explain. If you donate 1.000.000.000 gold pieces, you will be entitled to wear a unique outfit. ...",
				"You will be entitled to wear the {armor} for 500.000.000 gold pieces, {helmet} for an additional 250.000.000 and the {boots} for another 250.000.000 gold pieces. ...",
				"What will it be?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
			-- O NPC só vai oferecer os addons se o player já tiver escolhido.
		elseif npcHandler:getTopic(playerId) == 2 then
			-- caso o player repita o yes, resetamos o tópico para começar de novo?
			npcHandler:say("In that case, return to me once you made up your mind.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			-- Inicio do outfit
		elseif npcHandler:getTopic(playerId) == 3 then -- ARMOR/OUTFIT
			if player:getStorageValue(Storage.Quest.U12_15.GoldenOutfits) < 1 then
				if player:getMoney() + player:getBankBalance() >= 500000000 then
					local inbox = player:getStoreInbox()
					local inboxItems = inbox:getItems()
					if inbox and #inboxItems < inbox:getMaxCapacity() then
						local decoKit = inbox:addItem(ITEM_DECORATION_KIT, 1)
						local decoItemName = ItemType(31510):getName()
						decoKit:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, "You bought this item in the Store.\nUnwrap it in your own house to create a " .. decoItemName .. ".")
						decoKit:setActionId(36345)
						npcHandler:say("Take this armor as a token of great gratitude. Let us forever remember this day, my friend!", npc, creature)
						player:removeMoneyBank(500000000)
						player:addOutfit(1211)
						player:addOutfit(1210)
						player:getPosition():sendMagicEffect(171)
						player:setStorageValue(Storage.Quest.U12_15.GoldenOutfits, 1)
					else
						npcHandler:say("Please make sure you have free slots in your store inbox.", npc, creature)
					end
				else
					npcHandler:say("You do not have enough money to donate that amount.", npc, creature)
				end
			else
				npcHandler:say("You alread have that addon.", npc, creature)
			end
			npcHandler:setTopic(playerId, 2)
			-- Fim do outfit
			-- Inicio do helmet
		elseif npcHandler:getTopic(playerId) == 4 then
			if player:getStorageValue(Storage.Quest.U12_15.GoldenOutfits) == 1 then
				if player:getStorageValue(Storage.Quest.U12_15.GoldenOutfits) < 2 then
					if player:getMoney() + player:getBankBalance() >= 250000000 then
						npcHandler:say("Take this helmet as a token of great gratitude. Let us forever remember this day, my friend. ", npc, creature)
						player:removeMoneyBank(250000000)
						player:addOutfitAddon(1210, 1)
						player:addOutfitAddon(1211, 1)
						player:getPosition():sendMagicEffect(171)
						player:setStorageValue(Storage.Quest.U12_15.GoldenOutfits, 2)
						npcHandler:setTopic(playerId, 2)
					else
						npcHandler:say("You do not have enough money to donate that amount.", npc, creature)
						npcHandler:setTopic(playerId, 2)
					end
				else
					npcHandler:say("You alread have that outfit.", npc, creature)
					npcHandler:setTopic(playerId, 2)
				end
			else
				npcHandler:say("You need to donate {armor} outfit first.", npc, creature)
				npcHandler:setTopic(playerId, 2)
			end
			npcHandler:setTopic(playerId, 2)
			-- Fim do helmet
			-- Inicio da boots
		elseif npcHandler:getTopic(playerId) == 5 then
			if player:getStorageValue(Storage.Quest.U12_15.GoldenOutfits) == 2 then
				if player:getStorageValue(Storage.Quest.U12_15.GoldenOutfits) < 3 then
					if player:getMoney() + player:getBankBalance() >= 250000000 then
						npcHandler:say("Take this boots as a token of great gratitude. Let us forever remember this day, my friend. ", npc, creature)
						player:removeMoneyBank(250000000)
						player:addOutfitAddon(1210, 2)
						player:addOutfitAddon(1211, 2)
						player:getPosition():sendMagicEffect(171)
						player:setStorageValue(Storage.Quest.U12_15.GoldenOutfits, 3)
						npcHandler:setTopic(playerId, 2)
					else
						npcHandler:say("You do not have enough money to donate that amount.", npc, creature)
						npcHandler:setTopic(playerId, 2)
					end
				else
					npcHandler:say("You alread have that outfit.", npc, creature)
					npcHandler:setTopic(playerId, 2)
				end
			else
				npcHandler:say("You need to donate {helmet} addon first.", npc, creature)
				npcHandler:setTopic(playerId, 2)
			end
			-- Fim da boots
			npcHandler:setTopic(playerId, 2)
		end
		--inicio das opções armor/helmet/boots
		-- caso o player não diga YES, dirá alguma das seguintes palavras:
	elseif (MsgContains(message, "armor")) and npcHandler:getTopic(playerId) == 2 then
		npcHandler:say("So you wold like to donate 500.000.000 gold pieces which in return will entitle you to wear a unique armor?", npc, creature)
		npcHandler:setTopic(playerId, 3) -- alterando o tópico para que no próximo YES ele faça o outfit
	elseif (MsgContains(message, "helmet")) and npcHandler:getTopic(playerId) == 2 then
		npcHandler:say("So you would like to donate 250.000.000 gold pieces which in return will entitle you to wear unique helmet?", npc, creature)
		npcHandler:setTopic(playerId, 4) -- alterando o tópico para que no próximo YES ele faça o helmet
	elseif (MsgContains(message, "boots")) and npcHandler:getTopic(playerId) == 2 then
		npcHandler:say("So you would like to donate 250.000.000 gold pieces which in return will entitle you to wear a unique boots?", npc, creature)
		npcHandler:setTopic(playerId, 5) -- alterando o tópico para que no próximo YES ele faça a boots
	end
	-- fim das opções armor/helmet/boots
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
