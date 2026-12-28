local bigfoots = include("quests/bigfoots")

local TWO = "Two missions are available for your {rank}: crystal {keeper} and {spark} hunting. You can undertake each mission but you can turn in a specific mission only once each 20 hours. ..."
local FOUR = "For your {rank} there are four missions available: crystal {keeper}, {spark} hunting, monster {extermination} and mushroom {digging}. By the way, your {rank} now allows you to take additional missions from {Gnomeral} in {Gnomebase Alpha}. ..."
local LOST = "If you lose a mission item you can probably buy it from Gnomally."

npc("Commander Stone", {
	job = "trader",
	outfit = { look = 512, head = 85, body = 9, legs = 9, feet = 9, addons = 3 },
	messages = {
		greet = "Hello recruit.",
	},
}):answers(bigfoots.duties({
	order = { "keeper", "spark", "extermination", "digging" },
	missions = function(rank)
		return { rank < 1 and TWO or FOUR, LOST }
	end,
	reports = function(rank)
		return rank < 1 and "Which mission do you want to report: crystal {keeper}, {spark} hunting?"
			or "Which mission do you want to report: crystal {keeper}, {spark} hunting, monster {extermination} or mushroom {digging}?"
	end,
	thanks = "You did well. That will help us a lot. Take your token and this gnomish supply package as a reward.",
	unfinished = {
		spark = "You did not draw enough energy from Crystal Crushers or you have not asked for this task.",
	},
	keeper = "You will have to repair some damaged crystals. Go into the Crystal grounds and repair them, using this harmonic crystal. Repair five of them and return to me.",
	spark = {
		"Take this extractor and drive it into a body of a slain crystal crusher. This will charge your own body with energy sparks. Charge it with seven sparks and return to me. ...",
		"Don't worry. The gnomes assured me you'd be save. That is if nothing strange or unusual occurs!",
	},
	extermination = "The wigglers have become a pest that threaten our resources and supplies. Kill 10 wigglers in the caves like the mushroom gardens or the truffles ground. {Report} back to me when you are done.",
	digging = {
		"Take this little piggy here. It will one day become a great mushroom hunter for sure. For now it is depended on you and other pigs. ...",
		"Well, other pigs like it is one, I mean. I was of course not comparing you with a pig! Go to the truffles area and follow the truffle pigs there. If they dig up some truffles, let the little pig eat the mushrooms. ...",
		"You'll have to feed it three times. Then return it to me. ...",
		"Keep in mind that the pig has to be returned to his mother after a while. If you don't do this, the gnomes will call it back via teleport crystals.",
	},
}))
