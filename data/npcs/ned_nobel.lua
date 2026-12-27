local npcHandler = npc("Ned Nobel", {
	-- ASSUMED(15.40): the sources do not show his clothes
	outfit = { look = 132, head = 78, body = 94, legs = 114, feet = 115 },
	says = {
		"A prosperous new year!",
		"Rockits for everyone! Come and have some fun!",
	},
	shop = {
		{ "fireworks rocket", buy = 50 },
	},
	messages = {
		greet = "Hi fellow, do you need rockits for the upcoming turn of the year? Just let me know if you want to {trade}.",
		trade = "Here, take a look. But don't light them here in my pocket! I wish you a Happy New Year!",
		farewell = "I wish you a prosperous new year |PLAYERNAME|!",
		walkaway = "I wish you a prosperous new year!",
	},
	answers = {
		{ "name", text = "My name is Ned. Ned Nobel. Maybe you knew my father, his name was Alfred!" },
		{ "alfred", text = "He laid the foundation for my invention." },
		{ "father", text = "He laid the foundation for my invention." },
		{ "invention", text = "I did plenty of testing and I can proudly say that they are much safer and better now. Nevertheless I can't tell you the formula. It's a secret." },
		{ "job", text = "I'm an inventor and a salesman. You know, without money no inventions." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	if MsgContains(message, "secret") then
		npcHandler:say("No, I will not tell you and now stop bothering me I have to work.", npc, creature)
		npcHandler:removeInteraction(npc, creature)
		npcHandler:resetNpc(creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
