-- ID, Count, Price
local eventShopItems = {
	["small stamina refill"] = { 22473, 1, 100 },
	["zaoan chess box"] = { 18339, 1, 100 },
	["pannier backpack"] = { 19159, 1, 70 },
	["green light"] = { 21217, 1, 70 },
	["blood herb"] = { 3734, 3, 10 },
	["draken doll"] = { 12044, 1, 70 },
	["bear doll"] = { 3001, 1, 70 },
}

local npcHandler = npc("Jeronimo", {
	health = 150,
	job = "trader",
	outfit = { look = 132, head = 57, body = 59, legs = 3, feet = 1, addons = 3 },
	says = { "Change your Bar of Gold's for Items here!" },
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	message = string.lower(message)
	if message == "event shop" then
		npcHandler:say("In our website enter in {Events} => {Events Shop}.", npc, creature)
	end

	if eventShopItems[message] then
		npcHandler:setTopic(playerId, 0)
		local itemId, itemCount, itemPrice = eventShopItems[message][1], eventShopItems[message][2], eventShopItems[message][3]
		if player:getItemCount(14112) > 0 then
			npcHandler:say("You want buy {" .. message .. "} for " .. itemPrice .. "x?", npc, creature)
			npcHandler:setTopic(message)
		else
			npcHandler:say("You don't have " .. itemPrice .. " {Bar of Gold(s)}!", npc, creature)
			return true
		end
	end

	if eventShopItems[npcHandler:getTopic(playerId)] then
		local itemId, itemCount, itemPrice = eventShopItems[npcHandler:getTopic(playerId)][1], eventShopItems[npcHandler:getTopic(playerId)][2], eventShopItems[npcHandler:getTopic(playerId)][3]
		if message == "no" then
			npcHandler:say("So... what you want?", npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif message == "yes" then
			if player:getItemCount(14112) >= itemPrice then
				npcHandler:say("You bought {" .. npcHandler:getTopic(playerId) .. "} " .. itemCount .. "x for " .. itemPrice .. " {Bar of Gold(s)}!", npc, creature)
				player:removeItem(14112, itemPrice)
				player:addItem(itemId, itemCount)
			else
				npcHandler:say("You don't have enough bar's.", npc, creature)
				return true
			end
		end
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
