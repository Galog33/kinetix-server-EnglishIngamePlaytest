local farmine = include("quests/farmine")

npc("Chrak", {
	outfit = { look = 115 },
	messages = {
		greet = "Greetingz, competitor.",
	},
}):answers({
	farmine.step({ from = 24, says = {
			"Ze tournament iz ze ultimate challenge of might and prowrezz. Ze rulez may have changed over ze centuriez but ze ezzence remained ze zame. ...",
			"If you know ze rulez, you might enter ze arena for ze {battle}.",
		} }),
	farmine.step({
		from = 24,
		word = "battle",
		says = "Zo you want to enter ze arena, you know ze rulez and zat zere will be no ozer option zan deaz or victory?",
		yes = {
			text = "I grant you ze permizzion to enter ze arena. Remember, you'will have to enter ze arena az a team of two. If you are not familiar wiz ze rulez, I can explain zem to you once again.",
			reset = true,
			action = farmine.moves({ to = 25, sets = { ["Mission09.ArenaDoor"] = 1 } }),
		},
	}),
	farmine.step({
		from = 27,
		says = {
			"You have done ze impozzible and beaten ze champion. Your mazter will be pleazed. Hereby I cleanze ze poizon from your body. You are now allowed to leave. ...",
			"For now ze mazter will zee zat you and your alliez are zpared of ze wraz of ze dragon emperor az you are unimportant for hiz goalz. ...",
			"You may crawl back to your alliez and warn zem of ze gloriouz might of ze dragon emperor and hiz minionz.",
		},
		to = 28,
		sets = { ["Mission09.1"] = 3, ["Mission10.1"] = 1 },
	}),
})
