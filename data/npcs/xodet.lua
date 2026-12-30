local items = {
	[VOCATION.BASE_ID.SORCERER] = 3074,
	[VOCATION.BASE_ID.DRUID] = 3066,
}

local npcHandler = npc("Xodet", {
	outfit = { look = 130, head = 19, body = 86, legs = 87, feet = 95 },
	shop = {
		potions = {
			{ "empty potion flask", sell = 5 },
			{ "empty potion flask", id = 284, sell = 5 },
			{ "empty potion flask", id = 285, sell = 5 },
			{ "great health potion", buy = 225 },
			{ "great mana potion", buy = 158 },
			{ "superior mana potion", buy = 254 },
			{ "great spirit potion", buy = 254 },
			{ "health potion", buy = 50 },
			{ "mana potion", buy = 56 },
			{ "strong health potion", buy = 115 },
			{ "strong mana potion", buy = 108 },
			{ "ultimate health potion", buy = 379 },
			{ "vial", sell = 5 },
		},
		runes = {
			{ "avalanche rune", buy = 64 },
			{ "blank rune", buy = 10 },
			{ "chameleon rune", buy = 210 },
			{ "convince creature rune", buy = 80 },
			{ "cure poison rune", buy = 65 },
			{ "destroy field rune", buy = 15 },
			{ "energy field rune", buy = 38 },
			{ "energy wall rune", buy = 85 },
			{ "explosion rune", buy = 31 },
			{ "fire bomb rune", buy = 147 },
			{ "fire field rune", buy = 28 },
			{ "fire wall rune", buy = 61 },
			{ "great fireball rune", buy = 64 },
			{ "heavy magic missile rune", buy = 12 },
			{ "intense healing rune", buy = 95 },
			{ "light magic missile rune", buy = 4 },
			{ "poison field rune", buy = 21 },
			{ "poison wall rune", buy = 52 },
			{ "stalagmite rune", buy = 12 },
			{ "sudden death rune", buy = 162 },
			{ "ultimate healing rune", buy = 175 },
		},
		wands = {
			{ "chiller", id = 21350, buy = 250 },
			{ "moonlight rod", buy = 1000 },
			{ "necrotic rod", buy = 5000 },
			{ "scorcher", id = 21348, buy = 250 },
			{ "snakebite rod", buy = 500 },
			{ "terra rod", buy = 10000 },
			{ "wand of cosmic energy", buy = 10000 },
			{ "wand of decay", buy = 5000 },
			{ "wand of dragonbreath", buy = 1000 },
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
		others = {
			{ "spellwand", sell = 299 },
		},
		shields = {
			{ "spellbook", buy = 150 },
			{ "spellbook of the novice", buy = 75 },
		},
	},
	messages = {
		farewell = "Good bye and come again.",
		walkaway = "Good bye and come again.",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "disintegrate rune", text = "Sorry, but runes of this type can't be purchased here." },
		{ "life fluid", text = "Sorry, we removed the old life and mana fluids from our assortment. However, we offer health, spirit and mana potions in up to four sizes, just ask me for a trade." },
		{ "mana fluid", text = "Sorry, we removed the old life and mana fluids from our assortment. However, we offer health, spirit and mana potions in up to four sizes, just ask me for a trade." },
		{ "eclesius", text = "Eclesius is a good old friend of mine." },
		{ "sorcerer", text = "There is a sorcerer guild in Thais. Just go to the south west of the town, it is easy to find." },
		{ "name", text = "I'm Xodet, the owner of this shop." },
		{ "job", text = "I'm a sorcerer and trade all kinds of magic items." },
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

npcHandler:setMessage(
	MESSAGE_GREET,
	"Oh, please come in, |PLAYERNAME| \z
	If you need magical equipment such as {runes} or {wands}, just ask me for a {trade}."
)
