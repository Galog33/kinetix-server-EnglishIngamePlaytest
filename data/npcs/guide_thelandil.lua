local configMarks = {
	{ mark = "depot", position = Position(32681, 31686, 7), markId = MAPMARK_LOCK, description = "Depot and Shops" },
	{ mark = "temple", position = Position(32732, 31634, 7), markId = MAPMARK_TEMPLE, description = "Temple" },
}

local npcHandler = npc("Guide Thelandil", {
	job = "banker",
	outfit = { look = 159, head = 78, body = 80, legs = 101, feet = 96 },
	says = {
		"Hello, is this your first visit to Ab'Dendriel? I can show you around a little.",
		"Talk to me if you need directions.",
		"Free escort to the depot for newcomers!",
		"If you want to know something about the status of this world, talk to me.",
	},
	messages = {
		greet = "Hello there, |PLAYERNAME| and welcome to Ab'Dendriel! Would you like some information and a map guide?",
		walkaway = "Good bye.",
		farewell = "Good bye and enjoy your stay in Ab'Dendriel, |PLAYERNAME|",
	},
	answers = include("world_changes").guide({
		{ "information", text = "Currently, I can tell you all about the town, its temple, the bank, shops, spell trainers and the depot, as well as about the world status." },
		{ "temple", text = "The temple is built around the elves' holy tree. You can find it north of this harbour." },
		{ "bank", text = "Finarfin is in charge of the bank. You can find him on the lowest floor of the depot." },
		{ "shops", text = "You can buy weapons, armor, tools, gems, magical equipment, instruments, furniture, spells and food here." },
		{ "depot", text = "The depot is a place where you can safely store your belongings. You are also protected against attacks there. I escort newcomers there." },
		{ "town", text = "The elves have constructed Ab'Dendriel mainly in and on trees. There is also a large underground cave system with shops, a prison and troll caves." },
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
		player:own():collect_toward("Territorial", "Thelandil", 10)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the town on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
