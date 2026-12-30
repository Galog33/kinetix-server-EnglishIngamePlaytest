local emperor = include("quests/emperor")

local chartan = npc("Chartan", {
	outfit = { look = 338 },
	shop = {
		{ "avalanche rune", buy = 64 },
		{ "blank rune", buy = 10 },
		{ "chameleon rune", buy = 210 },
		{ "convince creature rune", buy = 80 },
		{ "cure poison rune", buy = 65 },
		{ "destroy field rune", buy = 15 },
		{ "dragonfruit", buy = 5 },
		{ "egg", buy = 3 },
		{ "empty potion flask", sell = 5 },
		{ "empty potion flask", id = 284, sell = 5 },
		{ "empty potion flask", id = 285, sell = 5 },
		{ "energy field rune", buy = 38 },
		{ "energy wall rune", buy = 85 },
		{ "explosion rune", buy = 31 },
		{ "fire bomb rune", buy = 147 },
		{ "fire field rune", buy = 28 },
		{ "fire wall rune", buy = 61 },
		{ "great fireball rune", buy = 64 },
		{ "great health potion", buy = 225 },
		{ "great mana potion", buy = 158 },
		{ "superior mana potion", buy = 254 },
		{ "distilled superior mana potion", buy = 381 },
		{ "distilled ultimate mana potion", buy = 732 },
		{ "great spirit potion", buy = 254 },
		{ "ham", buy = 10 },
		{ "health potion", buy = 50 },
		{ "heavy magic missile rune", buy = 12 },
		{ "intense healing rune", buy = 95 },
		{ "light magic missile rune", buy = 4 },
		{ "mana potion", buy = 56 },
		{ "poison field rune", buy = 21 },
		{ "poison wall rune", buy = 52 },
		{ "stalagmite rune", buy = 12 },
		{ "strong health potion", buy = 115 },
		{ "strong mana potion", buy = 108 },
		{ "sudden death rune", buy = 162 },
		{ "supreme health potion", buy = 650 },
		{ "ultimate healing rune", buy = 175 },
		{ "ultimate health potion", buy = 379 },
		{ "ultimate mana potion", buy = 488 },
		{ "ultimate spirit potion", buy = 488 },
		{ "vial", sell = 5 },
	},
	messages = {
		greet = "Great Znake forgive me to converze wiz ziz unworzy blankzkin.",
	},
})

chartan:answers({
	emperor.step({
		from = 2,
		says = "Mhm, what are you doing here. Who zent you?",
		answers = {
			{ "zalamon", text = {
				"I zee. Zalamon zent word of ze arrival of a zoftzkin quite zome time ago. Zat muzt be you zen. ...",
				"Well, I exzpected zomeone more - imprezzive. However, we will zee how far you can get. You've got newz from ze zouz? ...",
				"Hm, I underztand. ...",
				"Oh you did. ...",
				"I zee. Interezting. ...",
				"You being here meanz we have eztablished connectionz to ze zouz. Finally. And you are going to help uz. Well, zere iz zertainly a lot for you to do. Zo better get ztarted.",
			}, reset = true, action = emperor.moves({ to = 3, sets = { Mission01 = 3 } }) },
		},
	}),
	emperor.step({
		from = 3,
		says = "Zo are you ready to get zomezing done?",
		yes = {
			text = {
				"Alright. Well, az you might not be aware of it yet - we are on top of an old temple complex. It haz been abandoned and it haz crumbled over time. ...",
				"Ze teleporter over zere uzed to work juzt fine to get uz back to ze zouz. But it haz ztopped operating for quite zome time. ...",
				"My men believe it iz a dizturbanze cauzed by ze corruption zat zpreadz everywhere. Zey are too zcared to go down zere. And zat'z where you come in. ...",
				"Zere were meanz to activate teleporterz zomewhere in ze complex. But zinze you cannot reach all ze roomz, I guezz you will have to improvize. ...",
				"Here iz ze key to ze entranze to ze complex. Figure zomezing out, reztore ze teleporter zo we can get back to ze plainz in ze zouz.",
			},
			reset = true,
			action = emperor.moves({ to = 4, sets = { Mission02 = 1 } }),
		},
	}),
	emperor.step({
		from = 5,
		says = "Zo? Did you find a way to reztore ze teleporter?",
		yes = {
			text = {
				"You did it! Zere waz zome kind of zparkle and I zink it iz working again - oh pleaze feel free to try it, I uhm, I will wait here and be ready juzt in caze zomezing uhm happenz to you. ...",
				"And if you head to Zalamon, be zure to inform him about our zituation. Food rationz are running low and we are ztill not well equipped. We need to eztablish a working zupply line.",
			},
			reset = true,
			action = emperor.moves({ to = 6, sets = { Mission02 = 3, ["TeleportAccess.Rebel"] = emperor.FREE } }),
		},
	}),
})

chartan:answers(include("quests/rebel_talk").answers("chartan", function(player)
	return player:quest("U8_6.WrathOfTheEmperor.Mission11") >= 2
end))
