local farmine = include("quests/farmine")

npc("Ztiss", {
	outfit = { look = 340 },
	messages = {
		greet = "Be greeted my .. {guezt}.",
	},
}):answers({
	farmine.step({
		from = 23,
		word = "guezt",
		says = "Ziz iz not for you to azk. I work for zomeone of immenze power. He haz an {offer} for you.",
		answers = {
			{
				"offer",
				text = "You are ztill a captive and your life is forfeit. Zere might be a way for you to ezcape if you agree to {work} for my mazter.",
				answers = {
					{
						"work",
						text = {
							"Zere iz a great tournament of ztrengz each decade. It determinez ze granted privilegez for zertain individualz of power for ze comming decade. ...",
							"My mazter wantz to zurprize hiz opponentz by an unexpected move. He will uze warriorz from ze outzide, zomeone zat no one can azzezz. ...",
							"One of ziz warriorz could be you. Or you could ztay here and rot in ze dungeon. Are you interezted in ziz deal?",
						},
						yes = {
							text = {
								"You are zmart for a zoftzkin, but before you begin to feel too zmart, you should know zat we will zeal our deal wiz you drinking a ztrong poizon zat will inevitably kill you if you want to trick me and not attend ze tournament. ...",
								"Zo are you ready to drink ziz poizon here?",
							},
							yes = {
								text = {
									"Excellent! Now you may leave ziz area zrough ze teleporter to ze norz. It will bring you to a hidden boat. Ziz boat will take you to ze tournament izle. ...",
									"Zere you'll learn anyzing you need to know about ze great tournament.",
								},
								reset = true,
								action = farmine.moves({ to = 24, sets = { Mission08 = 2, ["Mission09.1"] = 1 } }),
							},
						},
					},
				},
			},
		},
	}),
})
