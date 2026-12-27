local FishForASerpent = Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent
local TheHuntForTheSeaSerpent = Storage.Quest.U8_2.TheHuntForTheSeaSerpent

local npcHandler = npc("Captain Haba", {
	job = "sailor",
	outfit = { look = 98 },
	says = {
		"Is this a mutiny or what? Move, move!!",
		"In the rigging ya lazy fools!",
		"I wanna see you movin' ya lazy fools!!",
		"Full sails!! There's a sea serpent to catch!!",
	},
	messages = {
		farewell = "Bye.",
		walkaway = "Bye.",
	},
	answers = {
		{ "name", text = "My name is Haba, Captain Haba for ya little worm." },
		{ "pirate", text = "I ain't no pirate. Don't let yourself mislead by my pirate hat. I got it from a friend of mine." },
		{ "friend", text = "Most o' my friends are dead the others don't like me anymore......well, seems there aren't many left." },
		{ "yeti", also = { "chakoya" }, text = "What fo' godsake shall that be??" },
		{ "barbarian", text = "Who are ya calling a barbarian?!? Watch your tongue here on board or you end up as fish fodder!" },
		{ "port hope", also = { "liberty bay", "edron", "ab'dendriel", "darashia", "ankrahmun", "issavi", "kazordoon", "krailos", "rathleton", "roshamuul", "farmine" }, text = "Dis is no passenger ship it's a WARship. I'm on hunting business." },
		{ "ferumbras", text = "Never heard of him. He is no captain that's for sure, otherwise I'd know him. I was on the sea for the last 20 years hunting this, this monster." },
		{ "monster", also = { "beast", "sea serpent" }, text = "Yee, I've been chasing that monster for over 20 years now. I promise I'll bring it down!" },
		{ "rum", text = "It lets me forget the long years, the lost years. The years I was chasing after THAT monster, the sea serpent." },
		{ "job", text = "Ye, I command 'is ship!" },
		{ "ship", text = "Our last ship has been destroyed by the most evil creature of the ocean: the sea serpent. To continue our hunt, I've bought this ship here." },
		{ "bonelord", text = "Never seen one." },
		{ "banor", also = { "uman", "zathroth" }, text = "I'm faithful - I'll catch that monster one day. Yes I will, as sure as my name is Captain Haba!!" },
		{ "queen", text = "On the high seas there is no queen. At least I didn't see her yet. Hararar!" },
		{ "king", text = "On the high seas there is no king. At least I didn't see him yet. Hararar!" },
		{ "body", text = "Arms, legs, head, whatever. I got injuries on almost every part of my body!" },
		{ "buy", also = { "shop", "sell" }, text = "This is no shop boy, this is a warship!" },
		{ "camp", also = { "grimlund", "nibelor", "tyrusng", "okolnir" }, text = "We aren't even near that location! Wanna swim? Harharhar!" },
		{ "druid", text = "I know Marvik in Thais. He once helped me with a furuncle I had on my ...ahh, doesn't matter. He's a nice gran'pa, though!" },
		{ "enemies", also = { "victory" }, text = "My worst enemy is a huge sea serpent. I dunno when I started to follow it's trail. I'll kill it and if it's the last thing I'll do, I'll kill it!" },
		{ "leader", text = "This is a ship and the captain is some kind o' leader, isn't he? <mumbles>..stupid..landlubber." },
		{ "raiders", text = "What fo' godsake shall that be??" },
		{ "shaman", text = "Seems that they are some sort o' druids fo' the Norseman." },
		{ "story", text = "I'm full of stories mate! Name a body part and I tell you the story what happened to it!" },
	},
})

local function greetCallback(npc, creature)
	local player = Player(creature)

	if player:getStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.QuestLine) == 2 then
		npcHandler:setMessage(MESSAGE_GREET, "Harrr, landlubber wha'd ya want? Askin' for a {passage}?")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Harrr, landlubber wha'd ya want?")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "mission", "hunt", "passage" }, message:lower()) then
		if MsgContains(message, "passage") then
			if player:getStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent) < 5 then
				npcHandler:say("Hold your horses! First we need to get more {bait} fo' the sea serpent. Bring me the fish I requested and we can set sails immediately.", npc, creature)
				return true
			end
		end
		if player:getStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent) < 0 then
			npcHandler:say("Ya wanna join the hunt fo' the {sea serpent}? Be warned ya may pay with ya life! Are ya in to it?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent) < 5 then
			npcHandler:say("You got any {baits} for me?", npc, creature)
		elseif player:getStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent) >= 5 then
			npcHandler:say("A'right, wanna put out to sea?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("A'right, we are here to resupply our stock of baits to catch the sea serpent. Your first task is to bring me 5 fish they are easy to catch. When you got them ask me for the {bait} again.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.DefaultStart, 1)
			player:setStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent, 1)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Let's go fo' a {hunt} and bring the beast down!", npc, creature) --test
			player:teleportTo(Position(31942, 31047, 6))
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			if player:getStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.QuestLine) < 0 then
				player:setStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.QuestLine, 1)
			end
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "bait") then
		if player:getStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent) == 1 then
			if player:removeItem(3578, 5) then
				npcHandler:say("Excellent, now bring me 5 northern pike.", npc, creature)
				player:setStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent, 2)
			end
		elseif player:getStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent) == 2 then
			if player:removeItem(3580, 5) then
				npcHandler:say("Excellent, now bring me 5 green perch.", npc, creature)
				player:setStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent, 3)
			end
		elseif player:getStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent) == 3 then
			if player:removeItem(7159, 5) then
				npcHandler:say("Excellent, now bring me 5 rainbow trout.", npc, creature)
				player:setStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent, 4)
			end
		elseif player:getStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent) == 4 then
			if player:removeItem(7158, 5) then
				npcHandler:say("Excellent, that should be enough fish to make the bait. Tell me when ya're ready fo' the {hunt}.", npc, creature)
				player:setStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent, 5)
			end
		elseif player:getStorageValue(Storage.Quest.U8_2.TheHuntForTheSeaSerpent.FishForASerpent) >= 5 then
			npcHandler:say("The bait is ready, tell me if ya're ready to start the hunt.", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
