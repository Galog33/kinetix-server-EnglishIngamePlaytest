local TOKEN, PRESENT_BAG = 6526, 6496

-- What the tokens are worth: name, item and price.
local prizes = {
	{ "gingerbreadman", 6500, 1 },
	{ "christmas cookie tray", 20310, 1 },
	{ "gingerbread recipe", 6522, 10 },
	{ "jewel case", 6104, 25 },
	{ "santa hat", 6531, 50 },
	{ "santa backpack", 10346, 75 },
	{ "snow flake tapestry", 20315, 75 },
	{ "santa doll", 6511, 100 },
	{ "snowman doll", 10339, 150 },
	{ "snow globe", 20311, 150 },
	{ "frazzlemaw santa", 20308, 250 },
	{ "leaf golem santa", 20309, 250 },
	{ "santa music box", 20313, 250 },
	{ "maxxen santa", 21952, 250 },
	{ "ferumbras' teddy santa", 22879, 250 },
	{ "nightmare beast santa", 29947, 250 },
	{ "orclops santa", 24394, 250 },
	{ "raccoon santa", 35692, 250 },
	{ "santa fox", 27591, 250 },
	{ "santa leech", 32746, 250 },
	{ "santa ahau", 42175, 250 },
	{ "draccoon santa", 44755, 250 },
	{ "arbaziloth santa", 50124, 250 },
	{ "ancient bonelord santa", 52725, 250 },
	{ "greed king santa", 55891, 250 },
	{ "santa teddy", 10338, 500 },
}

local by_name, names = {}, {}
for index, prize in ipairs(prizes) do
	by_name[prize[1]] = prize
	names[index] = "{" .. prize[1] .. "}"
end
names[#names + 1] = "{present bag}"

-- What each player was asked about: a prize, or nothing for the bags.
local asked = {}

local function onReleaseFocus(npc, creature)
	asked[creature:getId()] = nil
end

local npcHandler = npc("Ruprecht", {
	job = "trader",
	outfit = { look = 153, head = 59, body = 115, legs = 115, feet = 38, addons = 3 },
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "sleigh", text = "Oh, the sleigh is magical, of course. It was made by some djinn that owed good old Santa a favour." },
		{ "stolen", text = "The goblins of clan Grynch have made it a habit to steal presents in the cities and even from Santa's sleigh. If you should find any, please return them to me and I will reward you with a token. You can collect tokens and trade them for a nice gift." },
		{ "goblin", text = "The goblins of clan Grynch are a constant nuisance. They steal everything that is not nailed to the ground, and if possible even that. ... They do not shrink away from stealing presents from little children. If you should manage to get your hands on the stolen presents Santa will gladly return them to their rightful owners." },
		{ "grynch", text = "The goblins of clan Grynch are a constant nuisance. They steal everything that is not nailed to the ground, and if possible even that. ... They do not shrink away from stealing presents from little children. If you should manage to get your hands on the stolen presents Santa will gladly return them to their rightful owners." },
		{ "christmas bakery", text = "The entrance to the bakery is right behind my hut." },
		{ "deer", text = "They are no ordinary deer, but a rare magical breed. They are fun and nice, you know. The ugly thing about them is that they prefer a stew made of old, worn boots of haste. Guess that keeps them fast and flying. But what a foul stench!!" },
		{ "token", text = "If you have any tokens you'd like to turn in, just tell me to turn in the tokens. ... For 1 token you will get a gingerbread man or christmas cookie tray. For 10 tokens I will give you a recipe so you can make your own gingerbread men in the christmas bakery. ... For 25 tokens I will give you a jewel box, while you can trade 50 tokens for a hat, just like the one Santa has. ... 75 tokens are enough for a fluffy santa backpack or a snowflake tapestry, and for 100 tokens you will get a santa doll. I trade 150 tokens for a snowman doll or a snow globe. ... 250 tokens are enough for a frazzlemaw santa, a leaf golem santa, a maxxen santa, a ferumbras' teddy santa, an orclops santa, a santa music box, a santa fox, a nightmare beast santa ... a santa leech, a raccoon santa and finally 500 tokens for a santa teddy." },
	},
})

-- Gives before it takes, so that nothing is lost without room for it.
local function swap(player, taken, count, given)
	if player:getItemCount(taken) < count then
		return false
	end
	return player:addItem(given, 1, false) ~= nil and player:removeItem(taken, count), true
end

local function answer(player, prize)
	local done, had
	if prize then
		done, had = swap(player, TOKEN, prize[3], prize[2])
	else
		done, had = swap(player, PRESENT_BAG, 1, TOKEN)
	end
	if done then
		return prize and ("Thank you, here is your %s."):format(prize[1]) or "Thank you, here is your 1 christmas token."
	elseif had then
		return "You have no room for it. Come back when you do!"
	end
	return prize and "You don't have enough of tokens." or "You don't have a present bag."
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local id = player:getId()
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local name = message:lower():match("^%s*(.-)%s*$")
	local prize = by_name[name]
	if MsgContains(message, "offers") then
		npcHandler:say("I have these offers: " .. table.concat(names, ", ") .. ".", npc, creature)
	elseif prize then
		npcHandler:say(("So you want to exchange %d christmas tokens for a %s?"):format(prize[3], prize[1]), npc, creature)
		asked[id] = prize
		npcHandler:setTopic(id, 1)
	elseif MsgContains(message, "present bag") then
		npcHandler:say("So you want to exchange a present bag for 1 christmas token?", npc, creature)
		asked[id] = nil
		npcHandler:setTopic(id, 1)
	elseif npcHandler:getTopic(id) == 1 and MsgContains(message, "yes") then
		npcHandler:setTopic(id, 0)
		npcHandler:say(answer(player, asked[id]), npc, creature)
	elseif npcHandler:getTopic(id) == 1 and MsgContains(message, "no") then
		npcHandler:setTopic(id, 0)
		npcHandler:say("Come back when you are ready to trade some tokens!", npc, creature)
	end

	if MsgContains(message, "santa claus") then
		npcHandler:say({
			"Well, he does not really like it if someone tells his story ... but I do! A long, long time ago Santa was nothing but a greedy little dwarf. A real miser, I tell ya ...",
			"He was greedy even by dwarven standards. He would never share anything or give away the cheapest thing in his possession ...",
			"One day a woman came to his house and asked him for a cup of water ...",
			"Of course he refused. He even mocked her for being so naive. But what he did not know was that this woman was some kind of mighty faery or perhaps a goddess in disguise ...",
			"Be it as it may, the woman cursed old Santa, forcing him to share his fortune with everyone he met ...",
			"Santa was horrified. Of course, he could not bear the thought of sharing anything at all. So he went into hiding ...",
			"He hid in the most remote places in the world, but time and again someone found him out, and the curse made him share his wealth ...",
			"And know something? Old Santa actually came to like it! He saw the joy his presents brought, and this opened his old stony heart ...",
			"And he learned that this way his fortune gave him more joy and pleasure than it ever did when he locked it away. ...",
			"Over the years he turned it into a game. He hid somewhere to reward those who found him ...",
			"But once every year, on a very special day which happens to be his curse's anniversary, he goes out and brings presents to the people, and especially to the children ...",
			"Well, that is his story ... Nah, that's not a tear in my eye. It's just the wind, you know.",
		}, npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, onReleaseFocus)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
