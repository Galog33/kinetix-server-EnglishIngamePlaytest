local changes = include("world_changes")
local thrown, dirty = changes.counter("twisted_waters.corpses"), changes.counter("twisted_waters.dirty")
local CORPSES = 1000

npc("Yawno", {
	outfit = { item = 4240 },
	still = true,
	says = {
		"One of them... I just saw... *yawn* one of them...",
		"Mmhnmnmnmmmh... no, nooo...! Lemme sleep... I don't wanna go to school...",
		"It... *yawn* will show up... sooner or later... *yaaawn*",
	},
	messages = {
		greet = "Mmhmn... eh? Ahm, so what is it... *yawn* Ya here for the {fish}, too? Or are you just here for some... *yawn* {news}?",
	},
	answers = {
		{
			"fish",
			also = { "news", "lake", "shimmer swimmer" },
			text = function()
				if dirty.get() == 1 then
					return "Hmmnfgfhsh... eh - WHAT!! FISH? Where!! Did ya see it? Did ya see a {shimmer swimmer}? This lake ya know, is the one an' only place in the whole world of Tibia where ya can find one!"
				elseif thrown.get() >= CORPSES then
					return {
						"Hmmmgh.... fhsh... what? WHAT? It becomes dirty! All will be dirty! Yes! That's enough! That... that surely... *yawn*... surely will attract the shimmer swimmer... but... I need to rest... at first. To be ready... when ...",
						"...oh but be careful!",
					}
				end
				return {
					"Well, just between the two of us - the {lake} is still crystal clear right now. Ya know, it's TOO CLEAN. That ain't attract no shimmer swimmer, it doesn't. ...",
					"The {lake} needs to be dirtier, filthier, murkier yupp. An' I bet ya don't know the secret, eh? How to get it real dirty? {Corpses}. Loads of {corpses}. Piles of 'em. Throw 'em into the water, eh. You'll see.",
				}
			end,
		},
		{ "corpses", text = "Corpses. Loads of 'em. Throw 'em into the water, eh. You'll see." },
	},
})
