local grimvale = include("quests/grimvale")
local feud, stage = grimvale.the_feud, grimvale.feud

-- He trades with who brought him the pardon of his king.
local FORGIVEN = { Storage.Quest.U10_80.GrimvaleQuest.Feud, stage.DONE }

-- ASSUMED(15.40): all of his words.
npc("Domizian", {
	outfit = { look = 146, head = 95, body = 58, legs = 94, feet = 115 },
	shop = {
		{ "badger boots", id = 22086, sell = 7500, needs = FORGIVEN },
		{ "fox paw", id = 27462, sell = 100, needs = FORGIVEN },
		{ "fur armor", id = 22085, sell = 5000, needs = FORGIVEN },
		{ "ivory carving", id = 33945, sell = 300, needs = FORGIVEN },
		{ "lion's mane", id = 9691, sell = 60, needs = FORGIVEN },
		{ "werebadger claws", id = 22051, sell = 160, needs = FORGIVEN },
		{ "werebadger skull", id = 22055, sell = 185, needs = FORGIVEN },
		{ "werebear fur", id = 22057, sell = 185, needs = FORGIVEN },
		{ "werebear skull", id = 22056, sell = 195, needs = FORGIVEN },
		{ "wereboar hooves", id = 22053, sell = 175, needs = FORGIVEN },
		{ "wereboar loincloth", id = 22087, sell = 1500, needs = FORGIVEN },
		{ "wereboar tusk", id = 22054, sell = 165, needs = FORGIVEN },
		{ "werefox tail", id = 27463, sell = 200, needs = FORGIVEN },
		{ "werehyaena nose", id = 33943, sell = 220, needs = FORGIVEN },
		{ "werehyaena talisman", id = 33944, sell = 350, needs = FORGIVEN },
		{ "werewolf amulet", id = 22060, sell = 3000, needs = FORGIVEN },
		{ "werewolf fangs", id = 22052, sell = 180, needs = FORGIVEN },
		{ "werewolf fur", id = 10317, sell = 380, needs = FORGIVEN },
	},
	messages = {
		greet = "Greetings, |PLAYERNAME|. Did you come because of the {curse}?",
		farewell = "May the desert spare you.",
	},
	answers = {
		{
			"curse", when = function(player) return feud.at(player:own()) <= 0 end, reset = true,
			text = "I don't talk to strangers about it. If the governor of Edron sent you, that would be something else.",
		},
		feud.step({
			word = "curse", from = stage.ASK_DOMIZIAN, to = stage.SITES,
			says = {
				"So Daniel Steelsoul sent you. Then listen: north of the city there are lairs of werehyaenas. An old hatred is between them and the werelions, and it gets worse every day. ...",
				"I want to know why the hyaenas became so strong. Search their lairs, look at everything that seems strange and talk to whoever is willing to talk. The entrance is just north of Darashia.",
			},
		}),
		feud.step({ word = "curse", from = { stage.SITES, stage.ASK_SKULL }, says = "Search the lairs north of the city. Somebody down there must know why the hyaenas became so strong. They say that the dead are talkative at {night}." }),
		feud.step({ word = "night", from = { stage.SITES, stage.ASK_SKULL }, says = "At night many things wake up that sleep during the day." }),
		feud.step({
			word = "undead", from = stage.TELL_UNDEAD, to = stage.FIND_RHARGU, also = { "curse" },
			says = {
				"The hyaenas made a pact with the undead? That explains a lot. And it is worse than I feared. ...",
				"There is one of them who does not take part in it: Rhargu. He lives deep down in the lairs, south of the place where you found the skull. Ask him about the curse.",
			},
		}),
		feud.step({ word = "curse", from = { stage.FIND_RHARGU, stage.FOOD }, also = { "rhargu" }, says = "Rhargu lives deep down in the lairs. He is no friend of the undead. Ask him." }),
		feud.step({ word = "curse", from = stage.BURN, also = { "destroy" }, says = "Burn that bone shrine with the torch of Rhargu!" }),
		feud.step({
			word = "destroy", from = stage.ASK_FOR_HELP, to = stage.BLESS, also = { "curse" },
			says = {
				"The shrine does not burn? Then the fire has to be blessed. The lions know how, and I... I used to know them well. ...",
				"Pick a lion's mane flower on top of Lion's Rock and chop its petals with a knife. Then go down to the Lion Sanctum, to the mosaic in its south-west. Stand on the north-eastern stone of the mosaic and sprinkle the petals into the torch. ...",
				"If it sparkles, it will destroy the connection between the undead and the hyaenas.",
			},
		}),
		feud.step({
			word = "destroy", from = stage.BLESS, also = { "curse" },
			says = "Stand on the north-eastern stone of the mosaic in the Lion Sanctum and sprinkle chopped petals of the lion's mane flower into the torch. Then burn the shrine.",
		}),
		feud.step({
			word = "curse", from = stage.TELL_BURNT, to = stage.HUNT,
			says = {
				"You burnt it down? Then no more help will come to them from the grave. But there are still too many of the hyaenas. ...",
				("Kill %d of them, werehyaenas as well as their shamans. Those that you killed so far count too. Then talk to me again."):format(grimvale.HYAENAS),
			},
		}),
		feud.step({
			word = "curse", from = stage.HUNT, to = stage.STATUE,
			when = function(player) return grimvale.get(player, "Hyaenas") >= grimvale.HYAENAS end,
			run = function(player) player:hand(grimvale.LION_RING) end,
			says = {
				"The hyaenas are beaten. Now I can tell you the truth: I am a werelion myself. I left my king when he needed me, and he banished me for it. ...",
				"Would you ask King Heliodor to forgive me? Take this lion ring. Wear it and use the lion column in the south-west of the sanctum. On the floor below there is a statue of a lion. It will show you what to do.",
			},
		}),
		feud.step({
			word = "curse", from = stage.HUNT,
			says = function(player)
				return ("You killed %d of %d. Go on."):format(grimvale.get(player:own(), "Hyaenas"), grimvale.HYAENAS)
			end,
		}),
		feud.step({
			word = "curse", from = { stage.STATUE, stage.HELIODOR }, also = { "ring" },
			when = function(player)
				local ring = player:worn(9)
				return player:carries(grimvale.LION_RING) == 0 and not (ring and ring:type() == grimvale.LION_RING)
			end,
			run = function(player) player:hand(grimvale.LION_RING) end,
			says = "You lost the lion ring? Take mine then. I hope that you will find the king.",
		}),
		feud.step({ word = "curse", from = { stage.STATUE, stage.HELIODOR }, says = "Please find King Heliodor and ask him to forgive me. Wear the ring at the lion column." }),
		feud.step({
			word = "curse", from = stage.PARDONED, to = stage.DONE, also = { "heliodor", "king" },
			sets = { [grimvale.SHORTCUT] = 1 },
			run = function(player)
				player:hand(34218)
				player:hand(34217)
			end,
			says = {
				"He forgave me? After all these years I can go home! I don't know how to thank you. ...",
				"Take this mosaic of a lion for your wall. And the shortcuts of the lions are open for you now: the statue on top of the rock and the door between the sanctum and the lairs.",
			},
		}),
		feud.step({ word = "curse", from = stage.DONE, says = "I can visit my king again. You gave me back my home." }),
	},
})
