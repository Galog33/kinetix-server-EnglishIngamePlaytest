local configMarks = {
	{ mark = "shops", position = Position(32827, 31239, 7), markId = MAPMARK_BAG, description = "Weapons and Amror" },
	{ mark = "depot", position = Position(32786, 31248, 7), markId = MAPMARK_LOCK, description = "Depot" },
	{ mark = "temple", position = Position(32786, 31276, 7), markId = MAPMARK_TEMPLE, description = "Temple" },
}

local npcHandler = npc("Guide Edna", {
	job = "banker",
	outfit = { look = 276, head = 58, body = 43, legs = 38, feet = 76 },
	says = { "Want to know the status of all the world changes? Ask me." },
	messages = {
		greet = "Meow, welcome to Yalahar |PLAYERNAME|! Even though I might not look like it, I can give you {information} and a {map} guide. Need some?",
		walkaway = "Good bye.",
		farewell = "Enjoy your stay in Yalahar, |PLAYERNAME|. Meow.",
	},
	answers = include("world_changes").guide({
		{ "information", text = "Currently, I can tell you all about the town, its temple, the bank, shops, spell trainers and the depot, as well as about the world status." },
		{ "temple", text = "The temple is just south west of here. Actually, it's a temple raft and the priestess is somewhat... meow... you'll see what I mean." },
		{ "bank", text = "Our bank clerk Znozel is somewhat... special. You can find him north of this harbour and then to the right, past the tavern." },
		{ "shops", text = "You can buy weapons, armor, tools, gems, magical equipment, furniture, spells and food here." },
		{ "depot", text = "The depot is a place where you can safely store your belongings. You are also protected against attacks there. I escort newcomers there, but it's just north of here." },
		{ "job", text = "I'm the only feline guide in Tibia. I might not have fingers anymore, but with my paw I can still mark important locations on your map and give you some information about the town and the world status." },
		{ "town", text = "Yalahar is a very old city of gigantic size, consisting of a city centre and eight quarters. The beings that are closest to be called rulers of the city are the Yalahari." },
		{ "name", text = "I'm Jonathan. Pleased to meet you." },
	}),
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "map", "marks" }, message) then
		npcHandler:say("Would you like me to mark locations like - for example - the depot, bank and shops on your map?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Here you go.", npc, creature)
		local mark
		for i = 1, #configMarks do
			mark = configMarks[i]
			player:addMapMark(mark.position, mark.markId, mark.description)
		end
		player:own():collect_toward("Territorial", "Edna", 10)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the town on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
