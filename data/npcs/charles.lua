local shortcuts = {
	["thais"] = { price = 100, position = Position(32310, 32210, 6) },
	["edron"] = { price = 90, position = Position(33173, 31764, 6) },
	["liberty bay"] = { price = 20, position = Position(32285, 32891, 6) },
	["yalahar"] = { price = 200, position = Position(32816, 31272, 6) },
}

local isles = {
	[1] = { isMission = true, position = Position(32031, 32463, 7) },
	[2] = { isMission = false, position = Position(33454, 32160, 7) },
	[3] = { isMission = false, position = Position(32112, 31745, 7) },
	[4] = { isMission = false, position = Position(32457, 32937, 7) },
}

local npcHandler, keywordHandler = npc("Charles", {
	job = "sailor",
	outfit = { look = 134, head = 57, body = 67, legs = 95, feet = 60 },
	says = { "Passages to Thais, Darashia, Edron, Venore, Ankrahmun, Liberty Bay and Yalahar." },
	messages = {
		greet = "Ahoy. Where can I sail you today?",
		farewell = "Bye.",
		walkaway = "Bye.",
	},
	answers = {
		{ "kick", kicks = { Position(32535, 32792, 6), Position(32536, 32778, 6) } },
		{ "sail", text = "Where do you want to go - {Thais}, {Darashia}, {Venore}, {Liberty Bay}, {Ankrahmun}, {Yalahar} or {Edron?}" },
		{ "passage", text = "Where do you want to go - {Thais}, {Darashia}, {Venore}, {Liberty Bay}, {Ankrahmun}, {Yalahar} or {Edron?}" },
		{ "job", text = "Im the captain of the Poodle, the proudest ship on all oceans." },
		{ "captain", text = "I am the captain of this ship." },
		{ "port hope", text = "That's where we are." },
		{ "name", text = "It's Charles." },
		{ "svargrond", text = "I'm sorry, but we don't serve the routes to the Ice Islands." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "shortcut") and player:getStorageValue(Storage.Quest.U11_80.TheSecretLibrary.SmallIslands.Questline) >= 1 then
		npcHandler:say({
			"This passage is shorter and costs less gold - but on the other hand it is also a bit riskier. On this route there are frequent tempests and the severe winds may blow a passenger over board. ...",
			"Few ship captains would sail this route. But if you want to take the risk, I can bring you to Thais, Edron, Liberty Bay or Yalahar for less gold than usual. Interested?",
		}, npc, creature)
		npcHandler:setTopic(playerId, 5)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 5 then
		npcHandler:say("Do you seek a shortcut passage to {Thais} for 100 gold, to {Edron} for 90 gold, to {Liberty Bay} for 20 gold or to {Yalahar} for 200 gold?", npc, creature)
		npcHandler:setTopic(playerId, 6)
	elseif npcHandler:getTopic(playerId) == 6 then
		local travelTo = shortcuts[message:lower()]
		if travelTo then
			if player:removeMoney(travelTo.price) then
				local r = math.random(1, #isles)
				local chance = math.random(1, 10)
				if chance <= 3 then
					player:teleportTo(travelTo.position)
				else
					player:teleportTo(isles[r].position)
					if isles[r].isMission and player:getStorageValue(Storage.Quest.U11_80.TheSecretLibrary.SmallIslands.Questline) < 2 then
						player:setStorageValue(Storage.Quest.U11_80.TheSecretLibrary.SmallIslands.Questline, 2)
					end
				end
				npcHandler:say("Set the sails and good luck to us!", npc, creature)
				player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
				return true
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
		end
	else
		local function addTravelKeyword(keyword, cost, destination, condition)
			if condition then
				keywordHandler:addKeyword({ keyword }, StdModule.say, { npcHandler = npcHandler, text = "I'm sorry but I don't sail there." }, condition)
			end
			local travelKeyword = keywordHandler:addKeyword({ keyword }, StdModule.say, { npcHandler = npcHandler, text = "Do you seek a passage to " .. keyword:titleCase() .. " for |TRAVELCOST|?", cost = cost, discount = "postman" })
			travelKeyword:addChildKeyword({ "yes" }, StdModule.travel, { npcHandler = npcHandler, premium = false, cost = cost, discount = "postman", destination = destination })
			travelKeyword:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, text = "We would like to serve you some time.", reset = true })
		end
		addTravelKeyword("edron", 150, Position(33173, 31764, 6))
		addTravelKeyword("venore", 160, Position(32954, 32022, 6))
		addTravelKeyword("yalahar", 260, Position(32816, 31272, 6), function(player)
			return player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.SearoutesAroundYalahar.PortHope) ~= 1 and player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.SearoutesAroundYalahar.TownsCounter) < 5
		end)
		addTravelKeyword("ankrahmun", 110, Position(33092, 32883, 6))
		addTravelKeyword("darashia", 180, Position(33289, 32480, 6))
		addTravelKeyword("thais", 160, Position(32310, 32210, 6))
		addTravelKeyword("liberty bay", 50, Position(32285, 32892, 6))
		addTravelKeyword("carlin", 120, Position(32387, 31820, 6))
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
