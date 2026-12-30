local grimvale = include("quests/grimvale")
local feud, stage = grimvale.the_feud, grimvale.feud

-- ASSUMED(15.40): all of his words.
npc("Heliodor", {
	outfit = { look = 1301, head = 58, body = 79, legs = 94, feet = 95, addons = 3 },
	messages = {
		greet = "You stand before the king of the werelions, |PLAYERNAME|. You passed the test of the four beasts, so speak. Is it about the {curse}?",
		farewell = "May the sun shine on your path.",
	},
	answers = {
		feud.step({
			word = "curse", from = stage.HELIODOR, to = stage.PARDONED, also = { "domizian", "pardon" },
			run = function(player) player:achieve("Drama in Darama") end,
			says = {
				"The curse of the hyaenas is broken, and you were sent by Domizian? He left us when we needed him. I have not forgotten that. ...",
				"But neither will I forget who ended the pact with the undead. For what you did he shall be forgiven. Tell him that he may come home.",
			},
		}),
		feud.step({ word = "curse", from = stage.PARDONED, also = { "domizian" }, says = "I forgave Domizian. Bring him the news." }),
		{ "curse", also = { "domizian" }, text = "It is a curse for some and a gift for others. We lions have learnt to live with it.", reset = true },
	},
})
