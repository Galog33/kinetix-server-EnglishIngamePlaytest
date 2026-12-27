local function creatureSayCallback(npc, creature, type, message) end

local npcHandler = npc("Quandons Ghost", {
	outfit = { look = 128, head = 85, body = 9, legs = 85, feet = 9 },
})

local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission15) == 3 and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission16) < 1 then
		npcHandler:setMessage(MESSAGE_GREET, {
			"He murdered me. I shouldn't have trusted him! The money! All that money blinded me! To the east I brought his stuff. In night and darkness, covered by some kind of magic of his. The minotaurs did not bother us, like he promised. ...",
			"His ... his true name is Shargon and he is a priest of some kind. He belongs to a powerful secret society and is looking for something on their behalves. ...",
			"We brought his stuff to a hideout, I'll mark it on your map! The things that I've seen there! Horrible, horrible things! I fled, but he found me, killed me. He murdered me!",
		})
		player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission16, 1)
	else
		npcHandler:setMessage(MESSAGE_GREET, "Hi!")
	end

	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
