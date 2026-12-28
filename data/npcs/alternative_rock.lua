local SOUL_NET = 14020

npc("Alternative Rock", {
	outfit = { item = 13414 },
	still = true,
	says = { "Heeey there.", "Wanna talk?", "How are you?" },
	answers = {
		{
			"help",
			text = "Evil spirits have taken the spawn of the creatures down there. A net could catch them, if someone was quick enough to clean every pile. Would you try?",
			yes = {
				reset = true,
				text = function(player)
					if player:own():carries(SOUL_NET) > 0 then
						return "You already have a net. Use it on the glowing piles, east of the statue and up the ramp."
					end
					player:own():hand(SOUL_NET)
					return "Take this soul net. Use it on every glowing pile before the first one is taken again."
				end,
			},
			no = "Then the spirits will stay.",
		},
	},
})
