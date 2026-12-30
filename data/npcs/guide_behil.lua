local configMarks = {
	{ mark = "shops", position = Position(33223, 32422, 7), markId = MAPMARK_BAG, description = "Shops" },
	{ mark = "depottp", position = Position(33214, 32453, 7), markId = MAPMARK_LOCK, description = "Depot and Temple" },
}

local npcHandler = npc("Guide Behil", {
	job = "banker",
	outfit = { look = 146, head = 114, body = 87, legs = 85, feet = 126 },
	says = {
		"Hello, is this your first visit to Darashia? I can show you around a little.",
		"I'm well informed about the status of the world despite all the recent changes.",
		"Need some help finding your way through Darashia? Let me assist you.",
		"Free escort to the depot for newcomers!",
	},
	messages = {
		greet = "Daraman's blessings, Black Sabbatth, welcome to Darashia! Would you like some information and a map guide?",
		walkaway = "Good bye.",
		farewell = "Daraman's blessings, enjoy your stay in Darashia, |PLAYERNAME|",
	},
	answers = include("world_changes").guide({
		{ "information", text = "Currently, I can tell you all about the town, its temple, the bank, shops, spell trainers and the depot, as well as about the world status." },
		{ "temple", text = "The temple is a few floors over the depot. Just walk up the numerous stairs there." },
		{ "bank", text = "Muzir takes care of our bank business. His office is in the north-western part of the caliph's palace." },
		{ "shops", text = "You can buy weapons, armor, tools, gems, magical equipment, furniture, spells and food here." },
		{ "depot", text = "The depot is a place where you can safely store your belongings. You are also protected against attacks there. I escort newcomers there." },
		{ "job", text = "I'll show you around Darashia if you like. I can mark important locations on your map and give you some information about the town and the world status." },
		{ "town", text = "Darashia is an oriental settlement ruled by Caliph Kazzan Ibn Gadral. We have a lot of shops, carpet travel and a rotworm plague, that sums it about up." },
		{ "name", text = "My name is Behil. Glad to be your guide." },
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
		player:own():collect_toward("Territorial", "Behil", 10)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the town on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
