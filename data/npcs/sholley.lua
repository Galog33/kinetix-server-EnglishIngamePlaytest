local rathleton = include("quests/rathleton")

local npcHandler = npc("Sholley", {
	outfit = { look = 140, head = 79, body = 86, legs = 12, feet = 92, addons = 1 },
	messages = {
		greet = "Hi!",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if MsgContains(message, "friend") then
		if player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission12) == 1 and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission13) < 1 and rathleton.cast(player:own()) >= rathleton.ranks[1].votes then
			npcHandler:say({
				"So you have proven yourself a true friend of our city. It's hard to believe but I think your words only give substance to suspicions my heart had harboured since quite a while. ...",
				"So Harsin is probably not the person he appeared to be. Actually I haven't heard from him for quite a while. He was resident in the local bed and breakfast hotel. You should be able to find him there or at least to learn about his whereabouts.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission13, 1)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "quandon") then
		if player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission14) == 2 and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission15) < 1 then
			npcHandler:say({
				"A transporter dead? This is more then alarming. It seems Harsin is up to something and whatever it is, it's nothing good at all. But not all is lost. A local medium, Barnabas, has truly the gift to speak to the dead. ...",
				"I'll mark his home on your map. He should be able to get the information you need to locate Harsin.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission15, 1)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say("Already clicked the body on the house Roswitha ?", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
