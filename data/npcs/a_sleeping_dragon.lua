local emperor, dream = include("quests/emperor"), include("quests/dragon_dream")

local SPIRITUAL_CHARM = 10343

local npcHandler = npc("A Sleeping Dragon", {
	job = "sailor",
	outfit = { item = 168 },
	still = true,
})

npcHandler:setCallback(CALLBACK_GREET, function(_, creature)
	if emperor.at(Player(creature):own()) == 27 then
		npcHandler:setMessage(MESSAGE_GREET, "ZzzzZzzZz...chrrr...")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Greetings, {wayfarer}.")
	end
	return true
end)

npcHandler:answers(dream.answers(function(player)
	player:achieve("Wayfarer")
	emperor.set(player, {
		Questline = 28,
		Mission09 = 2,
		-- Now one may go back for supplies, and return for a scale.
		["TeleportAccess.Zizzle"] = emperor.FOR_A_SCALE,
	})
end))
npcHandler:answers({
	emperor.step({
		from = 27,
		word = "solosarasatiquarium",
		when = function(player) return emperor.get(player, "InterdimensionalPotion") == 1 end,
		says = {
			"Dragon dreams are golden. ...",
			"A broad darkness surrounds you as if a heavy curtain is closing before your eyes. After what seems like minutes of floating through emptiness, you get the feeling as if a hole opens in the dark before you. ...",
			"The hole grows larger, you cannot close your eyes. An unimaginable black. Deeper and darker than any nothingness you could possibly imagine drags you into it. ...",
			"You feel as if you cannot breathe anymore. The very second you let loose of your consciousness, you sense all heaviness around you lifted. ...",
			"You dive into an ocean of emerald light. Feeling like born anew the colour around you is almost overwhelming. Countless objects of all shapes and sizes are dashing past you. Racing against each other, millions are clashing in the distance. ..",
			"The loudness of the gargantuan spectacle around you bursts your hearing, yet you absorb all the sounds around you. ...",
			"As several large obstacles move aside directly in front of you, an intense bright centre leaps into your view. Though you cannot perceive how fast you are, your pace seems too slow. ...",
			"Ever decelerating, you ultimately approach a middle in this chaos of tones of green. ...",
			"As you come closer to it, yellowish shades of orange embrace you, softer shapes emerge and you almost forget the mayhem before. In warm comfort you see what lies in the heart of it all. ...",
			"A majestic dragon in his sleep is surrounded by what seems the warmth and energy of a thousand suns. The tranquillity of its sight makes you smile gently. ...",
			"You feel a perfect mixture of joy, compassion and sudden peacefulness. Bright xanthous impressions of topaz, orange and white welcome you at the final halt of your journey. ...",
			"Dragon dreams are golden. ...",
			dream.HELP,
		},
		run = dream.begins,
	}),
	emperor.step({
		from = 28,
		word = "wayfarer",
		says = "I call you the wayfarer. You travelled through my dreams. You ultimately freed my mind. My mind accepted you and so will I.",
	}),
	emperor.step({
		from = 28,
		says = {
			"Aaaah... free at last. Hmmm. ...",
			"I assume you need to get through the gate to reach the evildoer. I can help you if you trust me, wayfarer. I will share a part of my mind with you which should enable you to step through the gate. ...",
			"This procedure may be exhausting. Are you prepared to receive my key?",
		},
		yes = {
			text = {
				"SAETHELON TORILUN GARNUM. ...",
				"SLEEP. ...",
				"GAIN. ...",
				"RISE. ...",
				"The transfer was successful. ...",
				"You are now prepared to enter the realm of the evildoer. I am grateful for your help, wayfarer. Should you seek my council, use this charm I cede to you. For my spirit will guide you wherever you are. May you enjoy a sheltered future, you shall prevail.",
			},
			reset = true,
			action = emperor.moves({
				to = 29,
				sets = { Mission10 = 1 },
				run = function(player) player:hand(SPIRITUAL_CHARM, 1) end,
			}),
		},
	}),
})
