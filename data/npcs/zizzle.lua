local emperor = include("quests/emperor")

local INTERDIMENSIONAL_POTION, SCRIBBLED_SHEET = 11372, 11426

npc("Zizzle", {
	job = "trader",
	outfit = { look = 114 },
	messages = {
		greet = "Ah our human {alliez} have finally arrived! I've already feared zat ze emperor'z forzez had caught you. Your rezilienze and prowezz are imprezzive.",
	},
}):answers({
	emperor.step({
		from = 25,
		says = "You made it! Az zoon az you are prepared, I will brief you for your nexzt mizzion.",
		to = 26,
		sets = { Mission08 = 2, Mission09 = 0 },
	}),
	emperor.step({
		from = 26,
		says = {
			"Ze dragon emperor controlz ze whole empire wiz hiz willpower. But even he iz not powerful enough to uze ziz control continuouzly wizout zome form of aid. ...",
			"Wiz ze ancient zeptre zat you acquired for uz earlier, I can charge ozer zeptrez wiz azpectz of power of ze Great Znake. If you manage to touch one of ze tranzmitter cryztalz wiz ze zeptre, itz godly power will realign ze cryztal. ...",
			"Not only will ze cryztal ztop zending ze orderz of ze emperor into ze mindz of my opprezzed people, it will alzo zend a mezzage of freedom and zelf-rezpect inztead. ...",
			"Dizabling ze cryztalz will probably alert ze emperor. It will likely be too late for him to intervene in perzon but a creature of hiz power might have ozer wayz to intervene. ...",
			"But zere iz more. To reach ze emperor, you will need accezz to hiz inner realmz. Ze zecret to enter iz guarded by a dragon. ...",
			"But ziz iz not ze catch - ze catch iz, zat ze key iz buried in hiz vazt mind. Ze emperor haz bound ze dragon to himzelf, forzing him into an eternal zlumber. ...",
			"A zignificant part of ze emperor'z power iz uzed to reztrain ze dragon. Ze only way to free him will be to enter hiz dreamz. Are you prepared for ziz?",
		},
		yes = {
			text = {
				"Didn't exzpect anyzing lezz from you. Alright, zankz to your effortz to build an effective reziztanze, our comradez zalvaged ziz potion and ze formula you need to utter to breach hiz zubconzciouznezz. ...",
				"Drink it and when you are cloze to ze dragon zpeak: Z...z.. well, juzt take ze sheet wiz ze word and read it yourzelf. A lot of rebelz have died to retrieve ziz information, uze it wizely. ...",
				"Now go and try to find a way to reach ze emperor and to free ze land from it'z opprezzor. Onze you have found a way, return to me and I will explain what to do wiz ze cryztalz. May ze Great Znake guide you!",
			},
			reset = true,
			action = emperor.moves({
				to = 27,
				sets = { Mission09 = 1, ["TeleportAccess.SleepingDragon"] = emperor.FREE },
				run = function(player)
					player:hand(INTERDIMENSIONAL_POTION, 1)
					player:hand(SCRIBBLED_SHEET, 1)
				end,
			}),
		},
	}),
	emperor.step({
		from = 29,
		says = {
			"You freed ze dragon! And you pozzezz ze key to enter ze inner realmz of ze emperor, well done. ...",
			"Now you are ready to reach ze inner zanctum of ze emperor. Zalamon'z revelationz showed him zat zere are four cryztalz channelling ze will of ze emperor into ze land. ...",
			"Wiz ze relic you gained from Zalamon we were able to create powerful replicaz of ze zeptre. Take ziz wiz you. ...",
			"You will have to realign ze cryztalz one after ze ozer. Ztart wiz ze one in ze norz-wezt and work your way clockwize zrough ze room. ...",
			"Uzing ze zeptre will forze a part of ze emperor'z willpower out of ze cryztal. You will have to kill zoze manifeztationz. ...",
			"Zen uze your zeptre on ze remainz to deztroy ze emperor'z influenze over ze cryztal. ...",
			"I recommend not to go alone becauze it will be very dangerouz - but ALL of you will have to uze zeir zeptre replicaz on ze emperor'z remainz to prozeed! ...",
			"Good luck. You will need it.",
		},
		to = 30,
		sets = { Mission10 = 2, BossStatus = 1, ["TeleportAccess.InnerSanctum"] = emperor.FREE },
		run = function(player) player:hand(emperor.REPLICA, 1) end,
	}),
})
