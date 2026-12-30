local farmine = include("quests/farmine")
local noodles, mini_changes = include("noodles"), include("mini_changes")

local CROWN_POLISHER = 10009

-- On Kingsday, a greeting is all he asks for.
local function celebrate(player)
	if mini_changes.now("kingsday") then
		player:own():achieve("Loyal Subject")
	end
end

local npcHandler = npc("King Tibianus", {
	job = "king",
	outfit = { look = 332 },
	greets = false,
	messages = {
		walkaway = "How rude!",
	},
	answers = {
		-- Promotion
		{
			"promot",
			text = "I can promote you for 20000 gold coins. Do you want me to promote you?",
			yes = { run = StdModule.promotePlayer, with = { monk = true, cost = 20000, level = 20, text = "Congratulations! You are now promoted." } },
			no = "Alright then, come back when you are ready.",
		},
		{ "eremo", text = "It is said that he lives on a small island near Edron. Maybe the people there know more about him." },
		{ "otbr", text = "Awesome! Please pay a visit to www.otserv.com.br!" },
		{ "baah", text = "Baah is awesome dude that rewrote my outfit script." },
		{ "job", text = "I am your sovereign, King Tibianus III, and it's my duty to uphold {justice} and provide guidance for my subjects." },
		{ "justice", text = "I try my best to be just and fair to our citizens. The army and the {TBI} are a great help in fulfilling this duty." },
		{ "name", text = "Preposterous! You must know the name of your own King!" },
		{ "news", text = "The latest news is usually brought to our magnificent town by brave adventurers. They recount tales of their journeys at Frodo's tavern." },
		{ "how", "are", "you", text = "Thank you, I'm fine." },
		{ "castle", text = "Rain Castle is my home." },
		{ "sell", text = "Sell? Sell what? My kingdom isn't for sale!" },
		{ "god", text = "Honour the Gods and above all pay your {taxes}." },
		{ "zathroth", text = "Please ask a priest about the gods." },
		{ "citizen", text = "The citizens of Tibia are my subjects. Ask the old monk Quentin if you want to learn more about them." },
		{ "sam", text = "He is a skilled blacksmith and a loyal subject." },
		{ "frodo", text = "He is the owner of Frodo's Hut and a faithful tax-payer." },
		{ "gorn", text = "He was once one of Tibia's greatest fighters. Now he sells equipment." },
		{ "benjamin", text = "He was once my greatest general. Now he is very old and senile so we assigned him to work for the Royal Tibia Mail." },
		-- The dog has run away
		{ "noodles", when = noodles.is_sought, text = "The royal dog has disappeared AGAIN! I bet he's taking a walk somewhere outside of Thais. If you want to help bringing him back, I could hand you one of his {leashes}." },
		{ "leash", when = noodles.is_sought, text = "Well, here's a leash. If you see Noodles, just use it on him to help him find his way home.", action = noodles.give_collar },
		{ "noodles", when = noodles.was_found, text = "You're one of the loyal citizens who helped bring back the royal dog. You absolutely deserve a {reward}." },
		{ "reward", when = noodles.was_found, text = noodles.reward },
		{ "noodles", text = "The royal poodle Noodles is my greatest {treasure}!" },
		{ "ferumbras", text = "He is a follower of the evil God Zathroth and responsible for many attacks on us. Kill him on sight!" },
		{ "bozo", text = "He is my royal jester and cheers me up now and then." },
		{ "treasure", text = "The royal poodle Noodles is my greatest treasure!" },
		{ "monster", text = "Go and hunt them! For king and country!" },
		{ "help", text = "Visit Quentin the monk for help." },
		{ "sewer", text = "What a disgusting topic!" },
		{ "dungeon", text = "Dungeons are no places for kings." },
		{ "equipment", text = "Feel free to buy it in our town's fine shops." },
		{ "food", text = "Ask the royal cook for some food." },
		{ "tax collector", text = "That tax collector is the bane of my life. He is so lazy. I bet you haven't payed any taxes at all." },
		{ "king", text = "I am the king, so watch what you say!" },
		{ "army", text = "Ask the soldiers about that." },
		{ "shop", text = "Visit the shops of our merchants and craftsmen." },
		{ "guild", text = "The four major guilds are the knights, the paladins, the druids, and the sorcerers." },
		{ "minotaur", text = "Vile monsters, but I must admit they are strong and sometimes even cunning ... in their own bestial way." },
		{ "good", text = "The forces of good are hard pressed in these dark times." },
		{ "evil", text = "We need all strength we can muster to smite evil!" },
		{ "order", text = "We need order to survive!" },
		{ "chaos", text = "Chaos arises from selfishness." },
		{ "excalibug", text = "It's the sword of the Kings. If you return this weapon to me I will {reward} you beyond your wildest dreams." },
		{ "reward", text = "Well, if you want a reward, go on a quest to bring me Excalibug!" },
		{ "chester", text = "A very competent person. A little nervous but very competent." },
		{ "tbi", text = "This organisation is an essential tool for holding our enemies in check. Its headquarter is located in the bastion in the northwall." },
		{ "tibia", also = { "land" }, text = "Soon the whole land will be ruled by me once again!" },
		{ "harkath", also = { "bloodblade", "general" }, text = "Harkath Bloodblade is the general of our glorious {army}." },
		{ "quest", also = { "mission" }, text = "I will call for heroes as soon as the need arises again and then reward them appropriately." },
		{ "gold", also = { "money", "tax", "collector" }, text = "To pay your taxes, visit the royal tax collector." },
		{ "time", also = { "hero", "adventurer" }, text = "It's a time for heroes!" },
		{ "enemy", also = { "enemies" }, text = "Our enemies are numerous. The evil minotaurs, Ferumbras, and the renegade city of Carlin to the north are just some of them." },
		{ "carlin", text = "They dare to reject my reign over the whole continent!" },
		{ "thais", also = { "city" }, text = "Our beloved city has some fine shops, guildhouses and a modern sewerage system." },
		{ "merchant", also = { "craftsmen" }, text = "Ask around about them." },
		{ "paladin", also = { "elane" }, text = "The paladins are great protectors for Thais." },
		{ "knight", also = { "gregor" }, text = "The brave knights are necessary for human survival in Thais." },
		{ "sorcerer", also = { "muriel" }, text = "The magic of the sorcerers is a powerful tool to smite our enemies." },
		{ "druid", also = { "marvik" }, text = "We need the druidic healing powers to fight evil." },
		-- Greeting message
		{ "hail king", text = "I greet thee, my loyal subject |PLAYERNAME|.", greets = true, action = celebrate },
		{ "salutations king", text = "I greet thee, my loyal subject |PLAYERNAME|.", greets = true, action = celebrate },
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
		-- Vamos tratar todas condições para YES aqui
		if npcHandler:getTopic(playerId) == 1 then
			-- Para o primeiro Yes, o npc deve explicar como obter o outfit
			npcHandler:say({ "Excellent! Now, let me explain. If you donate 1.000.000.000 gold pieces, you will be entitled to wear a unique outfit. ...", "You will be entitled to wear the {armor} for 500.000.000 gold pieces, {helmet} for an additional 250.000.000 and the {boots} for another 250.000.000 gold pieces. ...", "What will it be?" }, npc, creature)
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
						decoKit:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, "Unwrap it in your own house to create a " .. decoItemName .. ".")
						decoKit:setCustomAttribute("unWrapId", 31510)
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
						player:addOutfitAddon(1210, 2)
						player:addOutfitAddon(1211, 2)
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
						player:addOutfitAddon(1210, 1)
						player:addOutfitAddon(1211, 1)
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
		-- inicio das opções armor/helmet/boots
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
npcHandler:answers(farmine.negotiation({
	name = "KingTibianus",
	bribe = CROWN_POLISHER,
	opens = "Ah, I vaguely remember that our little allies were eager to build some base. So speak up, what do you want?",
	wins = {
		flatter = "Indeed, indeed. Without the help of Thais, our allies stand no chance! Well, I'll send some money to support their cause.",
		impress = "Well, the things you tell me about the usefulness of this mine seem a bit exaggerated. Admittedly, it would be a shame though if we weren't participating in gaining all those treasures. I'll send some help to our allies.",
		reason = "Admittedly, we made some promises. My honour obliges me to fulfil these promises even if I'm not convinced that this is a good idea.",
	},
	fails = {
		threaten = "How dare you? I'm the sovereign of a vast realm. I don't bow to any threats! Out of my eyes before I have you executed to make an example!",
		bluff = "You must take me for a fool. We have our eyes and ears everywhere and we are well aware that you are lying to us! Get out of my sight!",
		plea = "I'm sorry but I have obligations to my people. I cannot spend money needed here to finance some shaky project.",
	},
	angry = "Did you come to apologise for your inappropriate behaviour?",
	again = "Hm, a well thought out and tasteful present. So let's continue our negotiations. Why should I assist in the construction of the Farmine base?",
}))
