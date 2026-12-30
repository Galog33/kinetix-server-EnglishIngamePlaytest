local dreams = include("quests/threatened_dreams")

local npcHandler = npc("Taegen", {
	outfit = { look = 980, head = 100, body = 41, legs = 94, feet = 41 },
	says = {
		"Id like to take a walk with Aurita.",
		"I miss Aurita golden hair.*sigh*",
		"Pas in boldly tyll thow com to an hall the feyrist undir sky ... *sings*",
	},
	shop = {
		{ "arrow", buy = 3 },
		{ "blue quiver", buy = 400 },
		{ "bolt", buy = 4 },
		{ "bow", buy = 400, sell = 100 },
		{ "crossbow", buy = 500, sell = 120 },
		{ "crystalline arrow", buy = 20 },
		{ "diamond arrow", id = 35901, buy = 130 },
		{ "drill bolt", buy = 12 },
		{ "earth arrow", buy = 5 },
		{ "envenomed arrow", buy = 12 },
		{ "firestorm arrow", buy = 75 },
		{ "flaming arrow", buy = 5 },
		{ "flash arrow", buy = 5 },
		{ "froststorm arrow", buy = 75 },
		{ "onyx arrow", buy = 7 },
		{ "piercing bolt", buy = 5 },
		{ "power bolt", buy = 7 },
		{ "prismatic bolt", buy = 20 },
		{ "quiver", buy = 400 },
		{ "red quiver", buy = 400 },
		{ "refined bow", buy = 600 },
		{ "royal spear", buy = 15 },
		{ "shatterstorm arrow", buy = 45 },
		{ "shiver arrow", buy = 5 },
		{ "sniper arrow", buy = 5 },
		{ "spear", buy = 9, sell = 3 },
		{ "spectral bolt", id = 35902, buy = 70 },
		{ "tarsal arrow", buy = 6 },
		{ "terrastorm arrow", buy = 75 },
		{ "throwing star", buy = 42 },
		{ "thunderstorm arrow", buy = 75 },
		{ "vortex bolt", buy = 6 },
	},
	messages = {
		greet = "Be greeted, mortal being!",
		farewell = "May enlightenment be your path, |PLAYERNAME|.",
		walkaway = "May enlightenment be your path, |PLAYERNAME|.",
		trade = " Im carving bolts and arrows and i also craft bows anda spears.If you'd like to buy some ammunition, take a look.",
	},
})

local errands = include("quests/errands")
local couple = dreams.couple
local HERB, SUN_CATCHER = 5953, 25733

-- Asks for the herb, by either word.
local function herb(word)
	return couple.step({
		from = 3, word = word, says = "Have you found the {raven herb}?",
		answers = errands.deal({
			takes = { { HERB, 1 } },
			thanks = "Thank you, friend! Now I can visit Aurita in her underwater grotto! If you still need a {sun catcher}, just ask me.",
			missing = "Please find this plant for me. But know that you'll only find it at night. It resembles a common fern but its leaves are of a lighter green.",
			refuses = "Then not.",
			action = couple.moves({ to = 4 }),
		}),
	})
end

npcHandler:answers({
	couple.step({
		from = 0,
		says = {
			"Yes, there is something. It's a bit embarassing, you must promise not to tell anyone else. I'm in love with {Aurita}. Well, that wouldn't be a reson to be ashamed, but she is a mermaid. ...",
			"A faun on the other hand is inhabiting the forests, dancing with fairies and, well, nymphs. But I lost my heart to the lovely Aurita. I can't help it. We would love to spend some time together, but not just sitting on the beach. ...",
			"I'd love to show her the deep forest I love so much. I have an idea but I can't do it alone. Would you help me?",
		},
		yes = {
			reset = true,
			text = {
				"That's very kind of you, my friend! Listen: I know there is a spell to transform her fishtail into legs. It is a temporary effect, so she could return to the ocean as soon as the spell ends. Unfortunately I don't know how to cast this spell. ...",
				"But there is a fairy who once told me about it. Perhaps she will share her knowledge. You can find her in a small fairy village in the southwest of Feyrist.",
			},
			action = couple.moves({ to = 1, sets = { UnlikelyCouple = 1 } }),
		},
		no = "Then not.",
	}),
	couple.step({
		from = 1, when = function(player) return couple.get(player, "UnlikelyCouple") >= 2 end,
		says = "Please bring some of the magical music notes to {Aurita}, so she can take a walk on the beach.",
	}),
	couple.step({ from = 1, says = "There is a fairy who once told me about this spell. Perhaps she will share her knowledge. You can find her in a small fairy village in the southwest of Feyrist." }),
	couple.step({
		from = 2, to = 3, sets = { UnlikelyCouple = 4 },
		says = {
			"We are so happy. Now Aurita can take a walk on the beach. But I still can't visit her secret underwater grotto. To achieve this, we need something else: a very rare plant called raven herb. ...",
			"If eaten it allows an air breathing creature to breathe underwater for a while. Please find this plant for me. But know that you'll only find it at night. It resembles a common fern but its leaves are of a lighter green.",
		},
	}),
	herb("mission"),
	herb("sun catcher"),
	couple.step({ from = 4, says = "Thank you! We are so happy. Now Aurita can take a walk on the beach. And I can visit her secret underwater grotto." }),
	couple.step({
		from = 4, word = "sun catcher", when = function(player) return couple.get(player, "DarkSunCatcher") < 1 end,
		says = {
			"Thank you again, mortal being. A sun catcher is similar to a dream catcher but other than the latter it can preserve sunlight rather than bad dreams. I can craft one out of enchanted branches of a fairy tree as well as several enchanted gems. ...",
			"The branches are no problem, I will find some in the forest. But I don't have any gems. If you bring me two small enchanted amethysts, emeralds, rubies and sapphires each, I can craft a sun catcher for you. Do you have the gems?",
		},
		answers = errands.deal({
			takes = { { 675, 2 }, { 676, 2 }, { 677, 2 }, { 678, 2 } }, gives = { { SUN_CATCHER, 1 } },
			thanks = "Alright, I will craft a sun catcher for you.",
			missing = "I need two small enchanted amethysts, emeralds, rubies and sapphires each to craft a sun catcher.",
			refuses = "Then not.",
			action = couple.moves({ sets = { DarkSunCatcher = 1 } }),
		}),
	}),
	couple.step({ from = 4, word = "sun catcher", says = "I already crafted one sun catcher for you." }),
})
