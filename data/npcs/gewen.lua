-- Travel
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

local npcHandler = npc("Gewen", {
	job = "banker",
	outfit = { look = 139, head = 132, legs = 86, feet = 95 },
	says = { "Nothing beats the feeling of flying with a carpet!" },
	messages = {
		greet = "Greetings, traveller |PLAYERNAME|. Where do you want me to {fly} you? Or do you need a weekly ticket for the Kazordoon public lorry transport?",
		farewell = "Good bye!",
		walkaway = "Good bye!",
	},
	answers = {
		{
			"farmine",
			text = "Never heard about a place like this.",
			when = function(player)
				return player:getStorageValue(TheNewFrontier.Mission10[1]) ~= 2
			end,
		},
		{
			"farmine",
			text = "Do you seek a ride to Do you seek a ride to Farmine for |TRAVELCOST|? for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32983, 31539, 1) },
			no = "You shouldn't miss the experience.",
		},
		{
			"zao",
			text = "Never heard about a place like this.",
			when = function(player)
				return player:getStorageValue(TheNewFrontier.Mission10[1]) ~= 2
			end,
		},
		{
			"zao",
			text = "Do you seek a ride to Do you seek a ride to Farmine for |TRAVELCOST|? for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32983, 31539, 1) },
			no = "You shouldn't miss the experience.",
		},
		{
			"darashia",
			text = "Do you seek a ride to Darashia on Darama for |TRAVELCOST|?",
			cost = 40,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33270, 32441, 6) },
			no = "You shouldn't miss the experience.",
		},
		{
			"svargrond",
			text = "Do you seek a ride to Svargrond for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32253, 31097, 4) },
			no = "You shouldn't miss the experience.",
		},
		{
			"femor hills",
			text = "Do you seek a ride to the Femor Hills for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32536, 31837, 4) },
			no = "You shouldn't miss the experience.",
		},
		{
			"edron",
			text = "Do you seek a ride to Edron for |TRAVELCOST|?",
			cost = 40,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33193, 31784, 3) },
			no = "You shouldn't miss the experience.",
		},
		{
			"hills",
			text = "Do you seek a ride to the Femor Hills for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32536, 31837, 4) },
			no = "You shouldn't miss the experience.",
		},
		{
			"issavi",
			text = "Do you seek a ride to Issavi for |TRAVELCOST|?",
			cost = 100,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33957, 31515, 0) },
			no = "You shouldn't miss the experience.",
		},
		{
			"marapur",
			text = "Do you seek a ride to Marapur for |TRAVELCOST|?",
			cost = 70,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33805, 32767, 2) },
			no = "You shouldn't miss the experience.",
		},
		{ "fly", text = "I can fly you to {Darashia}, {Svargrond}, {Edron}, {Issavi}, {Zao}, {Femor Hills} or to {Marapur} if you like. Where do you want to go?" },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "ticket") then
		if player:getStorageValue(Storage.WagonTicket) >= os.time() then
			npcHandler:say("Your weekly ticket is still valid. Would be a waste of money to purchase a second one", npc, creature)
			return true
		end

		npcHandler:say("Do you want to purchase a weekly ticket for the ore wagons? With it you can travel freely and swiftly through Kazordoon for one week. 250 gold only. Deal?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			if not player:removeMoneyBank(250) then
				npcHandler:say("You don't have enough money.", npc, creature)
				return true
			end

			player:setStorageValue(Storage.WagonTicket, os.time() + 7 * 24 * 60 * 60)
			npcHandler:say("Here is your stamp. It can't be transferred to another person and will last one week from now. You'll get notified upon using an ore wagon when it isn't valid anymore.", npc, creature)
		elseif MsgContains(message, "no") then
			npcHandler:say("No then.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
