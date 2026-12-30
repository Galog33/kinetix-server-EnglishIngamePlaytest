local items = {
	[VOCATION.BASE_ID.SORCERER] = 3074,
	[VOCATION.BASE_ID.DRUID] = 3066,
}

local npcHandler = npc("Alexander", {
	outfit = { look = 130, head = 96, body = 71, legs = 63, feet = 97 },
	says = { "Selling all sorts of magic equipment. Come and have a look" },
	shop = {
		["exercise weapons"] = {
			{ "durable exercise rod", buy = 1562500, count = 1800 },
			{ "durable exercise wand", buy = 1562500, count = 1800 },
			{ "exercise rod", buy = 434028, count = 500 },
			{ "exercise wand", buy = 434028, count = 500 },
			{ "lasting exercise rod", buy = 12500000, count = 14400 },
			{ "lasting exercise wand", buy = 12500000, count = 14400 },
		},
		["creature products"] = {
			{ "crystal ball", buy = 530, sell = 190 },
			{ "life crystal", sell = 85 },
			{ "mind stone", sell = 170 },
		},
		shields = {
			{ "spellbook of enlightenment", sell = 4000 },
			{ "spellbook of warding", sell = 8000 },
			{ "spellbook of mind control", sell = 13000 },
			{ "spellbook of lost souls", sell = 19000 },
		},
		others = {
			{ "spellwand", sell = 299 },
		},
		runes = {
			{ "animate dead rune", buy = 375 },
			{ "blank rune", buy = 10 },
			{ "desintegrate rune", id = 3197, buy = 26 },
			{ "energy bomb rune", buy = 203 },
			{ "fireball rune", buy = 30 },
			{ "holy missile rune", buy = 16 },
			{ "icicle rune", buy = 30 },
			{ "magic wall rune", buy = 116 },
			{ "paralyse rune", buy = 700 },
			{ "poison bomb rune", buy = 85 },
			{ "soulfire rune", buy = 46 },
			{ "stone shower rune", buy = 41 },
			{ "thunderstorm rune", buy = 52 },
			{ "wild growth rune", buy = 160 },
		},
		wands = {
			{ "chiller", id = 21350, buy = 250 },
			{ "hailstorm rod", buy = 15000 },
			{ "life ring", id = 3052, buy = 900 },
			{ "moonlight rod", buy = 1000 },
			{ "necrotic rod", buy = 5000 },
			{ "northwind rod", buy = 7500 },
			{ "scorcher", id = 21348, buy = 250 },
			{ "snakebite rod", buy = 500 },
			{ "springsprout rod", buy = 18000 },
			{ "terra rod", buy = 10000 },
			{ "underworld rod", buy = 22000 },
			{ "wand of cosmic energy", buy = 10000 },
			{ "wand of decay", buy = 5000 },
			{ "wand of draconia", buy = 7500 },
			{ "wand of dragonbreath", buy = 1000 },
			{ "wand of inferno", buy = 15000 },
			{ "wand of starstorm", buy = 18000 },
			{ "wand of voodoo", buy = 22000 },
			{ "wand of vortex", buy = 500 },
		},
	},
	messages = {
		greet = "Hi there |PLAYERNAME|, and welcome to the {magic} store.",
		farewell = "See you, |PLAYERNAME|.",
		walkaway = "See you, |PLAYERNAME|.",
	},
	answers = {
		{ "magic", text = "I'm selling runes, life rings, wands, rods and crystal balls. I also buy powerful spellbooks. If you like to see my offers, ask me for a {trade}." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local itemId = items[player:getVocation():getBaseId()]
	if MsgContains(message, "first rod") or MsgContains(message, "first wand") then
		if player:isMage() then
			if player:getStorageValue(Storage.FirstMageWeapon) == -1 then
				npcHandler:say("So you ask me for a {" .. ItemType(itemId):getName() .. "} to begin your adventure?", npc, creature)
				npcHandler:setTopic(playerId, 1)
			else
				npcHandler:say("What? I have already gave you one {" .. ItemType(itemId):getName() .. "}!", npc, creature)
			end
		else
			npcHandler:say("Sorry, you aren't a druid either a sorcerer.", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			player:addItem(itemId, 1)
			npcHandler:say("Here you are young adept, take care yourself.", npc, creature)
			player:setStorageValue(Storage.FirstMageWeapon, 1)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Ok then.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
