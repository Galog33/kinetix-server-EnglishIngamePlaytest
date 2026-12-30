local configMarks = {
	{ mark = "depot", position = Position(33625, 31894, 6), markId = MAPMARK_LOCK, description = "Depot" },
	{ mark = "temple", position = Position(33594, 31899, 6), markId = MAPMARK_TEMPLE, description = "Temple" },
}

local npcHandler = npc("Guide Kunibert", {
	job = "banker",
	outfit = { look = 132, head = 38, body = 46, legs = 68, feet = 29, addons = 3 },
	says = {
		"Talk to me if you need directions.",
		"Hello, is this your first visit to Rathleton? I can show you around a little.",
		"Free escort to the depot for newcomers!",
	},
	messages = {
		greet = "Welcome to Rathleton, |PLAYERNAME|! Looking for a transport to the main isle of Oramond or would you like some information and a mapguide?",
		walkaway = "Good bye.",
		farewell = "Good bye and enjoy your stay in Rathleton, |PLAYERNAME|",
	},
	answers = include("world_changes").guide({
		{ "information", text = "Currently, I can tell you all about the town, its temple, the bank, shops, spell trainers and the depot, as well as about the world status." },
		{ "temple", text = "The temple can be found in one of the uptown districts. Look for stairs up from the lower city, you'll find the temple in the northwest of the upper city." },
		{ "bank", text = "The First Oramond Bank is an important part of Rathleton, and is situated in the centre of the upper city. I can mark it on your map if you want." },
		{ "shops", text = "You can buy almost everything here! Visit one of our shops for weapons, armors, magical equipment, spells, gems, tools, furnitureand everything else you can imagine." },
		{ "depot", text = "The depot is a place where you can safely store your belongings. You are also protected against attacks there. I escort newcomers there." },
		{ "job", text = " I will help you find your way in the marvellous city of Rathleton. I can mark important locations on your map and give you someinformation about the town and the world status." },
		{ "town", text = "This city is a modern marvel of progress. The city's wealth and industry is based on the famous glooth. The magistrate runs the city according to the wishes of its inhabitants." },
		{ "name", text = "I'm Kunibert, of course." },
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
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the town on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
