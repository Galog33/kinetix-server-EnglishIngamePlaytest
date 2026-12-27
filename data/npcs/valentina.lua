-- Two presents are not in the trade window: one of each for a character every year
local presents = {
	["heart backpack"] = { id = 10202, price = 500 },
	["truelove teddy"] = { id = 21953, price = 1000 },
}

local wanted = {}

local npcHandler = npc("Valentina", {
	outfit = { look = 157, head = 116, body = 116, legs = 98, feet = 45, addons = 1 },
	says = { "Love is beautiful, we are loved." },
	shop = {
		{ "crimson rose", buy = 15 },
		{ "flower bouquet", buy = 20 },
		{ "present", id = 2856, buy = 10 },
		{ "sweetheart ring", buy = 500 },
		{ "valentines cake", id = 6392, buy = 30 },
		{ "valentines card", id = 6538, buy = 5 },
	},
	messages = {
		greet = "Welcome to Valentine's Store. Let's {trade} something?",
		farewell = "Please come back from time to time.",
		walkaway = "Please come back from time to time.",
	},
	answers = {
		{ "job", text = "I am known as the saleswoman of love, as a cupid." },
		-- Dialogue keywords the NPC answers on the official server
		{ "greenshore", text = "I grew up in Greenshore, I spent most of my time here and it is very likely that I will die here. Greenshore is a lovely place." },
		{ "monastery", text = "Sometimes, the wind takes the choral singing of the monks to our coast. I alway get goosebumps when I hear it. It's so beautiful." },
		{ "tibianus", text = "He has so many followers but <whispers> I think he is doing a bad job. He should do more against the crimes happening right in front of his nose." },
		{ "solitude", text = "It's not very far to the Isle of Solitude from here but there is simply no way. Isn't that a little bit odd?!?" },
		{ "flower", text = "All flowers around Greenshore have been grown by myself." },
		{ "carlin", text = "Sometimes, when the air is crystal clear, you can see it from the shore." },
		{ "rumour", text = "You must know, many people came here to look for an underground passage to the Isle of Solitude. The people of Greenshore believe that there is one but no one ever proved its existence." },
		{ "thais", text = "It's sad to see how it changed. As a child I used to go there regularly but today I avoid going there. It's no safe place for an old woman like me." },
		{ "ocean", text = "The ocean is part of Greenshore. The sound of the sea lapping against the shore, the salty air and the vastness when you look at the horizon <sigh> - it's so peaceful." },
		{ "story", text = "What should I tell you? I'm old and I've got many things to tell even if most of them apply to Greenshore and its surrounding, the ocean and its islands offshore." },
		{ "love", text = "Love is the most important thing in the world and I help you to express it. Just ask me about my offers and I'll tell you what you can buy." },
		{ "king", text = "He has so many followers but <whispers> I think he is doing a bad job. He should do more against the crimes happening right in front of his nose." },
		{ "sea", text = "The ocean is part of Greenshore. The sound of the sea lapping against the shore, the salty air and the vastness when you look at the horizon <sigh> - it's so peaceful." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	for name, present in pairs(presents) do
		if MsgContains(message, name) then
			wanted[playerId] = name
			npcHandler:say("Do you want to buy a " .. name .. " for " .. present.price .. " gold coins?", npc, creature)
			npcHandler:setTopic(playerId, 1)
			return true
		end
	end
	if npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		local name = wanted[playerId]
		local present, store, year = presents[name], player:kv():scoped("valentines-day"), tonumber(os.date("%Y"))
		if not present or not MsgContains(message, "yes") then
			npcHandler:say("Maybe another time.", npc, creature)
		elseif store:get(name) == year then
			npcHandler:say("I am sorry, you already bought one this year.", npc, creature)
		elseif player:getMoney() + player:getBankBalance() < present.price then
			npcHandler:say("You do not have enough money.", npc, creature)
		elseif not player:addItem(present.id, 1, false) then
			npcHandler:say("You have no room for it.", npc, creature)
		else
			player:removeMoneyBank(present.price)
			store:set(name, year)
			npcHandler:say("Here you are. Somebody will be very happy!", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
