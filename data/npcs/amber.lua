local npcHandler = npc("Amber", {
	job = "banker",
	outfit = { look = 136, head = 59, body = 113, legs = 132, feet = 76, addons = 1 },
	says = {
		"I wish I could eat some salmon right now... best prepared in Liberty Bay style... yummy.",
		"Wow, I'm tired. I really should get some sleep... zzzz.",
		"What was that word again in Orcish language... hmm.",
		"Hey you! Are you an adventurer, too?",
		"<sings> Stormy weathers, stormy weathers... stormy weathers on the sea!",
	},
	messages = {
		walkaway = "Yeah, see you later.",
		farewell = "See you later, |PLAYERNAME|.",
		greet = "Oh hello, nice to see you |PLAYERNAME|. Are you here to hear some stories of my {adventures} or do you need {help}?",
	},
	answers = {
		{ "hint", run = StdModule.rookgaardHints },
		{ "how", "are", "you", text = "I'm recovering from a {sea} passage." },
		{ "job", text = "I'm an {explorer} who seeks {adventures}." },
		{ "explore", text = "I've been almost everywhere in {Tibia}." },
		{ "adventure", text = "I fought fierce {monsters}, climbed the highest mountains, explored the deepest {dungeons} and crossed the {sea} on a {raft}." },
		{ "sea", text = "My voyage on the sea was exhausting. The weather was bad, the waves high and my raft quite simple. There's a certain excitement to it, though." },
		{ "time", text = "Sorry, I lost my watch in a storm." },
		{ "help", text = "Well, I can give you general {hints} or tell you about my {adventures} and many other topics. Oh, and if you are bored, I might have a small {quest} for you." },
		{ "information", text = "Well, I can give you general {hints} or tell you about my {adventures} and many other topics. Oh, and if you are bored, I might have a small {quest} for you." },
		{ "dungeon", text = "I had no time to explore the dungeons of this isle yet, but I've seen two big caves in the East, and there is a ruined tower to the north-west. Oh, and there're the {sewers}." },
		{ "sewer", text = "I like sewers. I made my very first battle experience in the sewers below {Thais}. The small sewer system of {Rookgaard} has some nasty rats to fight." },
		{ "monster", text = "Oh, I fought {orcs}, {cyclopses}, {minotaurs}, even {dragons}, and many other creatures." },
		{ "cyclops", text = "I don't like the way they look at you. Their eye seems to pierce right through you. Creepy!" },
		{ "dragon", text = "Their breath is so hot! I had to cut my hair after my last encounter with a dragon because the ends were all burnt. That's what you gotta deal with as a female adventurer!" },
		{ "raft", text = "I left my raft at the south-eastern shore. I forgot my private {notebook} on it. If you could return it to me, I would be very grateful." },
		{ "quest", text = "I left my raft at the south-eastern shore. I forgot my private {notebook} on it. If you could return it to me, I would be very grateful." },
		{ "mission", text = "I left my raft at the south-eastern shore. I forgot my private {notebook} on it. If you could return it to me, I would be very grateful." },
		{ "seymour", text = "I think this poor guy was a bad choice as head of the {academy}." },
		{ "academy", text = "A fine institution, but it needs definitely more funds from the {king}." },
		{ "king", text = "King Tibianus is the ruler of {Thais}. The island of {Rookgaard} belongs to his kingdom." },
		{ "thais", text = "A fine city, but the {king} has some problems enforcing the law." },
		{ "weapon", text = "The best weapons on this isle are just toothpicks compared with the weapons warriors wield on the {mainland}." },
		{ "magic", text = "Spells are only taught in the guildhalls of the mainland." },
		{ "tibia", text = "I'm trying to explore each spot of Tibia, and one day I'll have seen it all." },
		{ "castle", text = "If you travel to Thais, you really should visit the marvelous castle there." },
		{ "mainland", text = "You'll be surprised once you leave this island. The world outside there is gigantic." },
		{ "tools", text = "The most important tools you need are a {rope}, a {shovel} and maybe a {torch}." },
		{ "rope", text = "One day I fell into a hole without having a rope. I was yelling for help for three whole days! Eventually a fisherman passed by and pulled me out with his own rope, lucky me." },
		{ "shovel", text = "Sometimes I have the strong urge to use it to knock someone out." },
		{ "torch", text = "You know, on mainland you will be able to cast magic spells which provide you with light. You won't really need torches anymore." },
		{ "bank", text = "I have almost no money with me anyway, so no need to deposit any at the bank." },
		{ "destiny", text = "You will find your destiny. I'm sure it's something big and important." },
		{ "academy", text = "A fine institution, but it needs definitely more funds from the {king}." },
		{ "trade", text = "Oh, I'm sorry, but I'm not interested in buying or selling anything." },
		{ "premium", text = "I wouldn't want to miss being a premium adventurer. Everything is so much easier!" },
		-- Names
		{ "al", "dee", text = "I don't have much to say about him. I think he sells {tools}." },
		{ "loui", text = "Never seen him around." },
		{ "zirella", text = "She seriously asked me if she could have the remains of my {raft} as fire wood! Can you imagine that??" },
		{ "santiago", text = "He promised to repair my {raft}." },
		{ "amber", text = "Did you know my name is also the name of a gem?" },
		{ "tom", text = "To me he seems a bit rude, but maybe that's just my impression." },
		{ "lee'delle", text = "I heard her offers are extraordinarily good." },
		{ "oracle", text = "The oracle is said to show you your {destiny} once you are level 8." },
		{ "norma", text = "She has changed a lot since I last saw her." },
		{ "seymour", text = "I think this poor guy was a bad choice as head of the {academy}." },
		{ "lily", text = "Hm, I think I haven't met her yet." },
		{ "billy", text = "He brought me some of his famous rat stew. I really didn't want to insult him, but I simply can't eat something like that. So I told him I'm a vegetarian and I only eat fish. <gulps>" },
		{ "willie", text = "He's funny in his own way." },
		{ "paulie", text = "No, I didn't go to the {bank} yet." },
		{ "cipfried", text = "A gentle person. You should visit him if you have questions or need healing." },
		{ "hyacinth", text = "Hyacinth is a great healer. He lives somewhere hidden on this isle." },
		{ "obi", text = "He's a funny little man." },
		{ "dixi", text = "I don't really know her, but she seems to be a nice girl." },
		{ "zerbrus", also = { "dallheim" }, text = "An extraordinary warrior. He's the first and last line of defense of {Rookgaard}." },
		-- Orc language
		{ "orc", text = "Not the nicest guys you can encounter. I had some clashes with them and finally ended up being their {prisoner} for a few months." },
		{
			"prisoner",
			also = { "language" },
			text = "I speak some Orcish words, not many though, just a few basics like '{yes}' and '{no}'.",
			yes = "It's 'mok' in Orcish. I tell you more if you bring me some {food}.",
			no = "In Orcish that's 'burp'. I tell you more if you bring me some {food}.",
		},
		-- Food (Salmon)
		{ "food", text = "My favorite dish is {salmon}. Oh please, bring me some." },
		{
			"salmon",
			text = "Yeah! If you give me some salmon, I'll tell you another Orcish word. Okay?",
			answers = {
				{
					"yes",
					text = "Thank you. Orcs call arrows 'pixo'.",
					reset = true,
					when = function(player)
						return player:getItemCount(3579) > 0
					end,
					action = function(player)
						player:removeItem(3579, 1)
					end,
				},
				{ "yes", text = "You don't have any salmon!", reset = true },
				{ "", text = "Ok, then I won't tell you another Orcish word.", reset = true },
			},
		},
		-- Logbook Quest
		{
			"book",
			also = { "notebook" },
			text = "Do you bring me my notebook?",
			answers = {
				{
					"yes",
					text = "Excellent. Here, take this short sword as a reward.",
					reset = true,
					when = function(player)
						return player:getItemCount(2821) > 0
					end,
					action = function(player)
						player:addItem(3294, 1)
						player:removeItem(2821, 1)
					end,
				},
				{ "yes", text = "Mhm, whatever you have there, it is not my notebook.", reset = true },
				{ "", text = "Too bad.", reset = true },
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

	local addonProgress = player:getStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.AddonBackpackRook)
	if MsgContains(message, "addon") or MsgContains(message, "outfit") or (addonProgress == 1 and MsgContains(message, "leather")) or ((addonProgress == 1 or addonProgress == 2) and MsgContains(message, "backpack")) then
		if addonProgress < 1 then
			npcHandler:say("Ah, you noticed my new accessory? Sorry, this one is not for sale. It's handmade from rare minotaur leather.", npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif addonProgress == 1 then
			npcHandler:say("Ah, right, almost forgot about the backpack! Have you brought me 100 pieces of minotaur leather as requested?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif addonProgress == 2 then
			if player:getStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.AddonBackpackRookTimer) < os.time() then
				npcHandler:say("Just in time! Your backpack is finished. Here you go, I hope you like it.", npc, creature)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				player:setStorageValue(Storage.OutfitQuest.Ref, math.min(0, player:getStorageValue(Storage.OutfitQuest.Ref) - 1))
				player:setStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.MissionBackpackRook, 4)
				player:setStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.AddonBackpackRook, 3)
				player:addOutfitAddon(136, 1)
				player:addOutfitAddon(128, 1)
			else
				npcHandler:say("Uh... I didn't expect you to return that early. Sorry, but I'm not finished yet with your backpack. I'm doing the best I can, promised.", npc, creature)
			end
		elseif addonProgress == 3 then
			npcHandler:say("Sorry, but I can only make one backpack per person, else I'd have to close my shop and open a leather manufactory.", npc, creature)
		end
		return true
	end

	if npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "backpack") or MsgContains(message, "minotaur") or MsgContains(message, "leather") then
			npcHandler:say("Well, if you really like this backpack, I could make one for you, but minotaur leather is hard to come by these days. Are you willing to put some work into this?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			player:setStorageValue(Storage.OutfitQuest.Ref, math.max(0, player:getStorageValue(Storage.OutfitQuest.Ref)) + 1)
			player:setStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.AddonBackpackRook, 1)
			player:setStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.MissionBackpackRook, 1)
			npcHandler:say("Alright then, if you bring me 100 pieces of fine minotaur leather I will see what I can do for you. You probably have to kill really many minotaurs though... so good luck!", npc, creature)
			npcHandler:removeInteraction(npc, creature)
		else
			npcHandler:say("Sorry, but I don't run a welfare office, you know... no pain, no gain.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 3 then
		if MsgContains(message, "yes") then
			if player:getItemCount(5878) < 100 then
				npcHandler:say("Sorry, but that's not enough leather yet to make one of these backpacks. Would you rather like to buy a normal backpack for 10 gold?", npc, creature)
			else
				npcHandler:say("Great! Alright, I need a while to finish this backpack for you. Come ask me later, okay?", npc, creature)
				player:removeItem(5878, 100)
				player:setStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.MissionBackpackRook, 2)
				player:setStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.AddonBackpackRook, 2)
				player:setStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.AddonBackpackRookTimer, os.time() + 2 * 60 * 60) --2 hours
			end
		else
			npcHandler:say("I know, it's quite some work... don't lose heart, just keep killing minotaurs and you'll eventually get lucky. Would you rather like to buy a normal backpack for 10 gold?", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
