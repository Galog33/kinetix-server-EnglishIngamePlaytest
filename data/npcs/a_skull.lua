local grimvale = include("quests/grimvale")
local feud, stage = grimvale.the_feud, grimvale.feud

local function by_day() return not grimvale.is_night() end

-- It only talks at night.
-- ASSUMED(15.40): all of its words.
npc("A Skull", {
	outfit = { item = 3132 },
	still = true,
	messages = { greet = "...", farewell = "...", walkaway = "..." },
	answers = {
		{ "undead", when = by_day, text = "...", also = { "leader", "name", "job", "curse" }, reset = true },
		feud.step({
			word = "leader", from = { stage.SITES, stage.ASK_SKULL }, to = stage.TELL_UNDEAD,
			when = function(player) return grimvale.has(player, "Sites", 1) and grimvale.has(player, "Sites", 2) and grimvale.has(player, "Sites", 3) end,
			says = {
				"Leader...? They have no leader... they have a shrine... made of our bones... The hyaenas feed it with blood... and the dead lend them their strength...",
				"One of them... Rhargu... never bowed to it... Let us rest... please...",
			},
		}),
		{ "leader", text = "You did not see it yet... the blood... the bones... the pagoda... Look around first...", reset = true },
		{ "undead", text = "Undead... yes... that is what we are... They woke us up... all of us... You should ask who is their {leader}..." },
		{ "name", text = "I had one... once...", reset = true },
	},
})
