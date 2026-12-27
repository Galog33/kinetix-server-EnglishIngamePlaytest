local npcHandler = npc("Tom", {
	outfit = { look = 144, head = 113, body = 115, legs = 58, feet = 115, addons = 1 },
	says = {
		"Buying fresh corpses of rats, rabbits and wolves.",
		"Oh yeah, I'm also interested in wolf paws and bear paws.",
		"Also buying minotaur leather.",
	},
	shop = {
		{ "antlers", sell = 5 },
		{ "bear paw", sell = 10 },
		{ "bunch of troll hair", sell = 5 },
		{ "dead rabbit", sell = 2 },
		{ "dead rat", sell = 2 },
		{ "dead wolf", sell = 5 },
		{ "lump of dirt", sell = 2 },
		{ "minotaur horn", sell = 15 },
		{ "minotaur leather", sell = 12 },
		{ "orc leather", sell = 8 },
		{ "orc tooth", sell = 40 },
		{ "pelvis bone", sell = 5 },
		{ "pig foot", sell = 2 },
		{ "poison spider shell", sell = 3 },
		{ "spider fangs", sell = 4 },
		{ "wolf paw", sell = 7 },
		{ "wool", sell = 10 },
	},
	messages = {
		walkaway = "D'oh?",
		trade = "Sure, check what I buy.",
	},
	answers = {
		-- The Rookie Guard Quest - Mission 06: Run Like a Wolf
		-- Mission 6: Start
		{
			"yes",
			also = { "mission" },
			text = {
				"I can help you get boots, but I can't give them to you for free. Besides, you'd want good boots, not that stuff made from rat leather. The best leather you'd find on Rook is wolf leather. ...",
				"War wolf leather, to be precise. Problem is - war wolves are rare, and you can't hope to fight and defeat them. So your only chance is to find an already dead war wolf, take his skin, and escape really fast. ...",
				"What an interesting coincidence that I've seen a poacher sneak into the wolf den just a few hours ago. I'm not exactly a fan of poachers - they kill too many of our wolves. ...",
				"Sooo... what I'm suggesting is: follow his traces into the wolf den, and if you get lucky, you'll be able to take one of his illegally obtained war wolf skins. ...",
				"That's why I wouldn't call it 'stealing', what an ugly word... anyway, if you bring the skin back to me, I'll make some great war wolf boots from them. What do you say?",
			},
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission06) == 1
			end,
			yes = {
				text = "That's what I thought. I marked the wolf den on your map. To go there, exit the village to the north and walk north-east. Good luck finding that poacher and figuring out a plan to take those skins! Hehe.",
				goodbye = true,
				action = function(player)
					player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission06, 2)
					player:addMapMark({ x = 32138, y = 32132, z = 7 }, MAPMARK_GREENSOUTH, "War Wolf Den")
				end,
			},
			no = "Well, then walk Rookgaard barefoot. It's up to you!",
		},
		-- Mission 6: Decline start
		{
			"no",
			text = "Alright. Can I help you with something else then?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission06) == 1
			end,
		},
		-- Mission 6: Finish - Confirm (Give skin)
		{
			"yes",
			text = {
				"Hmm... unfortunately the skin is damaged too badly. Whoever skinned this wolf wasn't very skilled at it. Hmm. ...",
				"Ah, no need to fret. Tell you what kid, I'm gonna give you some normal leather boots instead. They should keep your feet warm as well. Here you go. ...",
				"By the way... that running you did to get out of the cave will be your normal walking speed when you are several levels higher. With each level you gain, you'll also become a little faster. ...",
				"There are also other items, spells and equipment that increase your speed. ...",
				"You can also tame creatures to ride on that will also increase your speed. So don't worry if you're out of breath now - you won't always be that slow. Now off with you and back to Vascalir, I have work to do.",
			},
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission06) == 6 and player:getItemCount(12740) >= 1
			end,
			action = function(player)
				player:setStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission06, 7)
				player:removeItem(12740, 1)
				player:addItemEx(Game.createItem(3552, 1), true, CONST_SLOT_WHEREEVER)
			end,
		},
		-- Mission 6: Finish - Decline (Give skin)
		{
			"no",
			text = "Are you sure? I think I see some war wolf leather on you. You should reply with {yes}.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission06) == 6 and player:getItemCount(12740) >= 1
			end,
		},
		{ "hint", run = StdModule.rookgaardHints },
		{ "name", text = "My name is Tom the tanner." },
		{ "name", text = "I'm the local {tanner}. I buy fresh animal {corpses}, tan them, and convert them into fine leather clothes which I then sell to {merchants}." },
		{ "merchant", text = "{Dixi} and {Lee'Delle} sell my leather clothes in their shops." },
		{ "tanner", text = "That's my job. It can be dirty at times but it provides enough income for my living." },
		{ "information", text = "Do I look like a tourist information centre? Go ask someone else." },
		{ "help", text = "Help? I will give you a few gold coins if you have some fresh dead {animals} for me. Note the word {fresh}." },
		{ "fresh", text = "Fresh means: shortly after their death." },
		{ "how", "are", "you", text = "Much to do these days." },
		{ "monster", text = "Good monsters to start with are rats. They live in the {sewers} under the village of {Rookgaard}." },
		{ "dungeon", text = "Dungeons can be dangerous without proper {equipment}." },
		{ "equipment", text = "You need at least a {backpack}, a {rope}, a {shovel}, a {weapon}, an {armor} and a {shield}." },
		{ "time", text = "Sorry, I haven't been outside for a while, so I don't know." },
		{ "troll", text = "Troll leather stinks. Can't use it." },
		{ "orc", text = "I don't buy orcs. Their skin is too scratchy." },
		{ "human", text = "Are you crazy?!", goodbye = true },
		{ "backpack", also = { "rope" }, text = "Nope, sorry, don't sell that. Go see {Al Dee} or {Lee'Delle}." },
		{ "armor", also = { "shield" }, text = "Nope, sorry, don't sell that. Ask {Dixi} or {Lee'Delle}." },
		{ "weapon", text = "Nope, sorry, don't sell that. Ask {Obi} or {Lee'Delle}." },
		{ "corpse", also = { "wares", "animal", "sell", "buy", "offer" }, text = "I'm buying fresh {corpses} of rats, rabbits and wolves. I don't buy half-decayed ones. If you have any for sale, {trade} with me." },
		-- Names
		{ "al", "dee", text = "He's an apple polisher." },
		{ "amber", text = "Now that's an interesting woman." },
		{ "billy", text = "He's a better cook than his cousin {Willie}, actually." },
		{ "willie", text = "I kinda like him. At least he says what he thinks." },
		{ "tom", text = "Yep." },
		{ "seymour", text = "He sticks his nose too much in books." },
		{ "zirella", text = "My mother?? Did you meet my mother??" },
		{ "santiago", text = "I don't have a problem with him." },
		{ "paulie", text = "Typical pencil pusher." },
		{ "oracle", text = "It's in the academy, just above Seymour. Go there once you are level 8 to leave this place." },
		{ "obi", text = "He is such a hypocrite." },
		{ "norma", text = "I like her beer." },
		{ "dixi", text = "She buys my fine leather clothes." },
		{ "loui", text = "I wonder what spectacular monsters he has found." },
		{ "lee'delle", text = "Her nose is a little high in the air, I think. She never shakes my hand." },
		{ "hyacinth", text = "I wonder if he's angry because his potion monopoly fell." },
		{ "cipfried", text = "I'm not what you'd call a 'believer'." },
		{ "dallheim", also = { "zerbrus" }, text = "He's okay." },
	},
})

local function greetCallback(npc, creature)
	local playerId = creature:getId()
	local player = Player(creature)
	-- Starting mission 6
	if player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission06) == 1 then
		npcHandler:setMessage(MESSAGE_GREET, "Hey there, |PLAYERNAME|. Did Vascalir send you to me for a {mission}?")
		-- Not finished mission 6
	elseif player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission06) > 1 and player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission06) < 6 then
		npcHandler:setMessage(MESSAGE_GREET, "Now, now - we can't work with that. Go back to that wolf den and fulfil your mission! Unless there is anything else I can help you with.")
		-- Finishing mission 6
	elseif player:getStorageValue(Storage.Quest.U9_1.TheRookieGuard.Mission06) == 6 then
		npcHandler:setMessage(MESSAGE_GREET, "Hey there, |PLAYERNAME|. You look... exhausted. Did you run a lot? And more importantly, were you able to find some war wolf leather?")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Hey there, |PLAYERNAME|. I'm Tom the tanner. If you have fresh {corpses}, leather, paws or other animal body parts, {trade} with me.")
	end
	return true
end

local function farewellCallback(creature)
	local player = Player(creature)
	local playerId = player:getId()

	if player:getSex() == PLAYERSEX_FEMALE then
		npcHandler:setMessage(MESSAGE_FAREWELL, "Good hunting, child.")
	else
		npcHandler:setMessage(MESSAGE_FAREWELL, "Good hunting, son.")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "cough syrup") then
		npcHandler:say("I had some cough syrup a while ago. It was stolen in an ape raid. I fear if you want more cough syrup you will have to buy it in the druids guild in carlin.", npc, creature)
	elseif MsgContains(message, "addon") then
		if player:getStorageValue(Storage.Quest.U7_8.DruidOutfitsRook.DruidBodyAddonRook) < 1 then
			npcHandler:say("Would you like to wear bear paws like I do? No problem, just bring me 50 bear paws and 50 wolf paws and I'll fit them on.", npc, creature)
			player:setStorageValue(Storage.Quest.U7_8.DruidOutfitsRook.DruidBodyAddonRook, 1)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "paws") or MsgContains(message, "bear paws") then
		if player:getStorageValue(Storage.Quest.U7_8.DruidOutfitsRook.DruidBodyAddonRook) == 1 then
			npcHandler:say("Have you brought 50 bear paws and 50 wolf paws?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:getItemCount(5896) >= 50 and player:getItemCount(5897) >= 50 then
				npcHandler:say("Excellent! Like promised, here are your bear paws. ", npc, creature)
				player:removeItem(5896, 50)
				player:removeItem(5897, 50)
				player:setStorageValue(Storage.Quest.U7_8.DruidOutfitsRook.DruidBodyAddonRook, 2)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				player:addOutfitAddon(148, 1)
				player:addOutfitAddon(144, 1)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have all items.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_FAREWELL, farewellCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
