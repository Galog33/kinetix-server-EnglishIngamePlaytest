local yalahar = include("quests/yalahar")

local ANIMAL_CURE, MORIKS_HELMET = 8819, 8820

local npcHandler = npc("Tamerin", {
	job = "trader",
	outfit = { look = 153, head = 58, body = 119, legs = 120, feet = 121, addons = 3 },
})

-- Something he waits for, from who is at `from` in the quest.
local function favour(word, kind, from, says, sets, waits)
	return {
		word,
		when = function(player)
			player = player:own()
			return yalahar.at(player) == from and player:carries(kind) > 0
		end,
		text = says,
		action = function(player)
			player = player:own()
			if player:take(kind, 1) then
				yalahar.set(player, sets)
			end
		end,
	}, { word, text = waits }
end

-- What he shall breed, once he owes something.
local function breeds(word, side, mission)
	return {
		word,
		text = "So be it!",
		reset = true,
		action = yalahar.moves({ sets = { TamerinStatus = side, Mission05 = mission } }),
	}
end

local cure, no_cure = favour(
	"animal cure",
	ANIMAL_CURE,
	30,
	"Thank you very much. As I said, as soon as you have helped me to solve both of my problems, we will talk about your mission. Have you killed {morik}?",
	{ Questline = 31, MorikSummon = 0, Mission05 = 4 },
	"Come back when you have the cure."
)
local helmet, no_helmet = favour(
	"morik",
	MORIKS_HELMET,
	31,
	"So he finally got what he deserved. As I said, as soon as you have helped me to solve both of my problems, we will talk about your {mission}.",
	{ Questline = 32, Mission05 = 5 },
	"Come back when you got rid with Morik."
)

npcHandler:answers({
	yalahar.step({
		from = 29,
		says = {
			"Why should I do something for another human being? I have been on my own for all those years. Hmm, but actually there is something I could need some assistance with. ...",
			"If you help me to solve my problems, I will help you with your mission. Do you accept?",
		},
		yes = {
			text = "I ask you for two things! For one thing, I need an animal cure and for another thing, I ask you to get rid of the gladiator Morik for me.",
			reset = true,
			action = yalahar.moves({ to = 30, sets = { Mission05 = 3 } }),
		},
	}),
	{
		"mission",
		text = "You have kept your promise. Now, it's time to fulfil my part of the bargain. What kind of animals shall I raise? {Warbeasts} or {cattle}?",
		when = function(player)
			return yalahar.at(player:own()) == 32
		end,
		answers = { breeds("cattle", yalahar.PALIMUTH, 6), breeds("warbeast", yalahar.AZERUS, 7) },
	},
	cure,
	no_cure,
	helmet,
	no_helmet,
})

local greetings = { [30] = "Have you the {animal cure}?", [31] = "Have you killed {morik}?" }

npcHandler:setCallback(CALLBACK_GREET, function(_, creature)
	local at = yalahar.at(Player(creature):own())
	npcHandler:setMessage(MESSAGE_GREET, greetings[at] or "Hello, what brings you here?")
	return true
end)
