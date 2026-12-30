local BloodBrothers = Storage.Quest.U8_4.BloodBrothers

local cellar = include("quests/armenius")

local npcHandler = npc("Armenius", {
	outfit = { look = 132, head = 114, body = 78, legs = 113, feet = 115 },
	shop = {
		{ "bread", buy = 4 },
		{ "cheese", buy = 6 },
		{ "egg", buy = 2 },
		{ "ham", buy = 8 },
		{ "meat", buy = 5 },
		{ "mug of beer", id = 2880, buy = 3, count = 3 },
		{ "mug of rum", id = 2880, buy = 10, count = 13 },
		{ "mug of wine", id = 2880, buy = 4, count = 2 },
		{ "tomato", buy = 3 },
	},
	messages = {
		greet = "Ah, an adventurer. Be greeted and have a seat. How may I {serve} you?",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()
	if message == "cookie" then
		if player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Mission02) == 1 and player:getItemCount(8199) > 0 and player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Cookies.Armenius) < 0 then
			npcHandler:say("What kind of strange offer is this? You're actually offering me a cookie?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("It'd be better for you to leave now.", npc, creature)
		end
	elseif message == "yes" then
		if npcHandler:getTopic(playerId) == 1 and player:removeItem(8199, 1) then -- garlic cookie
			npcHandler:say("Errrkss - coughcough - what the - heck did you put in there? Get out of my sight!", npc, creature)
			player:setStorageValue(Storage.Quest.U8_4.BloodBrothers.Cookies.Armenius, 1)
			npcHandler:setTopic(playerId, 0)
		end
	elseif message:lower() == "alori mort" and player:getStorageValue(Storage.Quest.U8_4.BloodBrothers.Mission03) == 1 then
		player:setStorageValue(Storage.Quest.U8_4.BloodBrothers.Mission03, 2)
		if cellar.fetch(player:own()) then
			return
		elseif math.random(2) == 1 then
			npcHandler:say("Oh, the nerve. Sod off.", npc, creature)
		else
			npcHandler:setMessage(MESSAGE_WALKAWAY, "Oh, the nerve. Go to the rats which raised you.")
			player:teleportTo(Position(32759, 31241, 9))
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		end
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
