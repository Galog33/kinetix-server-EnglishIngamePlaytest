local BloodBrothers = Storage.Quest.U8_4.BloodBrothers

local npcHandler = npc("Maris", {
	job = "sailor",
	outfit = { look = 151, head = 78, body = 51, legs = 85, feet = 126 },
	messages = {
		greet = "I hope you have a good reason to step near my {ship}, |PLAYERNAME|.",
		farewell = "Yeah, bye or whatever.",
		walkaway = "Bye.",
	},
	answers = {
		{
			"fenrock",
			text = "Do you want go to the Fenrock for |TRAVELCOST|?",
			cost = 100,
			yes = { travel = Position(32563, 31313, 7) },
			no = "Alright then!",
		},
		{
			"mistrock",
			text = "Do you want go to the Mistrock for |TRAVELCOST|?",
			cost = 100,
			yes = { travel = Position(32640, 31439, 7) },
			no = "Alright then!",
		},
		{ "offer", also = { "passage" }, text = "I can take you to {Fenrock} and {Mistrock}!" },
		{ "job", also = { "captain" }, text = "I am Maris, Captain of this ship." },
		{
			"alori mort",
			text = "Stop mumbling and don't bug me.",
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
		if player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Mission02) == 1 and player:getItemCount(8199) > 0 and player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Cookies.Maris) < 0 then
			npcHandler:say("The good thing about cookies is that they last for a long time. So they are well suited for a boat trip. I'll take some of those, okay?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("It'd be better for you to leave now.", npc, creature)
		end
	elseif message == "yes" then
		if npcHandler:getTopic(playerId) == 1 and player:removeItem(8199, 1) then -- garlic cookie
			npcHandler:say("Let's try that stuff first - ARRRRRRHH! <coughs> That must have been the worst cookie I've ever eaten. Get off my ship.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_4.BloodBrothers.Cookies.Maris, 1)
			npcHandler:setTopic(playerId, 0)
		end
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
