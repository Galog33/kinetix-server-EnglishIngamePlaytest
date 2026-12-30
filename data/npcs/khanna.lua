local items = {
	[VOCATION.BASE_ID.SORCERER] = 3074,
	[VOCATION.BASE_ID.DRUID] = 3066,
}

local npcHandler = npc("Khanna", {
	outfit = { look = 138, head = 59, body = 70, legs = 93, feet = 76 },
	still = true,
	says = {
		"If you need runes, this is the market stall for you!",
		"I'm selling magic equipment. Come and have a look.",
	},
	shop = {
		runes = {
			{ "animate dead rune", buy = 375 },
			{ "avalanche rune", buy = 64 },
			{ "blank rune", buy = 20 },
			{ "chameleon rune", buy = 210 },
			{ "convince creature rune", buy = 80 },
			{ "cure poison rune", buy = 65 },
			{ "destroy field rune", buy = 15 },
			{ "desintegrate rune", id = 3197, buy = 26 },
			{ "energy field rune", buy = 38 },
			{ "energy wall rune", buy = 85 },
			{ "energy bomb rune", buy = 203 },
			{ "explosion rune", buy = 31 },
			{ "fire bomb rune", buy = 147 },
			{ "fire field rune", buy = 28 },
			{ "fire wall rune", buy = 61 },
			{ "fireball rune", buy = 30 },
			{ "great fireball rune", buy = 64 },
			{ "heavy magic missile rune", buy = 12 },
			{ "holy missile rune", buy = 16 },
			{ "icicle rune", buy = 30 },
			{ "intense healing rune", buy = 95 },
			{ "light magic missile rune", buy = 4 },
			{ "magic wall rune", buy = 116 },
			{ "paralyse rune", buy = 700 },
			{ "poison bomb rune", buy = 85 },
			{ "poison field rune", buy = 21 },
			{ "poison wall rune", buy = 52 },
			{ "soulfire rune", buy = 46 },
			{ "stalagmite rune", buy = 12 },
			{ "stone shower rune", buy = 41 },
			{ "sudden death rune", buy = 162 },
			{ "thunderstorm rune", buy = 52 },
			{ "ultimate healing rune", buy = 175 },
			{ "wild growth rune", buy = 160 },
		},
		wands = {
			{ "chiller", id = 21350, buy = 250 },
			{ "hailstorm rod", buy = 15000 },
			{ "life ring", id = 3052, buy = 1000 },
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
		["exercise weapons"] = {
			{ "durable exercise rod", buy = 1562500, count = 1800 },
			{ "durable exercise wand", buy = 1562500, count = 1800 },
			{ "exercise rod", buy = 434028, count = 500 },
			{ "exercise wand", buy = 434028, count = 500 },
			{ "lasting exercise rod", buy = 12500000, count = 14400 },
			{ "lasting exercise wand", buy = 12500000, count = 14400 },
		},
		["creature products"] = {
			{ "bashmu fang", sell = 600 },
			{ "bashmu feather", sell = 350 },
			{ "bashmu tongue", sell = 400 },
			{ "blue goanna scale", sell = 230 },
			{ "crystal ball", buy = 650 },
			{ "fafnar symbol", id = 31443, sell = 950 },
			{ "girtablilu warrior carapace", sell = 520 },
			{ "goanna claw", sell = 260 },
			{ "goanna meat", sell = 190 },
			{ "lamassu hoof", sell = 330 },
			{ "lamassu horn", sell = 240 },
			{ "life crystal", sell = 75 },
			{ "lizard heart", sell = 530 },
			{ "manticore ear", sell = 310 },
			{ "manticore tail", sell = 220 },
			{ "mind stone", sell = 150 },
			{ "old girtablilu carapace", sell = 570 },
			{ "red goanna scale", sell = 270 },
			{ "scorpion charm", sell = 620 },
			{ "sphinx feather", sell = 470 },
			{ "sphinx tiara", sell = 360 },
		},
		shields = {
			{ "spellbook of enlightenment", sell = 3500 },
			{ "spellbook of lost souls", sell = 17500 },
			{ "spellbook of mind control", sell = 12000 },
			{ "spellbook of warding", sell = 7500 },
		},
		others = {
			{ "spellwand", sell = 299 },
		},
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
