local spike = include("quests/spike")
local talkState = {}

-- What each part costs in fame, and the rest by the word that asks for it.
local FAME = 100
local parts = {
	basic = { name = "basic outfit", price = 1000, level = 25 },
	first = { name = "first addon", price = 2000, level = 50, addon = 1 },
	second = { name = "second addon", price = 3000, level = 80, addon = 2 },
}
local speech = {
	"I'm the operating commander of the Spike, the latest great accomplishment of the gnomish race.",
	"The Spike is a crystal structure, created by our greatest crystal experts. It has grown from a crystal the size of my fist to the structure you see here and now.",
	"Of course this did not happen from one day to the other. It's the fruit of the work of several gnomish generations. Its purpose has changed in the course of time.",
	"At first it was conceived as a fast growing resource node. Then it was planned to become the prototype of a new type of high security base.",
	"Now it has become a military base and a weapon. With our foes occupied elsewhere, we can prepare our strike into the depths of the earth.",
	"This crystal can withstand extreme pressure and temperature, and it's growing deeper and deeper even as we speak.",
	"The times of the fastest growth have come to an end, however, and we have to slow down in order not to risk the structural integrity of the Spike. But we are on our way and have to do everything possible to defend the Spike.",
}

local npcHandler = npc("Gnommander", {
	job = "trader",
	outfit = { look = 493, head = 59, body = 57, legs = 39, feet = 38 },
	messages = {
		greet = "Hi there! Welcome to the spike.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if MsgContains(message, "commander") then
		return npcHandler:say("I'm responsible for the security and reward heroes to our cause. If you are looking for missions, talk to Gnomilly, Gnombold and Gnomagery.", npc, creature)
	end

	if MsgContains(message, "reward") then
		return npcHandler:say("I can sell special outfit parts. If your fame is high enough, you might be {worthy} of such a reward.", npc, creature)
	end

	if MsgContains(message, "spike") then
		return npcHandler:say(speech, npc, creature)
	end

	if MsgContains(message, "worthy") then
		if spike.fame(player:own()) < FAME then
			return npcHandler:say("You are not worthy of a special reward yet.", npc, creature)
		end

		talkState[playerId] = "worthy"
		return npcHandler:say("You can acquire the {basic} outfit for 1000 Gold, the {first} addon for 2000 gold and the {second} addon for 3000 gold. Which do you want to buy?", npc, creature)
	end

	local chosen = talkState[playerId]
	talkState[playerId] = nil
	local outfit = player:getSex() == 0 and 575 or 574
	if chosen == "worthy" then
		for word, part in pairs(parts) do
			if MsgContains(message, word) then
				if creature:getLevel() < part.level then
					return npcHandler:say("You do not have enough level yet.", npc, creature)
				elseif part.addon and not player:hasOutfit(outfit) then
					return npcHandler:say("You do not have the Cave Explorer outfit.", npc, creature)
				elseif player:hasOutfit(outfit, part.addon or 0) then
					return npcHandler:say("You already have that " .. (part.addon and "addon" or "outfit") .. ".", npc, creature)
				end
				talkState[playerId] = word
				return npcHandler:say(("Do you want to buy the %s for %d Gold?"):format(part.name, part.price), npc, creature)
			end
		end
	elseif parts[chosen] and MsgContains(message, "yes") then
		local part = parts[chosen]
		if spike.fame(player:own()) < FAME then
			return npcHandler:say("You are not worthy of a special reward yet.", npc, creature)
		elseif not player:removeMoney(part.price) then
			return npcHandler:say("You do not have that money.", npc, creature)
		end
		spike.spend(player:own(), FAME)
		if part.addon then
			player:addOutfitAddon(outfit, part.addon)
		else
			player:addOutfit(outfit)
		end
		return npcHandler:say("Here it is.", npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
