local npcHandler, _, npcType = npc("An Old Dragonlord", {
	job = "trader",
	outfit = { look = 39 },
	says = { "AHHHH THE PAIN OF AGESSS! THE PAIN!" },
})

npcType.onSay = function(npc, creature, type, message)
	if not (MsgContains(message, "hi") or MsgContains(message, "hello")) then
		npcHandler:say("LEAVE THE DRAGONS' CEMETERY AT ONCE!", npc, creature)
	end
	npcHandler:onSay(npc, creature, type, message)
end

local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U5_0.Dragonfetish) == 1 then
		npcHandler:say("LEAVE THE DRAGONS' CEMETERY AT ONCE!", npc, creature)
		return false
	end

	if not player:removeItem(3723, 1) then
		npcHandler:say("AHHHH THE PAIN OF AGESSS! I NEED MUSSSSHRROOOMSSS TO EASSSE MY PAIN! BRRRING ME MUSHRRROOOMSSS!", npc, creature)
		return false
	end

	player:setStorageValue(Storage.Quest.U5_0.Dragonfetish, 1)
	player:addItem(3206, 1)
	npcHandler:say("AHHH MUSHRRROOOMSSS! NOW MY PAIN WILL BE EASSSED FOR A WHILE! TAKE THISS AND LEAVE THE DRAGONSSS' CEMETERY AT ONCE!", npc, creature)
	return false
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
