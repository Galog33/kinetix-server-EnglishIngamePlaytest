local BloodBrothers = Storage.Quest.U8_4.BloodBrothers

local npcHandler = npc("Ortheus", {
	job = "trader",
	outfit = { look = 153, head = 40, body = 121, legs = 121, feet = 116 },
	messages = {
		greet = "What's your business here with the {magicians}, |PLAYERNAME|?",
	},
	answers = {
		{ "magicians", text = "I can't imagine a better place to live." },
		{ "live", text = "Though the city has seen better days, the quality of life is still much better than in most other cities." },
		{ "job", text = "Hm, good question. Maybe old, wise man?" },
		{ "name", text = "I'm used to being called old man. Simple as that." },
		{ "vampire", text = "I don't know what you're talking about." },
		{ "blood", text = "Yes, it's a bit messy down there. Sorry." },
		{ "julius", text = "Doesn't ring a bell." },
		{ "armenius", text = "He rarely comes here." },
		{ "maris", text = "A man of the seas." },
		{ "lisander", text = "He used to visit me for a chat, but ever since that new tavern opened I haven't seen him much anymore." },
		{ "serafin", text = "He sometimes delivers fruit and vegetables to this quarter." },
		{ "yalahar", text = "Though the city has seen better days, the quality of life is still much better than in most other cities." },
		{ "quarter", text = "I can't imagine a better place to live" },
		{
			"alori mort",
			text = "Whatever that's supposed to mean.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Mission03) == 1
			end,
		},
		{ "reward", text = "I don't have anything that I could give you as a reward. Guess you aren't so selfless after all, huh?" },
		{ "augur", text = "They try to protect the city and do a decent job. Well - no, a poor job, I mean a poor job." },
		{ "mission", also = { "quest" }, text = "You can bring me a mug of tea if you want to." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()
	if message == "cookie" then
		if player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Mission02) == 1 and player:getItemCount(8199) > 0 and player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Cookies.Ortheus) < 0 then
			npcHandler:say("A cookie? Well... I have to admit I haven't had one for ages. Can I have it?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("It'd be better for you to leave now.", npc, creature)
		end
	elseif message == "yes" then
		if npcHandler:getTopic(playerId) == 1 and player:removeItem(8199, 1) then -- garlic cookie
			npcHandler:say("Well thanks, it looks tasty, I'll just take a bi - COUGH! Are you trying to poison me?? Get out of here before I forget myself!", npc, creature)
			player:setStorageValue(Storage.Quest.U8_4.BloodBrothers.Cookies.Ortheus, 1)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:removeItem(2880, 17) then -- mug of tea
				npcHandler:say("Wow. These polite young adventurers nowadays. Thank you.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Hmmm, you don't have tea with you.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	elseif message == "tea" then
		npcHandler:say("Have you actually brought me a mug of tea??", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif message == "no" then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("What a pity.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
