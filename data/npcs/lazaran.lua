local farmine, errands = include("quests/farmine"), include("quests/errands")
local selection = include("quests/storyline").new("U8_54.UnnaturalSelection.")

local HOLY_SKULL, TRIBAL_CREST = 10159, 10198
local POT_OF_BEER = { 3465, 1, 3 } -- the pot, how many and the fluid
local SEEN_IT_ALL = 12

local function carries_the_skull(player)
	return player:own():carries(HOLY_SKULL) > 0
end

local function takes_the_skull(player)
	player:take(HOLY_SKULL, 1)
end

npc("Lazaran", {
	job = "trader",
	outfit = { look = 143, head = 57, body = 57, legs = 57, feet = 57 },
	messages = {
		greet = "Me greet. You no enemy of tribe.",
	},
}):answers({
	farmine.step({
		from = 8,
		says = "Me people wanting {peace}. No war with others. No war with {little men}. We few. We weak. Need {help}. We not wanting make {war}. No hurt.",
	}),
	farmine.step({
		from = 8,
		word = "peace",
		says = "Me people wanting peace. No war with others. No war with little men.",
		to = 9,
		sets = { Mission03 = 2 },
	}),
	{
		"help",
		text = "You mean you want help us?",
		yes = {
			text = "Me have many small task, but also big {mission}. You say what want.",
			answers = {
				selection.step({
					from = 0,
					when = function(player) return farmine.get(player, "Mission03") == 3 end,
					says = {
						"Big problem we have! Skull of first leader gone. He ancestor of whole tribe but died long ago in war. We have keep his skull on our sacred place. ...",
						"Then one night, green men came with wolves... and one of wolves took skull and ran off chewing on it! We need back - many wisdom and power is in skull. Maybe they took to north fortress. But can be hard getting in. You try get our holy skull back?",
					},
					yes = {
						text = "You hero of our tribe if bring back holy skull!",
						reset = true,
						action = selection.moves({ to = 1, sets = { Mission01 = 1 } }),
					},
				}),
			},
		},
	},
	selection.step({
		from = 1,
		says = "Oh! You found holy skull? In bone pile you found?! Thank Pandor you brought! Me can have it back?",
		answers = {
			{
				"yes",
				when = carries_the_skull,
				text = "Me thank you much! All wisdom safe again now.",
				reset = true,
				action = selection.moves({ to = 2, sets = { Mission01 = 3 }, run = takes_the_skull }),
			},
			{ "yes", text = "You do not have it!", reset = true },
		},
	}),
	selection.step({
		from = 2,
		says = {
			"You brought back skull of first leader. Hero of tribe! But we more missions to do. ...",
			"Me and Ulala talk about land outside. We wanting to see more of land! Land over big water! But us no can leave tribe. No can cross water. Only way is skull of first leader. ...",
			"What holy skull sees, tribe sees. That we believe. Can you bring holy skull over big water and show places?",
		},
		yes = {
			text = "Here take holy skull. You bring where you think is good. See as much as possible! See where other people live!",
			reset = true,
			action = selection.moves({
				to = 3,
				sets = { Mission02 = 1 },
				run = function(player) player:hand(HOLY_SKULL, 1) end,
			}),
		},
	}),
	selection.step({
		from = 3,
		says = "You say you was to where sun is hot and burning? And where trees grow as high as mountain? And where Fasuon cries white tears? Me can't wait to see!! Can have holy skull back?",
		answers = {
			{
				"yes",
				when = function(player)
					return selection.get(player:own(), "Mission02") == SEEN_IT_ALL and carries_the_skull(player)
				end,
				text = "We make big ritual soon and learn much about world outside. Me thank you many times for teaching us world. Very wise and adventurous you are!",
				reset = true,
				action = selection.moves({ to = 4, sets = { Mission02 = 13 }, run = takes_the_skull }),
			},
			{ "yes", text = "The skull have not seen all yet!", reset = true },
		},
	}),
	selection.step({
		from = 4,
		says = "We been weak for too long! We prepare for great hunt. But still need many doings! You can help us?",
		yes = {
			text = "We need to calm and make happy gods. Best go to Ulala. She is priest of us and can tell what needs doing.",
			reset = true,
			action = selection.moves({ to = 5, sets = { Mission03 = 1 } }),
		},
	}),
	selection.step({
		from = 13,
		says = {
			"You well did! Great hunt is under best signs now. We prepare weapons and paint faces and then go! ...",
			"No no, you no need to help us. But can prepare afterparty! Little men sent us stuff some time ago. Was strange water in there. Brown and stinky! But when we tried all tribe became veeeeeeery happy. ...",
			"Now brown water is gone and we sad! Can you bring POT of brown water for party after great hunt? Just bring to me and me trade for shiny treasure.",
		},
		to = 14,
		sets = { Mission06 = 2 },
	}),
	selection.step({
		from = 14,
		says = "You bring us big pot of strange water from little men?",
		answers = {
			{
				"yes",
				when = function(player) return errands.carries(player, { POT_OF_BEER }) end,
				text = "We make big ritual soon and learn much about world outside. Me thank you many times for teaching us world. Very wise and adventurous you are!",
				reset = true,
				action = function(player)
					errands.take(player, { POT_OF_BEER })
					selection.set(player:own(), { Questline = 15, Mission06 = 3 })
					player:own():hand(TRIBAL_CREST, 1)
				end,
			},
			{ "yes", text = "You do not have the brown strange water!", reset = true },
		},
	}),
	{ "war", text = "Many mighty monster rule land. We fight. We lose. We flee to mountain to hide." },
	{ "little men", text = "We come and see little men. They like us, only very little. They having good weapon and armor, like the greens." },
})
