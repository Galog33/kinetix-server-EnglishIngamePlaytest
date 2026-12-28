local bigfoots, errands = include("quests/bigfoots"), include("quests/errands")

-- What tokens buy: the word for it, the type, what it is called and the price.
local MINOR, MAJOR = { kind = bigfoots.MINOR_TOKEN, called = "minor" }, { kind = bigfoots.MAJOR_TOKEN, called = "major" }
local GOODS = {
	{ "supply", 15698, "a gnomish supply package", 2, MINOR },
	{ "muck", 16101, "a muck remover", 8, MINOR },
	{ "mission", 16242, "a red teleport crystal", 10, MINOR },
	{ "lamp", 16094, "a crystal lamp", 15, MINOR },
	{ "backpack", 16099, "a mushroom backpack", 15, MINOR },
	{ "addition to the soil", 16253, "a voucher for an addition to the soil guardian outfit", 70, MINOR },
	{ "addition to the crystal", 16256, "a voucher for an addition to the crystal warlord armor outfit", 70, MINOR },
	{ "gill gugel", 16104, "a gill gugel", 10, MAJOR },
	{ "gill coat", 16105, "a gill coat", 10, MAJOR },
	{ "gill legs", 16106, "gill legs", 10, MAJOR },
	{ "spellbook", 16107, "a spellbook of vigilance", 10, MAJOR },
	{ "prismatic helmet", 16109, "a prismatic helmet", 10, MAJOR },
	{ "prismatic armor", 16110, "a prismatic armor", 10, MAJOR },
	{ "prismatic legs", 16111, "prismatic legs", 10, MAJOR },
	{ "prismatic boots", 16112, "prismatic boots", 10, MAJOR },
	{ "prismatic shield", 16116, "a prismatic shield", 10, MAJOR },
	{ "basic soil", 16252, "a voucher for a basic soil guardian outfit", 20, MAJOR },
	{ "basic crystal", 16255, "a voucher for a basic crystal warlord outfit", 20, MAJOR },
	{ "iron loadstone", 16153, "an iron loadstone", 20, MAJOR },
	{ "glow wine", 16154, "a glow wine", 20, MAJOR },
}

-- The three pieces of each statue and the whole of it.
local STATUES = {
	{ "deathstrike", { 16233, 16234, 16235 }, 16236 },
	{ "gnomevil", { 16237, 16238, 16239 }, 16240 },
	{ "abyssador", { 16229, 16230, 16231 }, 16232 },
}

local RENOWN = 5 -- for a minor token
local MOST_TOKENS = 100000 -- at once

local function sells(good)
	local word, kind, called, price, token = unpack(good)
	return {
		word,
		text = ("Do you want to trade %s for %d %s tokens?"):format(called, price, token.called),
		answers = errands.deal({
			takes = { { token.kind, price } },
			gives = { { kind, 1 } },
			missing = ("Sorry, you don't have enough %s tokens with you."):format(token.called),
			thanks = ("Here, have %s."):format(called),
			refuses = "As you like.",
		}),
	}
end

-- ASSUMED(15.40): what she says of statues; it is only known that she puts
-- them together.
local function assembles(statue)
	local name, pieces, whole = unpack(statue)
	local takes = {}
	for _, piece in ipairs(pieces) do
		takes[#takes + 1] = { piece, 1 }
	end
	return {
		name,
		text = ("Do you want me to put a statue of %s together? I will need all three pieces of it."):format(name:gsub("^%l", string.upper)),
		answers = errands.deal({
			takes = takes,
			gives = { { whole, 1 } },
			missing = "You do not have all three pieces with you.",
			thanks = "Let me see ... this goes here and that goes there. Done!",
			refuses = "As you like.",
		}),
	}
end

local offers = {} -- by player, how many tokens they want to give away

local function is_member(player)
	return bigfoots.is_member(player:own())
end

local function can_give(player)
	return player:own():carries(bigfoots.MINOR_TOKEN) >= offers[player:getId()]
end

local gives_tokens = {
	"%d+",
	when = function(player, found)
		local amount = tonumber(found[1])
		if amount and amount >= 1 and amount <= MOST_TOKENS then
			offers[player:getId()] = amount
			return true
		end
	end,
	text = function(player)
		local amount = offers[player:getId()]
		return ("Do you really want to trade %d minor tokens for %d renown?"):format(amount, amount * RENOWN)
	end,
	answers = {
		{
			"yes",
			when = can_give,
			text = function(player)
				return ("As you wish! Your new renown is {%d}."):format(bigfoots.renown(player:own()) + offers[player:getId()] * RENOWN)
			end,
			action = function(player)
				local amount = offers[player:getId()]
				if player:own():take(bigfoots.MINOR_TOKEN, amount) then
					bigfoots.gain(player:own(), amount * RENOWN)
				end
			end,
			reset = true,
		},
		{ "yes", text = "You don't have these many tokens.", reset = true },
		{ "no", text = "As you like.", reset = true },
	},
}

local npcHandler = npc("Gnomally", {
	outfit = { look = 507, head = 52, body = 90, legs = 90, feet = 90 },
	shop = {
		{ "bell", buy = 50 },
		{ "gnomish crystal package", buy = 1000 },
		{ "gnomish extraction crystal", buy = 50 },
		{ "gnomish repair crystal", buy = 50 },
		{ "gnomish spore gatherer", id = 15817, buy = 50 },
		{ "little pig", buy = 150 },
	},
	messages = {
		greet = "Oh, hello! I'm the gnome-human relations assistant. I am here for you to trade your tokens for {equipment}, resupply you with mission {items} and talk to you about your {relations} to us gnomes! ...",
	},
})

local answers = {
	{
		"equipment",
		text = {
			"You can buy different equipment for minor or for major tokens. So, which is the equipment you are interested in, the one for {minor} or {major} tokens? ...",
			"By the way, if you want to have a look on the prismatic and gill items first, just head over to the depot and check the market.",
		},
	},
	{
		"major",
		text = {
			"For ten major tokens, I can offer you a {gill gugel}, a {gill coat}, {gill legs}, a {spellbook} of vigilance, a {prismatic helmet}, a {prismatic armor}, {prismatic legs}, {prismatic boots} or a {prismatic shield} ...",
			"For twenty major tokens, I can offer you a {basic soil guardian outfit}, a {basic crystal warlord outfit}, an {iron loadstone} or a {glow wine}.",
		},
	},
	{
		"minor",
		text = {
			"For two minor tokens, you can buy one gnomish {supply} package! For eight tokens, you can buy a {muck} remover! For ten tokens, you can buy a {mission} crystal. For fifteen tokens, you can buy a crystal {lamp} or a mushroom {backpack}. ...",
			"For seventy tokens, I can offer you a voucher for an {addition to the soil guardian outfit}, or a voucher for an {addition to the crystal warlord armor outfit}.",
		},
	},
	{
		"relation",
		when = is_member,
		text = function(player)
			return {
				"Our relations improve with every mission you undertake on our behalf. Another way to improve your relations with us gnomes is to trade in minor crystal tokens. ...",
				("Your renown amongst us gnomes is currently {%d}. Do you want to improve your standing by sacrificing tokens? One token will raise your renown by %d points."):format(bigfoots.renown(player:own()), RENOWN),
			}
		end,
		yes = { text = "How many tokens do you want to trade?", answers = { gives_tokens } },
		no = "As you like.",
	},
	{ "relation", text = "You are not even a recruit of the Bigfoots. Sorry I can't help you." },
	{
		"items",
		text = "Do you need to buy any mission items?",
		yes = { text = "Just ask me for a {trade} and see if I have what you need.", reset = true },
		no = "As you like.",
	},
	{ "statue", text = "I can put the statues of {Deathstrike}, {Gnomevil} and {Abyssador} together, if you have all the pieces." },
}
for _, statue in ipairs(STATUES) do
	answers[#answers + 1] = assembles(statue)
end
for _, good in ipairs(GOODS) do
	answers[#answers + 1] = sells(good)
end
npcHandler:answers(answers)

npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, function(_, player)
	offers[player:getId()] = nil
end)
