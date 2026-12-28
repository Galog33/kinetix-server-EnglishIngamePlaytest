local hunting, talk = include("quests/hunting_tasks"), include("quests/hunting_talk")

local npcHandler = npc("Lugri", {
	job = "trader",
	outfit = { look = 145, head = 132, body = 114, feet = 38, addons = 3 },
	messages = {
		greet = "What is it that you {want}, |PLAYERNAME|?",
		farewell = "Bye.",
		walkaway = "Bye.",
	},
	answers = {
		{ "necromants nectar", text = "That's none of your business!" },
		{ "the first dragon", text = "So many claimed to have found and slain him but they had nothing to prove it." },
		{ "pits of inferno", text = "After the ruthless seven conquered it, it's again a holy place for the followers of the dark path." },
		{ "ruthless seven", text = "Infernatil, Pumin, Verminor, Tafariel, Apocalypse, Bazir and Ashfalor." },
		{ "how are you", text = "Fine, thank you for asking - I mean - I revel in the rising tide of evil and darkness that is engulfing this land, and I am loving every minute of it!" },
		{ "archdemons", text = "The demons are powerful followers of Zathroth. Their leaders are known as the ruthless seven." },
		{ "infernatil", text = "The incendiary of hell." },
		{ "apocalypse", text = "It is said even speaking its TRUE name will bring total destruction upon you! <takes a step back from you>" },
		{ "excalibug", text = "It's existence is just a lie to inspire hope and bravery in the hearts of the followers of good." },
		{ "ferumbras", text = "He is one of Zathroth's most devoted followers and wields special powers, given to him by the Dark One." },
		{ "tibiasula", text = "Zathroth took her life, recoginzig it was necessary for the process of creation." },
		{ "kingsday", text = "Oh please. Leave me alone with that rubbish." },
		{ "monsters", text = "They are a challenge to sift the chaff from the wheat." },
		{ "divorces", text = "Spreading anguish and divorcing couples are fun leisure activities. Are you married, you fool?" },
		{ "darkness", text = "The glorious Gods of Darkness are Zathroth, Fafnar, Brog, Urgith, and the Archdemons. May they be praised!" },
		{ "zathroth", text = "Zathroth represents the true and unbound power of magic. He is the keeper of Great Secrets." },
		{ "verminor", text = "Ah, the Plaguelord." },
		{ "tafariel", text = "She is the Mistress of the Damned! Rewarding or torturing, it is the same for her victims!" },
		{ "ashfalor", text = "The right hand of Urgith. The general of the Undead Hordes." },
		{ "elements", text = "The Elements are Tibia, Sula, Air and Fire." },
		{ "citizen", text = "The people of Tibia are sheep, so be smart and strong enough to become their wolf." },
		{ "goshnar", text = "The necromant king was only defeated by the nightmare knights due to a bad twist of fate." },
		{ "bastesh", text = "Bastesh is so afraid that she hides in the depth of the seas." },
		{ "people", text = "The people of Tibia are sheep, so be smart and strong enough to become their wolf." },
		{ "priest", text = "I'm a servant of the only true God - Zathroth. As such I can also carry out divorces. Just in case you're interested." },
		{ "fafnar", text = "Fafnar is the power of the sun. She burns the weak to ashes." },
		{ "urgith", text = "Urgith is the master of the undead. The Bonemaster is also patron of damned souls." },
		{ "fardos", text = "Fardos is the creator. He is a helpless watcher whose 'creation' is far more then he bargained for." },
		{ "crunor", text = "Crunor is the God of nature, of plants and trees ... and plants and trees are there to be stomped upon and burnt!" },
		{ "nornur", text = "Nornur claims to be a God of Fate without even understanding the ways of fate at all." },
		{ "tibia", text = "The world of Tibia is there to be taken by the strongest. When the time is right, it will fall like an overripe plum..." },
		{ "fight", text = "Life is an eternal fight!" },
		{ "pumin", text = "He is the Lord of Despair." },
		{ "bazir", text = "He is the Great Deciver, the Lord of Lies." },
		{ "light", text = "The so-called Gods of Good are Fardos, Uman, the Elements, Suon, Crunor, Nornur, Bastesh, Kirok, Toth, and Banor." },
		{ "kirok", text = "Kirok, the Mad One, is the patron of scientists and jesters, more a nuisance than a God." },
		{ "banor", text = "Banor isn't a God at all, merely one of their tools. Is it not stupidity to worship a tool?" },
		{ "name", text = "My name is Lugri." },
		{ "time", text = "Who cares?" },
		{ "news", text = "You will soon see the 'news' with your own eyes, so be watchful! <chuckle>" },
		{ "king", text = "This puny king is no threat for our master's plans." },
		{ "life", text = "Life is war. It's about survival of the fittest." },
		{ "slay", text = "The weak have to be slain by the strong!" },
		{ "heal", text = "Your wounds are your problem, not mine." },
		{ "gods", text = "The gods of darkness give us the chance to reach our whole potentials, the gods of good want to capture us in eternal stasis!" },
		{ "evil", text = "The glorious Gods of Darkness are Zathroth, Fafnar, Brog, Urgith, and the Archdemons. May they be praised!" },
		{ "brog", text = "Brog, the Raging One, the Great Destroyer, the Berserker of Darkness ... he has many names, but each inspires fear in the prudent." },
		{ "good", text = "The so-called Gods of Good are Fardos, Uman, the Elements, Suon, Crunor, Nornur, Bastesh, Kirok, Toth, and Banor." },
		{ "uman", text = "Uman is a jealous keeper of magic. He shares only fragments of his knowledge with the mortals. To be strong one must take, not wait to be given, with Gods like that!." },
		{ "suon", text = "Suon is one of the suns of our world. He gives his light mindlessly to the weak and the strong alike." },
		{ "toth", text = "Toth is just the undertaker for the other 'gods of good'." },
		{ "sula", text = "Sula is just the mindless elemental power of water." },
		{ "fire", text = "Fire is just a mindless elemental force." },
		{ "job", text = "I am a priest of Zathroth, the bringer of dark secrets." },
		{ "air", text = "Air is just a mindless elemental force." },
	},
})

local OUTFIT = "U7_8.WizardOutfits"

-- The four sacrifices for the skull, one after the other.
local sacrifices = {
	{ "shield", 3436, "a medusa shield", "Good. I accept your sacrifice. The second sacrifice I require from you is a dragon scale mail. Bring it to me and do give it happily." },
	{ "mail", 3386, "a dragon scale mail", "Good. I accept your sacrifice. The third sacrifice I require from you are crown legs. Bring them to me and do give them happily." },
	{ "legs", 3382, "crown legs", "Good. I accept your sacrifice. The last sacrifice I require from you is a ring of the sky. Bring it to me and do give it happily." },
	{
		"ring", 3006, "a ring of the sky",
		"Good. I accept your sacrifice. You have proven that you are a true follower of Zathroth and do not hesitate to sacrifice worldly goods. Thus, I will reward you with this headgear.",
	},
}

npcHandler:answers({
	{
		"outfit", also = { "addon" },
		when = function(player)
			return player:own():quest(OUTFIT) < 1
		end,
		text = "This skull shows that you are a true follower of Zathroth and the glorious gods of darkness. Are you willing to prove your loyalty?",
		yes = {
			text = "It will be a hard task which requires many sacrifices. Do you still want to proceed?",
			yes = {
				reset = true,
				text = "Good decision, |PLAYERNAME|. Your first sacrifice will be a medusa shield. Bring it to me and do give it happily.",
				action = function(player)
					player:setStorageValue(Storage.Quest.U7_8.WizardOutfits, 1)
					player:setStorageValue(Storage.OutfitQuest.DefaultStart, 1)
				end,
			},
			no = "Then no.",
		},
		no = "Then no.",
	},
})
for number, row in ipairs(sacrifices) do
	npcHandler:answers({
		{
			row[1],
			when = function(player)
				return player:own():quest(OUTFIT) == number
			end,
			text = ("Is it your true wish to sacrifice %s to Zathroth?"):format(row[3]),
			yes = {
				reset = true,
				text = function(player)
					if not player:removeItem(row[2], 1) then
						return "You don't have it..."
					end
					player:own():set_quest(OUTFIT, number + 1)
					if number == #sacrifices then
						player:addOutfitAddon(145, 2)
						player:addOutfitAddon(149, 2)
						player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
					end
					return row[4]
				end,
			},
			no = "Then no.",
		},
	})
end

local task = hunting.others.necromancers
npcHandler:answers(talk.about(task, {
	asks = {
		"What? Who are you to imply I need help from a worm like you? ...",
		"I don't need help. But if you desperately wish to do something to earn the favour of Zathroth, feel free. Don't expect any reward though. ...",
		"Do you want to help and serve Zathroth out of your own free will, without demanding payment or recognition?",
	},
	agrees = {
		"You do? I mean - wise decision. Let me explain. By now, Tibia has been overrun by numerous followers of different cults and beliefs. The true Necromancers died or left Tibia long ago, shortly after their battle was lost. ...",
		"What is left are mainly pseudo-dark pretenders, the old wisdom and power being far beyond their grasp. They think they have the right to tap that dark power, but they don't. ...",
		"I want you to eliminate them. As many as you can. All of the upstart necromancer orders, and those priestesses. And as I said, don't expect a reward - this is what has to be done to cleanse Tibia of its false dark prophets.",
	},
	declines = "Then no.",
	busy = "Come back when you have slain 4000 necromancers and priestesses!",
	done = function(player)
		return {
			("You've slain a mere %d necromancers and priestesses. Still, you've shown some dedication. Maybe that means you can kill one of those so-called 'leaders' too. ..."):format(hunting.kills(player:own(), task)),
			"Deep under Drefia, a necromancer called Necropharus is hiding in the Halls of Sacrifice. I'll place a spell on you with which you will be able to pass his weak protective gate. ...",
			"Know that this will be your only chance to enter his room. If you leave it or die, you won't be able to return. We'll see if you really dare enter those halls.",
		}
	end,
	to = 1,
	back = {
		"Hrm. So you had the guts to enter that room. Well, it's all fake magic anyway and no real threat. ...",
		"What are you looking at me for? Waiting for something? I told you that there was no reward. Despite being allowed to stand before me without being squashed like a bug. Get out of my sight!",
	},
	back_to = 4,
}))
npcHandler:answers(talk.about(task, {
	from = { 4 }, state = 3, needs = task.again,
	asks = "You can't live without serving, can you? Although you are quite annoying, you're still somewhat useful. Continue killing Necromancers and Priestesses for me. 1000 are enough this time. What do you say?",
	agrees = "Good. Then go.", declines = "Then no.",
	busy = "Come back when you have slain 1000 necromancers and priestesses!",
	done = "Good job!", to = 4, pays = "done",
}))
