local yalahar = include("quests/yalahar")
local PALIMUTH, AZERUS = yalahar.PALIMUTH, yalahar.AZERUS

local FORMULA, GHOST_CHARM, CHARGED_CHARM = 8818, 8822, 8827
local FOOD = 1 -- of MatrixState, see scripts/quests/yalahar.lua

npc("Yalahari", {
	job = "sailor",
	outfit = { look = 309, head = 38, body = 88, legs = 88, feet = 115 },
}):answers({
	yalahar.step({
		from = 17,
		says = {
			"With all the coming and going of strangers here, it would be quite tedious to explain everything again and again. So we have written a manifesto. ...",
			"Grab a copy from the room behind me. Let's talk about your further career in our ranks once you've read it.",
		},
		to = 18,
		sets = { Mission03 = 3, NotesAzerus = 0 },
	}),
	yalahar.step({
		from = 18,
		says = {
			"I'm mildly impressed by your previous deeds in our service. So I'm willing to grant you some more important {missions}. ...",
			"If you please us, a life of luxury as an important person in our city is ensured. If you fail, you will be replaced by someone more capable than you. ...",
			"So if you are up for a challenge, ask me for a {mission}.",
		},
		when = function(player)
			return yalahar.get(player, "NotesAzerus") == 1
		end,
		to = 19,
	}),
	yalahar.step({
		from = 19,
		says = {
			"The former alchemist quarter was struck by even more disasters than the rest of the city. Fires, explosions, poisonous fumes - all sorts of catastrophes. ...",
			"The worst plague, however, are unknown diseases that have spread in this quarter and eradicated any human population. We must stop it before other quarters are afflicted. We already identified certain carriers responsible for spreading the plague. ...",
			"It will be your task to eliminate them. This spell will protect you from becoming infected yourself. Enter the alchemist quarter and kill the three plague carriers, and at best anything else you might find there. ...",
			"Even more important, retrieve the last research notes that the local alchemists made before the plague killed them. They might be the key for a cure or something else. ...",
			"At least we have to make sure that these scientists did not die in vain, and honour their researches. So please bring us these research notes. ...",
			"Also, I will inform the guards that you are allowed to pass the centre gate to the alchemist quarter. Just use the gate mechanism to pass.",
		},
		to = 20,
		sets = { Mission03 = 4 },
	}),
	yalahar.step({
		from = 21,
		says = "So you have killed the plague carriers. Have you also retrieved the research papers?",
		when = function(player)
			return yalahar.get(player, "AlchemistFormula") >= 1
		end,
		yes = {
			text = "Impressive indeed! Someone with your skills will quickly raise in our ranks of helpers. You have great potential, and if you are up for further missions, just ask for them.",
			reset = true,
			when = function(player)
				return player:own():carries(FORMULA) > 0
			end,
			action = yalahar.moves({
				to = 22,
				sets = { Mission03 = 6 },
				helps = AZERUS,
				run = function(player)
					player:take(FORMULA, 1)
				end,
			}),
		},
		no = {
			text = {
				"Hm, no sign of any notes you say? That's odd - odd and a bit suspicious. I doubt you have tried hard enough. ...",
				"There are only a few chances to impress us. For those who please us great rewards are in store. If you fail though, you might lose more than you can imagine.",
			},
			reset = true,
			action = yalahar.moves({ to = 22, sets = { Mission03 = 6 }, helps = PALIMUTH }),
		},
	}),
	yalahar.step({
		from = 22,
		says = {
			"We surely cannot allow some underworld kingpin to rule a significant part of the city. Although, I have to admit that his firm grip on the former trade quarter might be useful. ...",
			"I expect you to fight your way through his minions and to show him that we are determined and powerful enough to retake the quarter, if necessary by force. Talk to him after killing some of his henchmen. ...",
			"I'm sure he'll understand that he will succumb to a greater power. That's how his little empire has worked after all. ...",
			"Also, I will inform the guards that you are allowed to pass the centre gate to the trade quarter now. Just use the gate mechanism to pass.",
		},
		to = 23,
		sets = { Mission04 = 1 },
	}),
	yalahar.step({
		from = 26,
		says = {
			"So he has been too uncooperative for you? Well, you weren't the first we have sent and you won't be the last. ...",
			"However, if you cannot even serve us as a bully, we might have to rethink if you are the right person for us. That was a bad job and we don't tolerate many of them.",
		},
		to = 27,
		sets = { Mission04 = 6 },
	}),
	yalahar.step({
		from = 25,
		says = {
			"I hope you gave this criminal a real scare! I'm sure he'll remember what he has to expect if he arouses our anger again. ...",
			"You have proven yourself as quite valuable with this mission! That was just the first step on your rise through the ranks of our helpers. ...",
			"Just ask me for more missions and we will see what you are capable of!",
		},
		when = function(player)
			return yalahar.get(player, "MrWestStatus") == 2
		end,
		to = 27,
		sets = { Mission04 = 6 },
		helps = AZERUS,
	}),
	yalahar.step({
		from = 27,
		says = {
			"As you probably noticed, once our city had a park and a zoo around a grand arena. It was a favourite pastime of our citizens to visit this quarter in their spare time. ...",
			"Nowadays, the quarter is lost. The animals are on the loose, and an attempt to revitalise the city with new arena games resulted in a revolt of the foreign gladiators. ...",
			"Now all kinds of beasts roam the park, and gladiators challenge them and visitors to test their skills. One of the residents is an ancient druid that rather cares for animals than for people. ...",
			"It is said that he is able to use magic to breed animals with changed abilities and appearances. Such skills are of course quite useful for us. ...",
			"We lack the manpower to retake all quarters, or just to defend ourselves adequately. If he bred us some guards and warbeasts, we could strengthen our position considerably. ...",
			"Travel to the arena quarter and gain his assistance for us. I will inform the guards that you are allowed to pass the centre gate to the arena quarter now. Just use the gate mechanism to pass.",
		},
		to = 28,
		sets = { Mission05 = 1 },
	}),
	yalahar.step({
		from = 33,
		says = {
			"This druid dares to affront us? We will look into this when we have enough time. But there are other things that needs to be settled. ...",
			"Although, we probably should not do so after your last failure, we are willing to grant you another mission.",
		},
		to = 34,
	}),
	yalahar.step({
		from = 32,
		says = {
			"So have you won us a new ally? Excellent. I knew you would not dare to ruin this mission. Soon we might be able to strengthen our defences and even relocate some of our guards. ...",
			"Perhaps some day soon, you lead your own unit of men. However, there are more missions that need to be accomplished. Let's talk about them.",
		},
		when = function(player)
			return yalahar.get(player, "TamerinStatus") == 2
		end,
		to = 34,
		sets = { Mission05 = 8 },
		helps = AZERUS,
	}),
	yalahar.step({
		from = 34,
		says = {
			"The old cemetery of the city has been abandoned decades ago when the activity of the various undead there became unbearable. The reason for their appearance was never found out or researched. ...",
			"However, those undead could be useful, at least some of them. Particular ghosts consist of a substance that is very similar to the energy source that powered some of our devices. ...",
			"Since we lack most of the original sources, some substitute might come in handy. Take this ghost charm and place it on the strange carving in the cemetery. ...",
			"Use it to attract ghosts and slay them. Then use the residues of the ghosts on the charm to capture the essence. ...",
			"Once it is filled, ghosts will not be attracted any longer. Then return the charm to me. I will inform the guards that you are allowed to pass the centre gate to the cemetery quarter now. Just use the gate mechanism to pass.",
		},
		to = 35,
		sets = { Mission06 = 1 },
		run = function(player)
			player:hand(GHOST_CHARM, 1)
		end,
	}),
	yalahar.step({
		from = 38,
		says = {
			"Destroyed you say? That's impossible! I'm not sure if I can trust you in this matter? One might assume, you fled from the ghosts in terror and left the charm there. ...",
			"You will have to work twice as hard on your next missions to restore the trust you have lost.",
		},
		to = 39,
		sets = { Mission06 = 5 },
	}),
	yalahar.step({
		from = 37,
		says = {
			"Ah, what an unexpected sight. I can almost feel the energy of the charm. It will help to recover some of the past wealth. ...",
			"You did quite an impressive job. I'm considering to introduce you to my ma.. to my direct superior one day. But there are still other missions to fulfil.",
		},
		when = function(player)
			return player:carries(CHARGED_CHARM) > 0
		end,
		to = 39,
		sets = { Mission06 = 5 },
		helps = AZERUS,
		run = function(player)
			player:take(CHARGED_CHARM, 1)
		end,
	}),
	yalahar.step({
		from = 39,
		says = {
			"Recently, our fishermen have been attacked by a maritime race called the quara. They live in the sunken quarter and are a significant threat to our people. I ask you to enter the sunken quarter and slay all their leaders. ...",
			"We believe that there are three leaders in this area. Your task is simple enough, so you better don't fail! ...",
			"I will inform the guards that you are allowed to pass the centre gate to the sunken quarter now. Just use the gate mechanism to pass.",
		},
		to = 40,
		sets = { Mission07 = 1 },
	}),
	yalahar.step({
		from = 41,
		says = "This will teach these fishmen who is the ruler of that area. You have earned yourself a special privilege. But we will talk about that when we speak about your next mission.",
		when = function(player)
			return yalahar.get(player, "QuaraInky") + yalahar.get(player, "QuaraSharptooth") + yalahar.get(player, "QuaraSplasher") == 3
		end,
		to = 43,
		sets = { Mission07 = 5 },
		helps = AZERUS,
	}),
	yalahar.step({
		from = 43,
		says = {
			"In the past, we had many magical factories providing the citizens with everything they needed. Now that most of these factories are shut down, we have trouble getting enough supplies. ...",
			"We need you to enter one of the lesser damaged factories. Go to the factory district and look for a pattern crystal used for weapon production. Use it on the factory controller. ...",
			"It will ensure that the factory will provide us with a suitable amount of weapons which we dearly need to reclaim and secure the most dangerous parts of the city. ...",
			"I will inform the guards that you are allowed to pass the centre gate to the factory quarter now. Just use the gate mechanism to pass.",
		},
		to = 44,
		sets = { Mission08 = 1 },
	}),
	yalahar.step({
		from = 46,
		says = "Your failure is an outrage! I think we have to talk about the missions you have accomplished so far.",
		when = function(player)
			return yalahar.get(player, "MatrixState") == FOOD
		end,
		to = 47,
		sets = { Mission08 = 4 },
		helps = PALIMUTH,
	}),
	yalahar.step({
		from = 46,
		says = "Now we will have power we truly deserve!",
		to = 47,
		sets = { Mission08 = 4 },
		helps = AZERUS,
	}),
	yalahar.step({
		from = 47,
		says = {
			"I'm impressed by your support for our cause. Still, I'm aware that this scheming Palimuth tried to influence you. Think about who are your real friends and who can assist you in your career. ...",
			"Come back if you have decided to which side you want to belong.",
		},
		to = 48,
		sets = { Mission09 = 1 },
	}),
	yalahar.step({
		from = { 48, 49 },
		says = "So do you want to side with me |PLAYERNAME|?",
		yes = {
			text = "I knew that you were smart enough to make the right decision! Your next mission will be a special one!",
			reset = true,
			action = function(player)
				yalahar.choose(player:own(), AZERUS)
			end,
		},
	}),
	yalahar.step({
		from = 50,
		says = {
			"For your noble deeds, we would like to invite you to a special celebration ceremony. ...",
			"Only the most prominent Yalahari are allowed to join the festivities. I assume you can imagine what honour it is that you've been invited to join us. Meet us in the inner city's centre. ...",
			"As our most trusted ally, you may pass all doors to reach the festivity hall. There you will receive your reward for the achievements you have gained so far. ...",
			"I'm convinced your reward will be beyond your wildest dreams. And that is just the beginning!",
		},
		when = function(player)
			return yalahar.get(player, "SideDecision") == 2
		end,
		to = 51,
		sets = { DoorToLastFight = 1, Mission10 = 2 },
	}),
	yalahar.step({
		from = 52,
		says = "Great work, take this outfit and you are able to open the door to the reward room.",
		when = function(player)
			return yalahar.get(player, "SideDecision") == 2
		end,
		to = 53,
		sets = { DoorToReward = 1, Mission10 = 4 },
		run = yalahar.dress,
	}),
})
