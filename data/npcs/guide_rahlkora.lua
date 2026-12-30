local configMarks = {
	{ mark = "shops", position = Position(33130, 32815, 7), markId = MAPMARK_BAG, description = "Shops" },
	{ mark = "depot", position = Position(33126, 32841, 7), markId = MAPMARK_LOCK, description = "Depot" },
	{ mark = "temple", position = Position(33195, 32852, 7), markId = MAPMARK_TEMPLE, description = "Temple" },
}

local npcHandler = npc("Guide Rahlkora", {
	job = "banker",
	outfit = { look = 150, head = 79, body = 97, legs = 78, feet = 96 },
	says = {
		"Need some help finding your way through Ankrahmun? Let me assist you.",
		"Free escort to the depot for newcomers!",
		"Need to know something about the status of this world? Let me answer your questions.",
		"Hello, is this your first visit to Ankrahmun? I can show you around a little.",
		"Talk to me if you need directions.",
	},
	messages = {
		greet = "Welcome to Ankrahmun, |PLAYERNAME|! This city can be a bit confusing at first. Would you like some information and a map guide?",
		walkaway = "Good bye.",
		farewell = "Good bye and enjoy your stay in Ankrahmun, |PLAYERNAME|.",
	},
	answers = include("world_changes").guide({
		{ "information", text = "Currently, I can tell you all about the town, its temple, the bank, shops, spell trainers and the depot." },
		{ "temple", text = "The temple is in the south-eastern part of town. If you exit the depot to the south and walk east - slightly south-east - you can't miss it." },
		{ "bank", text = "Tesha is in charge of both the bank and the gem store. You can find her on the market pyramid. Just exit the depot on the north side and walk up the next pyramid." },
		{ "shops", text = "You can buy weapons, armor, tools, gems, magical equipment, furniture, spells and food here." },
		{ "depot", text = "The depot is a place where you can safely store your belongings. You are also protected against attacks there. I escort newcomers there." },
		{ "job", text = "I will help you to find your way around Ankrahmun. I can mark important locations on your map and give you some information about the town." },
		{ "town", text = "Ankrahmun consists almost completely of pyramids. You can walk up and down those pyramids just like you'd climb up stairs. Most shops are on the upper floors." },
		{ "name", text = "My name is Rahlkora. I'm a guide." },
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
		player:own():collect_toward("Territorial", "Rahlkora", 10)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the town on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
