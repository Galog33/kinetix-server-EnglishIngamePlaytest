local npcHandler = npc("Gorn", {
	job = "banker",
	outfit = { look = 129, head = 58, body = 68, legs = 101, feet = 95 },
	says = { "General goods and paperware for sale!" },
	shop = {
		{ "basket", buy = 6 },
		{ "black book", id = 2838, buy = 15 },
		{ "blue book", id = 2844, sell = 20 },
		{ "bottle", buy = 3 },
		{ "brown book", id = 2837, buy = 15 },
		{ "bucket", buy = 4 },
		{ "candelabrum", buy = 8 },
		{ "candlestick", buy = 2 },
		{ "closed trap", buy = 280, sell = 75 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "crusher", buy = 500 },
		{ "cup", id = 2881, buy = 2 },
		{ "document", id = 2834, buy = 12 },
		{ "fishing rod", buy = 150, sell = 40 },
		{ "gemmed book", id = 2842, sell = 100 },
		{ "green book", id = 2846, sell = 15 },
		{ "greeting card", buy = 30 },
		{ "grey small book", id = 2839, buy = 15 },
		{ "hand auger", buy = 25 },
		{ "inkwell", buy = 10, sell = 8 },
		{ "jug", id = 2882, buy = 10 },
		{ "machete", buy = 35, sell = 6 },
		{ "mug", buy = 4 },
		{ "net", id = 31489, buy = 50 },
		{ "orange backpack", buy = 20 },
		{ "orange bag", buy = 5 },
		{ "orange book", id = 2843, sell = 30 },
		{ "parchment", id = 2814, buy = 8, sell = 5 },
		{ "parchment", id = 2835, buy = 8 },
		{ "pick", buy = 50, sell = 15 },
		{ "plate", buy = 6 },
		{ "present", id = 2856, buy = 10 },
		{ "rope", buy = 50, sell = 15 },
		{ "sail pass", sell = 25 },
		{ "scroll", id = 2815, buy = 5 },
		{ "scythe", buy = 50, sell = 10 },
		{ "shovel", buy = 50, sell = 8 },
		{ "torch", buy = 2 },
		{ "valentine's card", buy = 30 },
		{ "watch", buy = 20, sell = 6 },
		{ "wooden hammer", sell = 15 },
		{ "worm", buy = 1 },
	},
	messages = {
		greet = "Oh, please come in, |PLAYERNAME|. What do you need?",
		farewell = "Good bye.",
		walkaway = "Good bye.",
		trade = "Of course, just browse through my wares. {Footballs} have to be purchased separately.",
	},
	answers = {
		{ "job", text = "I am selling equipment of all kinds. Do you need anything?" },
		{ "king", also = { "tibianus" }, text = "The king supports Tibia's economy a lot." },
		{ "magic", text = "Magic? Ask a sorcerer or druid about that." },
		{ "name", text = "I am Gorn. My goods are known all over Tibia." },
		{ "time", text = "It is exactly |TIME|. Maybe you want to buy a watch?" },
		{ "druids", text = "This druids are nice people, you will find them in the east of the town." },
		{ "knights", text = "Even the strong knights need my equipment on their travels though Tibia." },
		{ "sorcerers", text = "You can find him in the sorcerer guild." },
		{ "elane", text = "She's the leader of the paladin guild." },
		{ "baxter", text = "Old Baxter was a rowdy, once. In our youth we shared some adventures and women." },
		{ "bozo", text = "Bah! Go away with this bozoguy." },
		{ "frodo", text = "Frodo is a jolly fellow." },
		{ "ferumbras", text = "We had a clash or two in the old days." },
		{ "gregor", text = "Even the strong knights need my equipment on their travels though Tibia." },
		{ "lynda", text = "That's a pretty one." },
		{ "mcronald", text = "I hardly know the McRonalds." },
		{ "muriel", text = "You can find him in the sorcerer guild." },
		{ "oswald", text = "This Oswald has not enough to work and too much time to spread rumours." },
		{ "quentin", text = "He advices newcomers to buy at my store. I love that guy!" },
		{ "sam", text = "Strong as an ox, could armwrestle a minotaur, I bet." },
		{ "xodet", text = "He owns the magic shop here. But be aware: The prices are enormous." },
		-- Dialogue keywords the NPC answers on the official server
		{ "harkath bloodblade", text = "I hardly know him." },
		{ "the first dragon", text = "It's told that some hero killed him and absorbed his power." },
		{ "ammunition", text = "Galuna sells them now in her own shop. Go and ask her about that." },
		{ "crossbow", text = "Galuna sells them now in her own shop. Go and ask her about that." },
		{ "eclesius", text = "I sometimes see him from afar, but he never makes it as far as my store, usually stops at Frodo's hut." },
		{ "general", text = "I don't like titles." },
		{ "galuna", text = "In the past she delivered all the bows and arrows to me. She has now her own shop at the paladin guild." },
		{ "arrow", text = "Galuna sells them now in her own shop. Go and ask her about that." },
		{ "fluid", text = "Find the magic shop." },
		{ "lugri", text = "Never heard that name." },
		{ "news", text = "Taxes will increase soon, so buy as much as you can right now." },
		{ "bolt", text = "Galuna sells them now in her own shop. Go and ask her about that." },
		{ "army", text = "Armies are too hierarchical for my taste." },
		{ "bow", text = "Galuna sells them now in her own shop. Go and ask her about that." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "football") then
		npcHandler:say("Do you want to buy a football for 111 gold?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			local player = Player(creature)
			if player:getMoney() + player:getBankBalance() >= 111 then
				npcHandler:say("Here it is.", npc, creature)
				player:addItem(2990, 1)
				player:removeMoneyBank(111)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
