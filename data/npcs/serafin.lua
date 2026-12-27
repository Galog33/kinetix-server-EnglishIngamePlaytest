local BloodBrothers = Storage.Quest.U8_4.BloodBrothers

local npcHandler = npc("Serafin", {
	outfit = { look = 129, head = 96, body = 123, legs = 86, feet = 98 },
	shop = {
		{ "aubergine", buy = 8 },
		{ "banana", buy = 5 },
		{ "blueberry", buy = 1 },
		{ "carrot", buy = 3 },
		{ "cherry", buy = 1 },
		{ "corncob", buy = 3 },
		{ "grapes", buy = 3 },
		{ "juice squeezer", buy = 100 },
		{ "lemon", buy = 3 },
		{ "mango", buy = 10 },
		{ "melon", buy = 10 },
		{ "orange", buy = 10 },
		{ "potato", buy = 4 },
		{ "pumpkin", buy = 10 },
		{ "strawberry", buy = 2 },
		{ "white mushroom", buy = 10 },
	},
	messages = {
		greet = "Welcome to my fruit and vegetable store, |PLAYERNAME|! Ask me for a {trade} if you'd like to see my wares.",
	},
	answers = {
		{
			"alori mort",
			text = "There's something about these words which makes me feel awkward. Or maybe it's you who causes that feeling. You better get lost.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Mission03) == 1
			end,
		},
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if message == "cookie" then
		if player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Mission02) == 1 and player:getItemCount(8199) > 0 and player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Cookies.Serafin) < 0 then
			npcHandler:say("Oh, no I don't sell cookies. Or, do you mean you'd like to give me one?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("It'd be better for you to leave now.", npc, creature)
		end
	elseif message == "yes" then
		if npcHandler:getTopic(playerId) == 1 and player:removeItem(8199, 1) then -- garlic cookie
			npcHandler:say("COUGH?! What kind of a mean trick is that? Get out of my shop!", npc, creature)
			player:setStorageValue(Storage.Quest.U8_4.BloodBrothers.Cookies.Serafin, 1)
			npcHandler:setTopic(playerId, 0)
		end
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
