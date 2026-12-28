local farmine, errands = include("quests/farmine"), include("quests/errands")

local BAIT, BAIT_PRICE = 9843, 100

local function has_marked_all(player)
	for number = 1, 3 do
		if farmine.get(player, "Mission02.Beaver" .. number) < 1 then
			return false
		end
	end
	return true
end

local function hands_the_bait(player)
	player:hand(BAIT, 1)
	farmine.mark_the_trees(player)
end

npc("Melfar", {
	job = "banker",
	outfit = { look = 69 },
	shop = {
		{ "broken crossbow", sell = 30 },
		{ "flask with beaver bait", sell = 100 },
		{ "minotaur horn", sell = 75 },
		{ "piece of archer armor", sell = 20 },
		{ "piece of warrior armor", sell = 50 },
		{ "purple robe", sell = 110 },
	},
	messages = {
		greet = "Just great, another disturbance. Just what I need.",
	},
}):answers({
	farmine.step({
		from = 4,
		says = {
			"Ha! Men and wood you say? Well, I might be able to relocate some of our miners to the base. Acquiring wood is an entirely different matter though. ...",
			"I can't spare any men for woodcutting right now but I have an unusual idea that might help. ...",
			"As you might know, this area is troubled by giant beavers. Once a year, the miners decide to have some fun, so they lure the beavers and jump on them to have some sort of rodeo. ...",
			"However, I happen to have some beaver bait left from the last year's competition. ...",
			"If you place it on trees on some strategic locations, we could let the beavers do the work and later on, I'll send men to get the fallen trees. ...",
			"Does this sound like something you can handle?",
		},
		yes = {
			text = {
				"So take this beaver bait. It will work best on dwarf trees. I'll mark the three trees on your map. Here .. here .. and here! So now mark those trees with the beaver bait. ...",
				"If you're unlucky enough to meet one of the giant beavers, try to stay calm. Don't do any hectic moves, don't yell, don't draw any weapon, and if you should carry anything wooden on you, throw it away as far as you can.",
			},
			reset = true,
			action = farmine.moves({ to = 5, sets = { ["Mission02.1"] = 2 }, run = hands_the_bait }),
		},
	}),
	farmine.step({
		from = 5,
		says = "Yes, I can hear them even from here. It has to be a legion of beavers! I'll send the men to get the wood as soon as their gnawing frenzy has settled! You can report to Ongulf that men and wood will be on their way!",
		when = has_marked_all,
		to = 6,
		sets = { ["Mission02.1"] = 3 },
	}),
	farmine.step({
		from = 5,
		says = "If you place the beaver bait on trees on some strategic locations, we could let the beavers do the work and later on, I'll send men to get the fallen trees.",
	}),
	farmine.step({
		from = 5,
		word = "flask",
		says = "You want to buy a flask with beaver bait for 100 gold coins?",
		answers = errands.deal({
			price = BAIT_PRICE,
			gives = { { BAIT, 1 } },
			thanks = "Here you go.",
			poor = "You don't have enough gold coins.",
		}),
	}),
	{ "flask", text = "I'm out of stock." },
})
