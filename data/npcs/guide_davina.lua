local configMarks = {
	{ mark = "shops", position = Position(32293, 32824, 7), markId = MAPMARK_BAG, description = "Shops" },
	{ mark = "depot", position = Position(32336, 32838, 7), markId = MAPMARK_LOCK, description = "Depot" },
	{ mark = "temple", position = Position(32317, 32826, 7), markId = MAPMARK_TEMPLE, description = "Temple" },
}

local npcHandler = npc("Guide Davina", {
	job = "banker",
	outfit = { look = 157, head = 113, body = 97, legs = 116, feet = 114, addons = 1 },
	says = {
		"I'm informed about the status the world is in. If you have questions, let me know.",
		"Need some help finding your way through Liberty Bay? Let me assist you.",
		"Free escort to the depot for newcomers!",
		"Hello, is this your first visit to Liberty Bay? I can show you around the town.",
	},
	messages = {
		greet = "Hello there, |PLAYERNAME| and welcome to Liberty Bay! Would you like some information and a map guide?",
		walkaway = "Good bye.",
		farewell = "Good bye and enjoy your stay in Liberty Bay, |PLAYERNAME|",
	},
	answers = include("world_changes").guide({
		{ "information", text = "Currently, I can tell you all about the town, its temple, the bank, shops, spell trainers and the depot, as well as about the world status." },
		{ "temple", text = "The temple is just north west of the depot. You can't miss it." },
		{ "bank", text = "Jefrey, our bank clerk, can be found inside the depot. Easy to find." },
		{ "shops", text = "You can buy weapons, armor, tools, gems, magical equipment, furniture and food here." },
		{ "depot", text = "The depot is a place where you can safely store your belongings. You are also protected against attacks there. I escort newcomers there." },
		{ "job", text = "Well, I'm a guide. I can mark important locations on your map and give you some information about the town. I do this for free, but I'm always happy about a small donation if you can spare some money." },
		{ "town", text = "This city has three main districts - a noble district, a merchant district and the slums. The class difference is clearly visible here. Most shops are in the merchant district. There are also large sugarcane plantations." },
		{ "name", text = "I'm Davina. Glad to help you today." },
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
		player:own():collect_toward("Territorial", "Davina", 10)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the town on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
