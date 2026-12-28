local ROUTES = "U8_4.InServiceOfYalahar.SearoutesAroundYalahar."
local RUM, RUM_FLASK = 13, 5552 -- the fluid, and what it comes in
local ENOUGH = 5

local npcHandler = npc("Karith", {
	job = "banker",
	outfit = { look = 159, head = 79, body = 3, legs = 93, feet = 12 },
	says = { "This weather is killing me. If I only had enough money to retire." },
	messages = {
		farewell = "Good bye.",
		walkaway = "Good bye.",
	},
	answers = {
		-- Kick
		{ "kick", kicks = { Position(32811, 31267, 6), Position(32811, 31270, 6), Position(32811, 31273, 6) } },
		{ "job", text = "I am the captain of this ship." },
		{ "captain", text = "I am the captain of this ship." },
		{ "name", text = "I'm Karith. I don't belong to a caste any longer, and only serve the Yalahari." },
		{ "yalahar", text = "The city was a marvel to behold. It is certain that it have been the many foreigners that ruined it." },
		-- Greeting message
		{ "ashari", text = "Hello! Tell me what's on your mind. Time is money.", greets = true },
		--Farewell message
		{ "asgha thrazi", text = "Goodbye, |PLAYERNAME|.", parts = true },
	},
})

-- What each town has to offer: its name in the quest, its name, the item, the
-- fare, where the ship lands and what he says before, on it and afterwards.
local towns = {
	{
		"AbDendriel", "Ab'Dendriel", 8758, 160, Position(32734, 31668, 6),
		"I've never been there. I doubt the elves there came up with something noteworthy. Or did you find something interesting there?",
		"What's that? Bug milk? Hm, perhaps I can find some customers for that!",
		"Do you want a passage to Ab'Dendriel for |TRAVELCOST|?",
	},
	{
		"Darashia", "Darashia", 8760, 210, Position(33289, 32480, 6),
		"From all what I have heard, it is an unremarkable pile of huts in the desert. Or did you find something interesting there?",
		"Sand wasp honey? Hm, interesting at least!",
		"Of course it is merely superstition that the darashian sand wasp honey brings back youth and vitality, but as long people pay a decent price, I couldn't care less. Do you want a passage to Darashia for |TRAVELCOST|?",
	},
	{
		"Venore", "Venore", 8759, 185, Position(32954, 32022, 6),
		"Another port full of smelly humans, fittingly located in a swamp. Or did you find something interesting there?",
		"Some special spice might be of value indeed.",
		"The swamp spice will turn out very lucrative considering that it helps to make even the most disgusting dish taste good. Do you want a passage to Venore for |TRAVELCOST|?",
	},
	{
		"Ankrahmun", "Ankrahmun", 8761, 230, Position(33092, 32883, 6),
		"A city full of mad death worshippers, no thanks. Or did you find something interesting there?",
		"I can hardly imagine that someone is interested in embalming fluid, but I'll give it a try.",
		"The Yalahari seem to be obsessed with conserving their dead, so I guess the embalming fluid will be a great success in Yalahar. Do you want a passage to Ankrahmun for |TRAVELCOST|?",
	},
	{
		"PortHope", "Port Hope", 3044, 260, Position(32527, 32784, 6),
		"Another pointless human settlement. Or did you find something interesting there?",
		"Of course! Ivory! Its value is quite obvious.",
		"Ivory is highly prized by the artisans of the Yalahari. Do you want a passage to Port Hope for |TRAVELCOST|?",
	},
	{
		"Thais", "Thais", 8762, 200, Position(32310, 32210, 6),
		"Thais must be a hell hole if only half of the stories we hear about it are true. Or did you find something interesting there?",
		"This royal satin is indeed of acceptable quality.",
		"Astonishing enough the royal satin seems to suit the exquisite taste of the Yalahari. Do you want a passage to Thais for |TRAVELCOST|?",
	},
	{
		"LibertyBay", "Liberty Bay", 5552, 275, Position(32285, 32892, 6),
		"Which sane captain would sail his ship to a pirate town? Or did you find something interesting there?",
		"I doubt that the esteemed Yalahari will indulge into something profane as rum. But who knows, I'll give it a try.",
		"Do you want a passage to Liberty Bay for |TRAVELCOST|?",
	},
	{
		"Carlin", "Carlin", 8763, 185, Position(32387, 31820, 6),
		"An unremarkable town compared to the wonders of Yalahar. Or did you find something interesting there?",
		"I doubt that these flowers will stay fresh and healthy forever. But if they do, they could be indeed valuable.",
		"The evergreen flower pots are an amusing item that might find some customers here. Do you want a passage to Carlin for |TRAVELCOST|?",
	},
}

local function towns_proven(player)
	return player:own():quest(ROUTES .. "TownsCounter")
end

local function sails_everywhere(player)
	return towns_proven(player) >= ENOUGH
end

-- A flask only counts with rum in it.
local function carries(player, item)
	return player:getItemCount(item, item == RUM_FLASK and RUM or -1) > 0
end

local function takes(player, item)
	return player:removeItem(item, 1, item == RUM_FLASK and RUM or -1)
end

local answers = {
	{
		"passage",
		also = { "sail" },
		text = "For the sake of profit, we established ship routes to {Ab'Dendriel}, {Darashia}, {Venore}, {Ankrahmun}, {Port Hope}, {Thais}, {Liberty Bay} and {Carlin}.",
		when = sails_everywhere,
	},
	{
		"passage",
		also = { "sail" },
		text = {
			"I see no reason to establish ship routes to other cities. There is nothing that would be worth the effort. ...",
			"But since you won't stop bugging me, let's make a deal: If you can prove that at least five of your so-called 'cities' are not worthless, I might reconsider my position. ...",
			"Bring me something SPECIAL! The local bar tenders usually know what's interesting about their city.",
		},
		action = function(player)
			player = player:own()
			-- From here on the quest log tells of it.
			if not player:has_begun(ROUTES .. "TownsCounter") then
				player:set_quest(ROUTES .. "TownsCounter", 0)
			end
		end,
	},
}

for _, town in ipairs(towns) do
	local key, name, item, fare, lands, doubts, likes, sails = unpack(town)
	local proven = ROUTES .. key
	answers[#answers + 1] = {
		name,
		text = sails,
		cost = fare,
		discount = "postman",
		when = function(player)
			return sails_everywhere(player) or player:own():quest(proven) == 1
		end,
		yes = { travel = lands, text = "Set the sails!" },
		no = "Then no.",
	}
	answers[#answers + 1] = {
		name,
		text = doubts,
		no = "Then no.",
		answers = {
			{
				"yes",
				text = likes,
				reset = true,
				when = function(player)
					return carries(player, item)
				end,
				action = function(player)
					if player:own():quest(proven) ~= 1 and takes(player, item) then
						player:own():set_quest(proven, 1)
						player:own():set_quest(ROUTES .. "TownsCounter", towns_proven(player) + 1)
					end
				end,
			},
			{ "yes", text = "Don't waste my time.", reset = true },
		},
	}
end

npcHandler:answers(answers)
