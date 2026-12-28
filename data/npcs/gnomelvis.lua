local bigfoots = include("quests/bigfoots")

local TONES, CRYSTALS = 7, 4 -- of a soul melody, and how many crystals make them
local COMMANDER_STONE, HERE = Position(32805, 31798, 10), MAPMARK_EXCLAMATION

-- Everyone has a melody of their own, which stays the same.
local function draws_a_melody(player)
	bigfoots.set(player, { MelodyStatus = 1 })
	if bigfoots.get(player, "MelodyTone1") < 1 then
		for tone = 1, TONES do
			bigfoots.set(player, { ["MelodyTone" .. tone] = math.random(CRYSTALS) })
		end
	end
end

local function becomes_a_bigfoot(player)
	player:achieve("Becoming a Bigfoot")
	player:mark_map(COMMANDER_STONE, HERE, "Commander Stone")
end

npc("Gnomelvis", {
	outfit = { look = 493, head = 67, body = 76, legs = 105, feet = 95 },
	messages = {
		greet = "Hello. Is it me you're {looking} for?",
	},
}):answers({
	{ "looking", text = "I'm the gnomish {musical} supervisor!" },
	bigfoots.step({
		word = "musical",
		from = 19,
		says = {
			"Ah well. Everyone has a very personal melody in his soul. Only if you know your soul melody then you know yourself. And only if you know yourself will you be admitted to the Bigfoot company. ...",
			"So what you have to do is to find your soul melody. Do you see the huge crystals in this room? Those are harmonic crystals. Use them to deduce your soul melody. Simply use them to create a sound sequence. ...",
			"Every soul melody consists of seven sound sequences. You will have to figure out your correct soul melody by trial and error. If you hit a wrong note, you will have to start over.",
		},
		to = 21,
		run = draws_a_melody,
	}),
	bigfoots.step({
		word = "musical",
		from = 21,
		says = {
			"What you have to do is to find your soul melody. Use the harmonic crystals to deduce your soul melody. Every soul melody consists of seven sound sequences. ...",
			"You will have to figure out your correct soul melody by trial and error.",
		},
	}),
	bigfoots.step({
		word = "musical",
		from = 22,
		says = {
			"Congratulations on finding your soul melody. And a pretty one as far as I can tell. Now you are a true recruit of the Bigfoot company! Commander Stone might have some tasks for you to do! ...",
			"Look for him in the central chamber. I marked your map where you will find him.",
		},
		to = 25,
		sets = { QuestLineComplete = 2, Rank = 0 },
		run = becomes_a_bigfoot,
	}),
	bigfoots.step({ word = "musical", from = { 25, 30 }, says = "Congratulations on finding your soul melody." }),
})
