local npcHandler = npc("Hyacinth", {
	job = "banker",
	outfit = { look = 130, head = 11, body = 123, legs = 123, feet = 94 },
	shop = {
		{ "empty potion flask", sell = 5 },
		{ "empty potion flask", id = 284, sell = 5 },
		{ "empty potion flask", id = 285, sell = 5 },
		{ "small health potion", buy = 20 },
		{ "vial", sell = 5 },
	},
	messages = {
		walkaway = "May Crunor bless you.",
		farewell = "May Crunor bless you.",
		trade = "Here. Don't forget, if you buy potions, there's a {deposit} of 5 gold on the empty flask.",
	},
	answers = {
		-- The Rookie Guard Quest - Mission 04: Home-Brewed
		-- Mission 4: Confirm (Give herbs)
		{
			"yes",
			also = { "herbs" },
			text = "Thank you so much! I'm just too old to walk into the village each day, and the herbs must be fresh. Say, would you like to have a sample of my potions as reward?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 2 and player:getItemCount(12671) >= 1
			end,
			action = function(player)
				player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04, 3)
				player:removeItem(12671, 1)
			end,
		},
		-- Mission 4: Decline (Give herbs)
		{
			"no",
			text = "Well, then I must have mistaken you with someone else. Or did you lose it on the way?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 2
			end,
			yes = "That's too bad... but I'm sure Lily could give you another one. Just walk back and talk to her again.",
			no = { text = "Alright then. Good luck on your travels.", goodbye = true },
		},
		-- Mission 4: Accept (First reward)
		{
			"yes",
			text = {
				"Here you go - two small health potions. If you use them on yourself, they will recover some of your hitpoints. ...",
				"I recommend setting them on a hotkey so you don't have to search for them in a case of emergency. ...",
				"Once you are a bit more experienced and have chosen a vocation, you'll have access to many different potions and also spells to restore your health. ...",
				"Oh, and I also have another present for you! Do you still have some space in your inventory?",
			},
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 3
			end,
			action = function(player)
				player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04, 4)
				player:addItemEx(Game.createItem(7876, 2), true, CONST_SLOT_BACKPACK)
			end,
		},
		-- Mission 4: Accept (Second reward)
		{
			"yes",
			text = {
				"Take this star ring. When you wear it in your ring slot, it will improve the effect of food that you have eaten for a limited time. So as long as you're not hungry, you will have increased hitpoint regeneration. ...",
				"It makes sense to undress it when you have full hitpoints, so that the effect of the ring won't be wasted. ...",
				"There are a lot of different rings in Tibia, but this one only works as long as you haven't learnt a vocation, so don't be afraid to use it. ...",
				"Anyway, thanks so much for your help. I can brew a lot of potions from these herbs. If you're in the area and find yourself in need of potions, don't hesitate to drop by and ask me for a {trade}. ...",
				"Anyway, this old man has taken enough of your time. Why don't you go back to the village and talk to Vascalir? If you stay on the path, you should be safe. Don't forget your potions!",
			},
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 4
			end,
			action = function(player)
				player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04, 5)
				player:addItemEx(Game.createItem(12669, 1), true, CONST_SLOT_BACKPACK)
			end,
		},
		-- Mission 4: Decline (First reward)
		{
			"no",
			text = "Oh, but I insist! After all you made the long way. Please, take my reward!",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 3
			end,
		},
		-- Mission 4: Decline (Second reward)
		{
			"no",
			text = "Well, make some space and then talk to me again. I give you something really useful.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 4
			end,
		},
		{ "hint", run = StdModule.rookgaardHints },
		{ "time", text = "Time doesn't matter to me." },
		{ "name", text = "I'm Hyacinth." },
		{ "job", text = "I'm a {druid} and healer, a follower of {Crunor}." },
		{ "crunor", text = "May Crunor bless you and protect you on your journeys!" },
		{ "druid", text = "There are only two other druids on Rookgaard, {Lily} and {Cipfried}." },
		{ "bank", text = "Storage for worldly wealth." },
		{ "destiny", text = "Who knows what it will be? Only time will show." },
		{ "how", "are", "you", text = "Thank the gods, I'm fine." },
		{ "help", text = "What help do you seek? I sell health potions, ask me for a {trade} if you need one." },
		{ "spell", text = "I can't teach you magic. On the {mainland} you will learn spells early enough." },
		{ "magic", text = "I'm one of the few magic users on this isle. I can sense a follower of the dark path of magic hiding somewhere in the depths of the dungeons." },
		{ "tibia", text = "It is shaped by the will of the gods, so we don't have to question it." },
		{ "temple", text = "I used to be there with my old friend Cipfried to heal adventurers. After all these years, I prefer solitude now." },
		{ "god", text = "Teaching you about the gods would require too much time. But you can always read the books in the {library}." },
		{ "library", text = "The library is in the {academy}, north of the {temple}." },
		{ "academy", text = "A place to learn about {Tibia}." },
		{ "food", text = "Are you hungry? I'm sorry, I have no food here." },
		{ "potion", text = "Yes, I sell small health potions. Ask me for a trade if you need one." },
		{ "king", text = "I don't care about kings, queens, and the like." },
		{ "rookgaard", text = "I rarely visit the town. It's much better here." },
		{ "main", text = "There's a huge world waiting for you." },
		{ "monster", text = "Most of the so-called monsters of this isle are only creatures of the gods. There are some beasts that are truly monstrous on the {mainland}." },
		{ "blueberr", text = "Are you hungry? I'm sorry, I have no food here." },
		{ "dungeon", text = "The dungeons are dangerous for inexperienced adventurers." },
		{ "offer", also = { "stuff", "wares", "buy", "sell" }, text = "Just ask me for a {trade} to check out my offers. I have only small health potions for sale, though." },
		{ "equipment", also = { "rope", "backpack", "shovel", "shield", "armor", "helmet" }, text = "You'll have to buy that from the merchants in town. I'm just a simple druid and healer." },
		{ "deposit", also = { "flask", "vial" }, text = "I'll pay you 5 gold for every empty vial and potion flask. Just ask me for a {trade}." },
		-- Names
		{ "obi", text = "A greedy and annoying person just like most people are." },
		{ "norma", text = "Now she has completely gotten out of her mind." },
		{ "loui", text = "He was a promising young druid when something happened to his mind. It's a sad story." },
		{ "santiago", text = "He does a good job out there." },
		{ "zirella", text = "I know her since she was little." },
		{ "al", "dee", text = "One of these greedy merchants." },
		{ "amber", text = "I saw her stranding with her raft." },
		{ "billy", text = "He's a farmer and behaves a little better than his cousin." },
		{ "willie", text = "An unpleasant person." },
		{ "cipfried", text = "His healing powers equal mine." },
		{ "dixi", text = "I think she's under bad influence." },
		{ "hyacinth", text = "That's my name." },
		{ "lee'delle", text = "She's actually quite nice." },
		{ "lily", text = "She's a druid. Since she started selling health potions, people visit me only rarely. Which is a good thing, but of course I'll help if I'm needed." },
		{ "oracle", text = "The oracle will lead you to your {destiny} once you are level 8." },
		{ "paulie", text = "I think that guy is new. He's a {bank} clerk." },
		{ "seymour", text = "He has some inner devils that torture him." },
		{ "tom", text = "Tom is the local tanner. That means he always needs fresh corpses or leather." },
		{ "dallheim", also = { "zerbrus" }, text = "A man of the sword." },
	},
})

local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 2 then
		npcHandler:setMessage(MESSAGE_GREET, "Greetings, traveller |PLAYERNAME|. You must be the one sent by Lily. Do you have a sack of {herbs} for me?")
	elseif player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 3 or player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission04) == 4 then
		npcHandler:setMessage(MESSAGE_GREET, "Greetings, traveller |PLAYERNAME|. I still have a present for you! Would you like to have it now?")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Greetings, traveller |PLAYERNAME|. As you have found the way to my hut, how can I {help} you?")
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
