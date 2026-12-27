local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

local npcHandler = npc("Brodrosch", {
	job = "banker",
	outfit = { look = 66 },
	says = { "Passage to Cormaya! Unforgettable steamboat ride!" },
	messages = {
		greet = "Welcome, |PLAYERNAME|! May earth protect you on the rocky grounds. If you need a {passage}, I can help you.",
		farewell = "Good bye.",
		walkaway = "Good bye then.",
	},
	answers = {
		{
			"farmine",
			text = {
				"Well, you might be just the hero they need there. To tell you the truth, some our most reliable ore mines have started to run low. ...",
				"This is why we developed new steamship technologies to be able to further explore and cartograph the great subterraneous rivers. Our brothers have established a base on a continent far, far away. ...",
				"We call that the far, far away base. But since it will hopefully become a flourishing mine one day, most of us started to call it {Farmine}. The dwarfs there could really use some help right now.",
			},
			when = function(player)
				return player:getStorageValue(TheNewFrontier.FarmineFirstTravel) < 1
			end,
			action = function(player)
				if player:getStorageValue(TheNewFrontier.FarmineFirstTravel) < 1 then
					player:setStorageValue(TheNewFrontier.FarmineFirstTravel, 1)
				end
			end,
		},
		{
			"farmine",
			text = "Do you seek a ride to Farmine for |TRAVELCOST|?",
			cost = 210,
			discount = { "postman", "new frontier" },
			yes = {
				text = "Full steam ahead!",
				travel = function(player)
					local destination = Position(33025, 31553, 14)
					if player:getStorageValue(TheNewFrontier.Mission05[1]) == 2 then --if The New Frontier Quest 'Mission 05: Getting Things Busy' complete then Stage 3
						destination.z = 10
					elseif player:getStorageValue(TheNewFrontier.Mission03) >= 2 then --if The New Frontier Quest 'Mission 03: Strangers in the Night' complete then Stage 2
						destination.z = 12
					end
					return destination
				end,
			},
			no = "We would like to serve you some time.",
		},
		{
			"cormaya",
			text = {
				"Well, you might be just the hero they need there. To tell you the truth, some our most reliable ore mines have started to run low. ...",
				"This is why we developed new steamship technologies to be able to further explore and cartograph the great subterraneous rivers. Our brothers have established a base on a continent far, far away. ...",
				"We call that the far, far away base. But since it will hopefully become a flourishing mine one day, most of us started to call it {Farmine}. The dwarfs there could really use some help right now.",
			},
			when = function(player)
				if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission01) == 4 then
					player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission01, 5)
				end
			end,
		},
		{
			"cormaya",
			text = "Do you seek a ride to Cormaya for |TRAVELCOST|?",
			cost = 160,
			discount = { "postman" },
			yes = { text = "Full steam ahead!", travel = Position(33311, 31989, 15) },
			no = "We would like to serve you some time.",
		},
		{
			"gnomprona",
			text = "Would you like to travel to Gnomprona for |TRAVELCOST|?",
			cost = 200,
			discount = "postman",
			yes = { text = "Full steam ahead!", travel = Position(33516, 32856, 14) },
			no = "Then not.",
		},
		{ "passage", text = "Do you want me take you to {Cormaya}, {Farmine} or to {Gnomprona}?" },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "ticket") then
		if Player(creature):getStorageValue(Storage.WagonTicket) >= os.time() then
			npcHandler:say("Your weekly ticket is still valid. Would be a waste of money to purchase a second one", npc, creature)
			return true
		end

		npcHandler:say("Do you want to purchase a weekly ticket for the ore wagons? With it you can travel freely and swiftly through Kazordoon for one week. 250 gold only. Deal?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) > 0 then
		local player = Player(creature)
		if npcHandler:getTopic(playerId) == 1 then
			if not player:removeMoneyBank(250) then
				npcHandler:say("You don't have enough money.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:setStorageValue(Storage.WagonTicket, os.time() + 7 * 24 * 60 * 60)
			npcHandler:say("Here is your stamp. It can't be transferred to another person and will last one week from now. You'll get notified upon using an ore wagon when it isn't valid anymore.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) > 0 then
		npcHandler:say("No then.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
