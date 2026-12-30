local configMarks = {
	{ mark = "depot", position = Position(32631, 32742, 7), markId = MAPMARK_LOCK, description = "Depot" },
	{ mark = "temple", position = Position(32594, 32745, 7), markId = MAPMARK_TEMPLE, description = "Temple" },
}

local npcHandler = npc("Guide Tiko", {
	job = "banker",
	outfit = { look = 133, head = 96, body = 78, legs = 101, feet = 116 },
	says = {
		"Free escort to the depot for newcomers!",
		"Hello, is this your first visit to Port Hope? I can show you around a little.",
		"Talk to me if you need directions.",
		"Ask me if you want to know something about the world status!",
		"Need some help finding your way through Port Hope? Let me assist you.",
	},
	messages = {
		greet = "Hello there, and welcome to Port Hope! Would you like some information and a map guide?",
		walkaway = "Good bye.",
		farewell = "Good bye and enjoy your stay in Port Hope, |PLAYERNAME|",
	},
	answers = include("world_changes").guide({
		{ "information", text = "Currently, I can tell you all about the town, its temple, the bank, shops, spell trainers and the depot, as well as about the world status." },
		{ "temple", text = "The temple is in the north-eastern part of town, left of the depot. The priest there has a little alcohol problem, though. It's sad." },
		{ "bank", text = "Our bank can be found one floor above the depot. Just talk to Ferks." },
		{ "shops", text = "The shops here are very close to one another. I can mark them for you if you'd like." },
		{ "depot", text = "The depot is a place where you can safely store your belongings. You are also protected against attacks there. I escort newcomers there." },
		{ "job", text = "I'll help you not to get lost in Port Hope. I can mark important locations on your map and give you some information about the town and the world status." },
		{ "town", text = "The inhabitants of Port Hope are bravely facing the constant threat from the jungle. The town is built on pile dwellings and most shops are close to each other." },
		{ "name", text = "I'm Tiko and your guide today. Have a good day!" },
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
		player:own():collect_toward("Territorial", "Tiko", 10)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the town on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
