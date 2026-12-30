local items = {
	[VOCATION.BASE_ID.SORCERER] = 3074,
	[VOCATION.BASE_ID.DRUID] = 3066,
}

local npcHandler = npc("Topsy", {
	outfit = { look = 139, head = 78, body = 52, legs = 100, feet = 115 },
	says = { "Runes, wands, rods, health and mana potions! Have a look!" },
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
		farewell = "Good bye, |PLAYERNAME|. Do come again!",
		walkaway = "Good bye, |PLAYERNAME|. Do come again!",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "animate dead rune", text = "Sorry, but runes of this type can't be purchased here." },
		{ "how are you", text = "I'm just wonderful - thank you for asking." },
		{ "excalibug", text = "If you want to find out about excalibug you should ask the more sinister characters in Thais, not a respectable woman like myself!" },
		{ "rebellion", text = "There is talk of a rebellion in Venore to gain independence from the Oppressor... I mean, King - of Thais. It can only help business." },
		{ "benjamin", text = "Bless him, he stood, he fought, and then left his sanity on the battlefield." },
		{ "eclesius", text = "I heard that he left the city because he couldn't bear the shame of being rejected as courtmage. But that's just a gossip." },
		{ "dungeon", text = "Dungeons - dank cold places if you ask me. They lead to rusty armor, severe colds and death ... on the other hand you use a lot of runes there ... so just think about the treasures you'll surely find there." },
		{ "monster", text = "Better buy and charge a lot of runes before facing any monster." },
		{ "quentin", text = "I can't tell much about that old monk." },
		{ "chester", text = "I've never seen him at all. I only heard he's kind of the townsguards' chief or some such." },
		{ "venore", text = "A marvellous city! Modern! Prosperous! Thais could learn a thing or two from Venore." },
		{ "carlin", text = "I went there on holiday once. Just goes to show that women are much better at running a place than men. King Tibianus could learn a thing or two from Queen Eloise." },
		{ "spells", text = "You never know when you run out of mana. All the more reason to buy some good runes or potions." },
		{ "partos", text = "I heard he was a thief. Good thing he was caught." },
		{ "gossip", text = "I'm all ears." },
		{ "rumour", text = "I'm all ears." },
		{ "gregor", text = "Ah, Knights ... can't expect much from those guys." },
		{ "marvik", text = "Who knows what the old man is up to in his hideout when no one is watching?" },
		{ "muriel", text = "You should ask this guy Oswald about him ... or other pointless rumors." },
		{ "sewer", text = "The Thais sewerage system is a model of modern rat breeding and for some reason is very popular with young adventurers such as yourself." },
		{ "gamon", text = "I think he is a spy ... so I smile at him the whole day. He won't get anything out of me!" },
		{ "magic", text = "Magic will only protect you - a rune and some magic potions." },
		{ "power", text = "There is a power struggle between Venore and Thais." },
		{ "elane", text = "Some call her the preying mantis - apparently she has killed over a dozen husbands already." },
		{ "fluid", text = "Sorry, we removed the old life and mana fluids from our assortment. However, we offer health, spirit and mana potions in up to four sizes, just ask me for a trade." },
		{ "gamel", text = "He hung around with that Partos a lot. I wouldn't be surprised if he's a thief too. He is not allowed to enter our markethall." },
		{ "lugri", text = "I only heard rumours about him - isn't he a hermit somewhere in the north?" },
		{ "boss", text = "I had one once. He should have bought better armor. Actually - he's upstairs." },
		{ "king", text = "<mutters> Here we go again ... Hail to King Tibianus! ... Don't make me do that again!" },
		{ "time", text = "Time waits for no one! Not even you, sweetheart, so please do hurry up." },
		{ "name", text = "My name is Topsy." },
		{ "bozo", text = "He wanted to be the court jester but got upset when people laughed at him." },
		{ "gorn", text = "Ah yes ... Gorn ... the used-cart salesman of scrolls." },
		{ "god", text = "Gods - if we didn't have them, we would have invented them." },
		{ "new", text = "I'm all ears." },
		{ "sam", text = "Ah, such a sweetie. A simple man, with simple tastes and a simple mind." },
		{ "job", text = "I sell runes as well as spirit, health and mana potions - your best friends in any dungeon!" },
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
	"Hello, dear |PLAYERNAME|. How can I help you? \z
	If you need magical equipment such as {runes} or {wands}, just ask me for a {trade}."
)
