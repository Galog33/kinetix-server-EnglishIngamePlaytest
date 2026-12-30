local configMarks = {
	{ mark = "shops", position = Position(33210, 31818, 7), markId = MAPMARK_BAG, description = "Shops" },
	{ mark = "depot", position = Position(33173, 31812, 7), markId = MAPMARK_LOCK, description = "Depot" },
	{ mark = "temple", position = Position(33210, 31814, 7), markId = MAPMARK_TEMPLE, description = "Temple" },
}

local npcHandler = npc("Guide Jonathan", {
	job = "banker",
	outfit = { look = 134, head = 116, body = 3, feet = 117 },
	says = {
		"Free escort to the depot for newcomers!",
		"Hello, is this your first visit to Thais? I can show you around a little.",
		"Need some help finding your way through Thais? Let me assist you.",
		"Talk to me if you need directions.",
	},
	messages = {
		greet = "Hello there, |PLAYERNAME| and welcome to Edron! Would you like some {information} and a {map} guide?",
		walkaway = "Good bye.",
		farewell = "Good bye and enjoy your stay in Edron, |PLAYERNAME|.",
	},
	answers = include("world_changes").guide({
		{ "information", text = "Currently, I can tell you all about the town, its temple, the bank, shops, spell trainers and the depot, as well as about the world status." },
		{ "temple", text = "The temple is near the shop area in the eastern part of the castle. Just go downstairs." },
		{ "bank", text = "Our local bank clerk is called Ebenizer. You can find him north of the depot, near the food shop." },
		{ "shops", text = "You can buy weapons, armor, tools, gems, magical equipment, furniture, spells and food here." },
		{ "job", text = "I'm your guide to the beautiful town Edron. I can mark important locations on your map and give you some information about the town and the world status." },
		{ "town", text = "The town of Edron with its shops and facilities is built inside strong castle walls. Another remarkable building is the magic academy." },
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
		player:own():collect_toward("Territorial", "Jonathan", 10)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the town on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
