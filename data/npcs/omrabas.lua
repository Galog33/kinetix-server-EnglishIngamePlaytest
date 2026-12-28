local npcHandler = npc("Omrabas", {
	outfit = { item = 3114 },
	says = {
		"Typical. Easy come, easy go.",
		"He will PAY for this... They will ALL pay!",
		"<groan>",
		"If I ever lay hands on him again...",
	},
	messages = {
		greet = "At last, a visitor! Welcome to my... humble abode. {Scroll} or {mission}?",
	},
})

local GHOUL_SNACK, SKELETAL_HAND, HEART, BRAIN = 11467, 9647, 19077, 19078
local EMPTY_FLASK, FULL_FLASK, YELLOWED_BONE = 19085, 19086, 19090
local BONE_KEY, PARCHMENT, COPPER_KEY, CAPE = 19166, 19132, 19173, 19148
local FRAGMENT, TORN_FRAGMENT, SCROLL, SKULL, NAIL_CASE = 18933, 19146, 18934, 19160, 19136
local SMALL_EMERALD, SMALL_RUBY, BLACK_PEARL = 3032, 3030, 3027
local GONG_EXPERIENCE = 1500

local drefia = include("quests/drefia")
local errands = include("quests/errands")

local function step_of(player)
	return drefia.step(player:own())
end

local function at(from, to)
	return function(player)
		local step = step_of(player)
		return step >= from and step <= (to or from)
	end
end

local function goes_to(step)
	return function(player)
		drefia.mark(player:own(), step)
	end
end

-- Gives what is needed again to who has it no longer.
local function hands(...)
	local kinds = { ... }
	return function(player)
		for _, kind in ipairs(kinds) do
			if player:getItemCount(kind) < 1 then
				player:own():hand(kind, 1)
			end
		end
	end
end

-- What he says when greeted or asked for the mission, by step: `text`, which
-- step it leads to, `gives` items of which one is enough, and whether he begins
-- with it himself.
local HANDS = "Ah, young friend, I found a solution! Find me two demonic {skeletal hands}. That should do it. Now run along!"
local HEART_LOST = {
	"I need my heart back. I know where they have hidden it. Too afraid to destroy my beating heart, hah! ...",
	"It is in a dusty amphora in a sealed mass grave in the downmost cellar of my ancient home. The ruins lie to the north at the beach. ...",
	"Crash the amphoras to find my heart, and bring it to me.",
}
local BRAINS = {
	"I will need brains - don't laugh! Ahem. I will need a stimulated brain, to be precise. ...",
	"Use two half-eaten brains with the Brain Heater Machine in the Necromancer halls and bring me the fused, stimulated brain. Now go!",
}
local INTESTINES = {
	"Now that you have shown you've got the brains, I need you to show initiative. ...",
	"I will need something that can be adequately used as intestines. Something alive. Stuff it into this storage flask and return it to me!",
}
local DRAGONSOUL = {
	"Good! Let's not waste time. The first altar you must hallow is the Dragonsoul Altar, at the eastern side of the room. ...",
	"To hallow it, dig out three dragon tears and place them on the altar to appease the dark powers. ...",
	"What? Oh, you'll find some dragon tears near dragon skulls... where? ...",
	"In the Dragonbone Cemetery, OBVIOUSLY! Must I explain EVERYTHING to you? Now go!",
}
local BLOODGONG = {
	"You don't remember? Typical. Well. Let me explain it to you, again. Bloodgong Altar. Anoint it. Blood tincture, yes? ...",
	"You'll need four blood tincture vials. Most blood priests usually carry around a vial or two. ...",
	"Crash one vial on each of the four sacrificial stones at the Bloodgong Altar. Then - are you listening? ...",
	"THEN, toll the Bloodgong Altar to get the dark flows flowing, and return to me. Off with you!",
}
local ASHES = {
	"Please, can't you do one task by yourself for once? Write it down if you forget! Look into your diary or something! ...",
	"Okay, for the last time: you need the ashes from the Ember Chamber that you get when the magic {chalk} reacts with the Shadow Fire. ...",
	"Borrow some magic chalk off a blood priest or shadow pupil, for all I care. ...",
	"Take the sacred ashes, and scatter them on the two Fireglass Altar stones. There! Easy as pie!",
}
local FIRST_PIECE = {
	"I know that one of my former friends joined the blood priests later on. He made it quite high before he was ritually killed. ...",
	"Go find a blood priest you can talk to. Ask him, but subtly. And never tell anyone what the scroll does!",
}
local SECOND_PIECE = {
	"Hah, developed a taste for it, have you? I believe the next scroll piece was hidden somewhere, my old friend being of a somewhat distrustful nature. ...",
	"The scent may not be lost, though - ask a shadow pupil if he can help - but be careful. ...",
	"Those shadow pupils are - strange. Try to find one who will answer and not kill you!",
}
local THIRD_PIECE = {
	"Good! As you can imagine, I had a scroll piece, too. I hid it in my old quarters, northwest of the library. ...",
	"The door is magically sealed. Use this copper key with it to get inside. ...",
	"Beneath one of the chests is a secret stash, under a loose stone tile. The scroll piece should be inside. Off you go.",
}
local FOURTH_PIECE = {
	"Hahah, eager for it, I like that! ...",
	"One piece stayed in the hands of a beautiful priestess. ...",
	"As they never throw anything away that looks like an incantation - you get my drift. Find out where they still keep it! ...",
	"Oh, one more thing! They only talk to you when you look like a fellow summoner. It's dangerous to go without a cape. Use this.",
}
local FIFTH_PIECE = {
	"That's the spirit! Speaking of which, you will have to look for a White Shade ...",
	"That's a ghost, in case you don't know. Goes by name of... Zarifan, if I recall correctly. ...",
	"His grave is somewhere to the south, somewhere deeper. And he only reacts to magic words. ...",
	"Err... it's embarrassing... the magic words are <mumble> <mumble> <ahem> ...",
	"'Friendship lives forever.' Silly, really. Untrue, as well. ...",
	"Anyway, say those three words - don't make me repeat them - and the old softie will tell you where the scroll is. Pathetic.",
}
local LAST_RITE = {
	"Then let's go. Take my skull and the incantation scroll to the working station in the fiveserrated room ...",
	"Where the lava flows and the southern legs of the room meet. Place the Skull on the sacrificial stone and use the scroll ...",
	"AND I shall be made whole, and YOU shall be RICH!",
}

local TELLS = {
	[1] = { hello = true, text = "Ah hello, young friend! Did you bring me two ghoul snacks as requested?" },
	[2] = { hello = true, to = 3, text = HANDS },
	[3] = { hello = true, text = "Ah hello again! You look as if you could, er, lend me a hand or two? Yes?" },
	[4] = { to = 5, text = HEART_LOST },
	[5] = { text = HEART_LOST },
	[6] = {
		hello = true,
		text = {
			"Yes? You have it? You what? Not in the amphoras? You picked it off someone else?!? ...",
			"Well, the important thing is that you have it. Let's see if it's still in good shape. {Give} it to me.",
		},
	},
	[7] = { to = 8, text = BRAINS },
	[8] = { text = BRAINS },
	[9] = {
		hello = true, text = "Yes, yes, hello. Tell me if you {lost} something. If not, do you have that stimulated brain with you?",
	},
	[10] = { to = 11, gives = { EMPTY_FLASK }, text = INTESTINES },
	[11] = { gives = { EMPTY_FLASK }, text = INTESTINES },
	[12] = { hello = true, text = "Hello, hello. Let's come to the point - did you find me some intestines?" },
	[13] = {
		text = {
			"Good. As you may have gathered, the body parts you brought need to be assembled to form a whole body. ...",
			"This will happen through a necromantic ritual that we - or rather, you - now have to prepare. ...",
			"In a first step, it will involve retrieving specific artefacts of dark magic and hallowing the altars of the dark powers with them. ...",
			"After that, you will have to speak an ancient incantation to animate the body and fuse my soul within. ...",
			"But first things first. Are you ready to {undertake} the hallowing of the five altars?",
		},
	},
	[14] = { text = DRAGONSOUL },
	[15] = { hello = true, text = "Ah hello! Well done there, I felt the old powers settling down. Now, {ready} to hallow the next altar?" },
	[17] = {
		hello = true,
		text = {
			"Are you still here? Come on, let's not laze about, go to the Gardens of Night - where? ...",
			"East of the Necromancer Halls, you can't miss it, just look for a lot of dark and white sand, dried trees, and priestesses! ...",
			"Or got a {problem} with finding bones? Hah!",
		},
	},
	[20] = {
		hello = true,
		text = {
			"Ah, welcome, welcome! I felt that one! The Dark Lord is pleased with the gift you brought, so now we can proceed with everything as planned. ...",
			"If it had gone wrong though, he would have had your guts for gart... er... well, here you are, so - ready to get some {blood} flowing?",
		},
	},
	[23] = { hello = true, text = BLOODGONG },
	[24] = { hello = true, text = BLOODGONG },
	[25] = {
		hello = true, to = 26, experience = GONG_EXPERIENCE,
		text = {
			"Ah, it is invigorating to fell the dark flows, rushing through Drefia, once again! Capital. This has earned you a reward. ...",
			"Now, the next mission awaits, {yes}?",
		},
	},
	[26] = { text = "Now, the next mission awaits, {yes}?" },
	[27] = { hello = true, text = ASHES },
	[28] = { hello = true, text = ASHES },
	[29] = {
		hello = true,
		text = {
			"Ah, finally. Exceptional! Don't you feel the earth awakening to our call? No? Oh. ...",
			"Anyway, you succeeded in hallowing the Fireglass Altar! Only one altar remains to be hallowed! Shall we {proceed}?",
		},
	},
	[31] = {
		hello = true,
		text = {
			"Hello. You did not find the trapdoor? ...",
			"Just go as deep as you can in the eastern caves, until you find a lot of liches, ruins, and a trapdoor. ...",
			"Open it with the {bone} key, and use the {parchment}. Simple!",
		},
	},
	[32] = {
		hello = true,
		text = {
			"Hello. So you found the cache. Yes, those are the correct {candles}. ...",
			"Now place them before the statues of the Shadowthrone Altar. Then come back to me for the incantation.",
		},
	},
	[33] = {
		hello = true, to = 34,
		text = {
			"Yes! YES! I have felt that! The altars are alive again! Well done! ...",
			"We are close now. Only one important thing remains: the incantation itself. We need the {scroll} for that.",
		},
	},
	[35] = { text = FIRST_PIECE },
	[42] = { hello = true, text = "Yes? Do you have the {scroll} piece?" },
	[43] = { to = 44, text = SECOND_PIECE },
	[44] = { text = SECOND_PIECE },
	[50] = { hello = true, text = "Ah, hello! I take it you have the next {scroll} piece for me, {yes}?" },
	[51] = { to = 52, gives = { COPPER_KEY }, text = THIRD_PIECE },
	[52] = { gives = { COPPER_KEY }, text = THIRD_PIECE },
	[57] = { hello = true, text = "Hello - what? You have the {scroll} piece, you say?" },
	[58] = { to = 59, gives = { CAPE }, text = FOURTH_PIECE },
	[59] = { gives = { CAPE }, text = FOURTH_PIECE },
	[60] = { gives = { CAPE }, text = FOURTH_PIECE },
	[68] = { hello = true, text = "Hello, young apprentice. Do you have that {scroll} piece from the priestess?" },
	[69] = { to = 70, text = FIFTH_PIECE },
	[70] = { text = FIFTH_PIECE },
	[71] = { hello = true, text = "Welcome, welcome! Finally! The last {scroll} piece.... you do have it, haven't you?" },
	[72] = { hello = true, text = "Don't keep me waiting. The last scroll piece - were you able to {restore} it?" },
	[73] = { text = "Ready for the really final task?" },
	[74] = { gives = { SCROLL, SKULL }, text = LAST_RITE },
	[75] = {
		hello = true, to = 76, reward = NAIL_CASE,
		text = {
			"It failed! IT FAILED! WHY? What have you done! This must be your fault! ...",
			"You... did... that was a recipe for chicken soup! No wonder the scroll failed! Now... all is lost ...",
			"<sobs drily> I never want to see you again! You and your dirty gravedigger hands! Take this, you ungrateful, useless, imbecile... human! ...",
			"Now... get out! And never, ever, dare come back! You ruined EVERYTHING!",
		},
	},
}

local function tell(player)
	local told = TELLS[step_of(player)]
	local own = player:own()
	if told.to then
		drefia.mark(own, told.to)
	end
	if told.gives then
		hands(unpack(told.gives))(player)
	end
	if told.reward then
		own:hand(told.reward, 1)
	end
	if told.experience then
		own:gain_experience(told.experience)
	end
	return told.text
end

npcHandler:setCallback(CALLBACK_GREET, function(_, player)
	local told = TELLS[step_of(player)]
	npcHandler:setMessage(MESSAGE_GREET, told and told.hello and tell(player) or "At last, a visitor! Welcome to my... humble abode. {Scroll} or {mission}?")
	return true
end)

-- What he takes at a step, for any of the words.
local function takes(step, words, given)
	local lines, action = {}, given.action
	given.action = function(player)
		drefia.mark(player:own(), step + 1)
		if action then
			action(player)
		end
	end
	for _, line in ipairs(errands.deal(given)) do
		if line[1] == "yes" then
			local holds = line.when
			line[1], line.also = words[1], words[2] and { unpack(words, 2) }
			line.when = function(player)
				return step_of(player) == step and (not holds or holds(player))
			end
			lines[#lines + 1] = line
		end
	end
	npcHandler:answers(lines)
end

takes(1, { "yes" }, {
	takes = { { GHOUL_SNACK, 2 } }, missing = "You don't have two ghoul snacks.",
	thanks = "Splendid! What? They're half gnawed! There are no hands! Hrmmm. Let me think of a solution. Ask me for a new {mission}.",
})
takes(3, { "yes" }, {
	takes = { { SKELETAL_HAND, 2 } }, missing = "You don't have two demonic skeletal hands.",
	thanks = "Yes. Those will be adequate. Talk to me again if you want to continue with your next {mission}.",
})
takes(6, { "give", "yes" }, {
	takes = { { HEART, 1 } }, missing = "You don't have my heart.",
	thanks = "Ah... <sighs> Very good. Just say the word when you are ready for the next {mission}.",
})
takes(9, { "yes" }, {
	takes = { { BRAIN, 1 } }, gives = { { SMALL_EMERALD, 2 } }, missing = "You don't have the brain.",
	thanks = "Ah, very nice specimen. Good. Here is a token of my gratitude. Now, ready to take on the next {mission}?",
})
takes(12, { "yes" }, {
	takes = { { FULL_FLASK, 1 } }, missing = "You don't have my intestine.",
	thanks = {
		"Ah... interesting. A snake? Not bad, not bad at all. ...",
		"Right. Now, we need to waken the old powers through ritual. Let me know when you are ready for this {mission}.",
	},
})
takes(42, { "yes", "scroll" }, {
	takes = { { FRAGMENT, 1 } }, missing = "You don't have my scroll.",
	thanks = "This is it! This is it! Well done, well done! And now, on to the {next} scroll piece, {yes}?",
})
takes(50, { "yes", "scroll" }, {
	takes = { { FRAGMENT, 1 } }, gives = { { SMALL_RUBY, 1 } }, missing = "You don't have my scroll.",
	thanks = "Indeed it is! The second scroll piece! Splendid! Here you go - for your trouble. And now, on to the {next} scroll piece, {yes}?",
})
takes(57, { "yes", "scroll" }, {
	takes = { { FRAGMENT, 1 } }, gives = { { BLACK_PEARL, 3 } }, missing = "You don't have my scroll.",
	thanks = {
		"Oh, praise the Dark Lord! It is my scroll piece! Give it here! You can have this instead. ...",
		"Ahh, that feels GOOD. Now, only two pieces left to hunt down! On to the {next} scroll piece, yes?",
	},
})
takes(68, { "yes", "scroll" }, {
	takes = { { FRAGMENT, 1 } }, missing = "You don't have my scroll.",
	thanks = {
		"Ahhh, capital, capital. Good girl for keeping it for me. I'll take back my cape now, thank you. ...",
		"Now - the final part of the scroll! Ready to go retrieve it?",
	},
	action = function(player)
		player:own():end_disguise()
		player:own():take(CAPE, 1)
	end,
})
takes(72, { "restore", "yes" }, {
	takes = { { FRAGMENT, 1 } }, missing = "You don't have my scroll.",
	thanks = {
		"I knew it! I knew I had made a copy! Oh, I am so clever! ...",
		"Now, watch this. <mumbles darkly> THERE. THE COMPLETE INCANTATION SCROLL. ...",
		"You have done well. Only one thing remains, and you shall be rich beyond your dreams. {Ready} for the really final task?",
	},
})

local function lost(kind, step)
	return function(player)
		return step_of(player) == step and player:getItemCount(kind) < 1
	end
end

local function again_from(step)
	return function(player)
		drefia.go_back(player:own(), step)
	end
end

npcHandler:answers({
	-- What he asks for, in his words.
	{
		"mission", when = at(0),
		text = "Hmm. You could be of assistance, I presume. I need several body parts. I will reward you adequately. Interested?",
		yes = {
			action = goes_to(1), reset = true,
			text = {
				"Very sensible of you. I will pay you handsomely for your help. ...",
				"All you have to do is fetch diverse fresh body parts and then prepare the resurrection ritual. Nothing out of the ordinary. ...",
				"First, I need two arms. Ghouls usually carry some as a snack. Two ghoul snacks should not be hard to get! Return when you have them.",
			},
		},
	},
	{ "skeletal hand", also = { "skeletal hands" }, text = "What? Hack some off from a demon skeleton, of course! Now get moving." },
	-- ASSUMED(15.40): what he answers to who lost something.
	{ "lost", when = lost(HEART, 6), action = again_from(5), text = HEART_LOST },
	{ "lost", when = lost(BRAIN, 9), action = again_from(8), text = BRAINS },
	{ "undertake", also = { "yes" }, when = at(13), action = goes_to(14), text = DRAGONSOUL },
	{
		"ready", also = { "yes", "mission" }, when = at(15, 16), action = goes_to(17),
		text = {
			"I expected no less. Next is the Bonemarrow Altar, where the Dark Lord feasts upon the hallowed bones of...err. ...",
			"Ahem. Just take a yellowed bone or big bone, and hallow it - you don't know how? ...",
			"Huh. To HALLOW a yellowed bone, use it with one of the hallowed bonepiles in the Gardens Of Night. There are always bones around there - or were, in my days. ...",
			"Then, place the hallowed bone on the firebasin of the Bonemarrow Altar so the Dark Lord can consume it and grants us his power. Return to me after that.",
		},
	},
	{
		"problem", when = at(17), action = hands(YELLOWED_BONE),
		text = "What? No bones around you say? Hrmmm. Wait. Check the skull heap here - that's right - hah! There! Now get to work!",
	},
	{
		"blood", also = { "yes", "mission" }, when = at(20, 21), action = goes_to(22),
		text = {
			"Yes, I said blood. Important ingredient in necromantic rituals, usually. ...",
			"You need to spill some vials of blood tincture for this task. Probably means killing blood priests to get those vials. {Ready} to do this?",
		},
	},
	{
		"ready", also = { "yes", "mission", "blood" }, when = at(22), action = goes_to(23),
		text = {
			"Ah, I knew you were a sturdy fellow! Necromancer material if ever I saw one! ...",
			"Well then, the next task is to anoint the Bloodgong Altar. This will animate the dark flows we need for the ritual. ...",
			"You need to spill a vial of blood tincture on each of the four sacrifical stones of the altar in order to anoint them. ...",
			"Then, toll the Bloodgong north of the sacrificial stones to set the dark flows going. Return to me after that.",
		},
	},
	{
		"yes", when = at(26), action = goes_to(27),
		text = {
			"Excellent. To bind the earthly powers, we, I mean you, must worship at the Fireglass Altar. ...",
			"This means scattering sacred ashes from the Ember Chamber on the sacrificial stones of the Fireglass Altar. ...",
			"To gather the sacred ashes, you have to use magic chalk with the Shadow Fire in the Ember Chamber. ...",
			"Gather the resulting ashes from the Shadow Hearth, and scatter them on the Fireglass Altar's sacrificial stones. Then return here.",
		},
	},
	{
		"chalk", when = at(27, 28),
		text = {
			"Really, you need to be told the simplest things! I'm astonished you can find your own backside without help. LISTEN: ...",
			"Magic chalk is usually carried around in a pocket by a blood priest, blood hand or shadow pupil. Pry it from their cold dead hands if you must! Now go!",
		},
	},
	{
		"proceed", also = { "yes" }, when = at(29, 30),
		action = function(player)
			goes_to(31)(player)
			hands(BONE_KEY, PARCHMENT)(player)
		end,
		text = {
			"<reverential> The final altar that remains to be hallowed... the Shadowthrone. ...",
			"Only a candle made of human tallow placed before each shadow statue in the right order, will awaken it. ...",
			"I say, are you sick? Human tallow candles are a perfectly good tool - don't look at me like that! Be professional about this, will you? ...",
			"I have some candles hidden deep down in the lich caves, east of here. Here's the key that opens the trapdoor to the cache. ...",
			"And take this parchment. Identify the right candles with it, take three with you and place one in front of the three shadowthrone statues, starting counterclockwise. Now go!",
		},
	},
	{
		"bone", when = lost(BONE_KEY, 31), action = hands(BONE_KEY),
		text = "You lost my bone key. Well, that's just like you. Take the spare key. AND DON'T LOSE IT this time.",
	},
	{
		"bone", when = at(31),
		text = "That key you are holding there. Use it to open the trapdoor that leads to my candle cache. And be quick about it!",
	},
	{
		"parchment", when = lost(PARCHMENT, 31), action = hands(PARCHMENT),
		text = "LOST the parchment? What did you do, use it as a handkerchief? <grumble> ...Here. Now go!",
	},
	{ "parchment", when = at(31), text = "THAT parchment? You still have it, so go now!" },
	{
		"candles", also = { "candle" }, when = at(32),
		action = function(player)
			again_from(31)(player)
			local own = player:own()
			drefia.mark(own, "Mission32a", 0)
			drefia.mark(own, "Mission32b", 0)
			hands(BONE_KEY, PARCHMENT)(player)
		end,
		text = "You... what? How can you so careless and still be alive?! Okay - let's start ALL OVER again. Go back to my candle cache and identify candles!",
	},
	{
		"scroll", also = { "mission" }, when = at(34),
		text = {
			"Well, it is a rather long story. The short version: I had friends - no need to snigger. ...",
			"We were five highly brilliant dark summoners. We joined our forces to find the scroll of Youth and Life Eternal. ...",
			"But when we finally found it after years of toiling and danger, we quarreled over who could have it. The scroll tore. ...",
			"We each retained one piece of the scroll. Well, that was a long time ago. ...",
			"But I think I have a clue where we can find the first piece of the scroll. Would you go looking?",
		},
		yes = {
			action = goes_to(35), reset = true,
			text = { "Superb! You won't regret this. I will reward you beyond your wildest dreams! ...", unpack(FIRST_PIECE) },
		},
	},
	-- The torn piece is his to look at: it stays with who found it.
	{
		"yes", also = { "scroll" }, action = goes_to(72),
		when = function(player)
			return step_of(player) == 71 and player:getItemCount(TORN_FRAGMENT) >= 1
		end,
		text = {
			"I am so excited! Finally, we - wait. What is this? That... is not the complete scroll piece. ...",
			"I don't care what you say! This is a disaster! We need a complete scr - wait. I have an idea. ...",
			"There must be a copy or something in my old library. Something to use with the scroll, to find the missing words. ...",
			"There must be. Go look there. Next to the fiveserrated room, a small library. Go go go!",
		},
	},
	{ "yes", also = { "scroll" }, when = at(71), text = "You don't have my scroll." },
	{
		"ready", also = { "yes" }, when = at(73), text = LAST_RITE,
		action = function(player)
			goes_to(74)(player)
			hands(SCROLL, SKULL)(player)
		end,
	},
	{
		"mission", also = { "yes", "next", "scroll" }, text = tell,
		when = function(player)
			return TELLS[step_of(player)] ~= nil
		end,
	},
	{ "", text = "Typical. Easy come, easy go." },
})
