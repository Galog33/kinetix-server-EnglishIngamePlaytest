local yalahar = include("quests/yalahar")
local PALIMUTH = yalahar.PALIMUTH

local PIPES_CLEAN = 5 -- of Mission01, see scripts/quests/yalahar.lua
local CHARM, VAMPIRIC_CREST = 8827, 9041

npc("Palimuth", {
	job = "sailor",
	outfit = { look = 325, head = 97, legs = 79, feet = 98 },
	messages = {
		greet = "Greetings.",
		farewell = "Good bye, |PLAYERNAME|.",
	},
}):answers({
	{
		"job",
		text = "Did you bring me the vampiric crest?",
		when = function(player)
			return yalahar.at(player:own()) == 54
		end,
		answers = {
			{
				"yes",
				text = "Great! Here, take this yalaharian addon in a return.",
				reset = true,
				when = function(player)
					return player:own():carries(VAMPIRIC_CREST) > 0
				end,
				action = function(player)
					yalahar.give_addon(player:own())
				end,
			},
			{ "yes", text = "Come back when you do.", reset = true },
		},
	},
	{
		"job",
		text = "I'm an Augur of the city of Yalahar. My special duty consists of coordinating the efforts to keep the city and its services running.",
	},
	yalahar.step({
		from = { 0, 3 },
		says = {
			"You probably heard that we have numerous problems in different quarters of our city. Our forces are limited, so we really could need some help from outsiders. ...",
			"Would you like to assist us in re-establishing order in our city?",
		},
		yes = {
			text = {
				"I'm pleased to hear that. Rarely we meet outsiders that care about our problems. Most people come here looking for wealth and luxury. ...",
				"However, I have to tell you that our ranking system is quite rigid. So, I'm not allowed to entrust you with important missions as long as you haven't proven yourself as reliable. ...",
				"If you are willing to work for the city of Yalahar, you can ask me for a {mission} any time, be it night or day.",
			},
			reset = true,
			action = yalahar.moves({ to = 4 }),
		},
	}),
	yalahar.step({
		from = 4,
		says = {
			"I hope your first mission will not scare you off. Even though, we cut off our sewer system from other parts of the city to prevent the worst, it still has deteriorated in the last decades. ...",
			"Certain parts of the controls are rusty and the drains are stuffed with garbage. Get yourself a crowbar, loosen the controls and clean the pipes from the garbage. ...",
			"We were able to locate the 4 worst spots in the sewers. I will mark them for you on your map so you have no trouble finding them. Report to me when you have finished your {mission}. ...",
		},
		to = 5,
		sets = { Mission01 = 1 },
		run = yalahar.mark_the_sewers,
	}),
	yalahar.step({
		from = 5,
		says = "So are you done with your work?",
		yes = {
			text = "Thank you very much. You have no idea how hard it was to find someone volunteering for that job. If you feel ready for further {missions}, just tell me.",
			reset = true,
			when = function(player)
				return yalahar.get(player:own(), "Mission01") >= PIPES_CLEAN
			end,
			action = yalahar.moves({ to = 6, sets = { Mission01 = 6 } }),
		},
	}),
	yalahar.step({
		from = 6,
		says = {
			"We are still present at each quarter's city wall, even though we can do little to stop the chaos from spreading. Still, our garrisons are necessary to maintain some sort of order in the city. ...",
			"My superiors ask for a first hand report about the current situation in the single city quarters. I need someone to travel to our garrisons to get the reports from the guards. Are you willing to do that?",
		},
		yes = {
			text = {
				"You'll find our seven guards at the gates of each quarter. Just ask them for their report and they will tell you all you need to know.",
				"I must warn you, the quarters are in a horrible state. I strongly advise you to stay on the main roads whenever possible while you get those reports. ...",
			},
			reset = true,
			action = yalahar.moves({ to = 7, sets = { Mission02 = 1 } }),
		},
	}),
	yalahar.step({
		from = { 7, 14 },
		says = "Did you get all the reports my superiors asked for?",
		answers = {
			{
				"yes",
				text = "Excellent! My superiors will be pleased to get these reports. I will for sure emphasise your efforts in this mission. Please come back soon to see if there are any more {missions} available for you.",
				reset = true,
				when = function(player)
					return yalahar.at(player:own()) == 14
				end,
				action = yalahar.moves({ to = 15, sets = { Mission02 = 8 } }),
			},
			{ "yes", text = "Come back when you do.", reset = true },
		},
	}),
	yalahar.step({
		from = 15,
		says = {
			"I did my best to impress my superiors with your accomplishments and it seems that it worked quite well. They want you for their own missions now. ...",
			"Missions that are more important than the ones you've fulfilled for me. However, before you leave, there are still some things I need to tell you. ...",
			"Listen, I can't explain you everything in detail right now and here. You never know who might be eavesdropping. ...",
			"I left some notes in the small room there. Get them and read them. Talk to me again when you've read the notes.",
		},
		to = 16,
		sets = { Mission03 = 1, NotesPalimuth = 0 },
	}),
	yalahar.step({
		from = 16,
		says = {
			"Now you know as much as we do about the things happening in Yalahar. It's up to you what you do with this information. ...",
			"Now leave and talk to my superior Azerus in the city centre to get your next mission. I urge you, though, to talk to me whenever he sends you on a new mission. ...",
			"I think it is important that you hear my opinion about them. Now hurry. I suppose Azerus is already waiting.",
		},
		when = function(player)
			return yalahar.get(player, "NotesPalimuth") == 1
		end,
		to = 17,
		sets = { Mission03 = 2, DoorToAzerus = 1 },
	}),
	yalahar.step({
		from = 20,
		says = {
			"This quarter has been sealed off years ago. To send someone there poses a high risk to spread the plague. I assume these research notes you've mentioned must be very important. ...",
			"After all those years it is more than strange that someone shows interest in these notes now. Considering what has happened to the alchemists, it is rather unlikely that they contain harmless information. ...",
			"I fear these notes will be used to turn the plague into some kind of weapon. Someone with this plague at his disposal could subdue the whole city by blackmailing. ...",
			"I beg you to destroy these notes. Just put them into some burning oven to get rid of them and report that you did not find the notes.",
		},
		to = 21,
		sets = { DoorToBog = 1, Mission03 = 5 },
	}),
	yalahar.step({
		from = 23,
		says = {
			"Mr. West is a little paranoid. That's the reason for his immense private army of bodyguards. He could surely be helpful, especially as he rules over the former trade quarter. ...",
			"If you were able to reach him without killing his henchmen, you could probably convince him that you mean no harm to him. ...",
			"That would certainly cement our relationship without any needless bloodshed. Perhaps you could use the way through the sewers to avoid his men. ...",
			"Mr. West is not a bad man. We should be able to work out some plans to reconstruct the city's safety as soon as he overcomes his paranoia towards us.",
		},
		to = 24,
		sets = { Mission04 = 2 },
	}),
	yalahar.step({
		from = 25,
		says = {
			"You did quite well in gaining a new friend who will work together with us. ...",
			"I'm sure he'll still try to gain some profit but that's still better than his former one-man rule during which he dictated his own laws.",
		},
		when = function(player)
			return yalahar.get(player, "MrWestStatus") == 1
		end,
		to = 26,
		sets = { Mission04 = 5 },
		helps = PALIMUTH,
	}),
	yalahar.step({
		from = 28,
		says = {
			"Warbeasts? Is this true? People are already starving. ...",
			"How can we afford to feed an army of hungry beasts? They will not only strengthen the power of the Yalahari over the citizens, they also mean starvation and death for the poor. ...",
			"Instead of breeding warbeasts, this druid should breed cattle to feed our people. Please I beg you, convince him to do that!",
		},
		to = 29,
		sets = { TamerinStatus = 0, Mission05 = 2 },
	}),
	yalahar.step({
		from = 32,
		says = "These are great news indeed. The people of Yalahar will be grateful. The Yalahari probably not, so take care of yourself.",
		when = function(player)
			return yalahar.get(player, "TamerinStatus") == 1
		end,
		to = 33,
		sets = { Mission05 = 8 },
		helps = PALIMUTH,
	}),
	yalahar.step({
		from = 32,
		says = "Rumours travel fast in Yalahar. So the Yalahari will soon have some new toys at their disposal. I strongly doubt this has any positive effect.",
		when = function(player)
			return yalahar.get(player, "TamerinStatus") == 2
		end,
	}),
	yalahar.step({
		from = 35,
		says = {
			"What a sick idea to misuse tortured souls to power some device! Though, this charm might be useful to free these poor souls. ...",
			"Please capture the souls as you have been instructed and then bring the charm to me. I will see to it that the souls are freed to go to the afterlife in peace.",
		},
		to = 36,
		sets = { Mission06 = 2 },
	}),
	yalahar.step({
		from = 37,
		says = {
			"I thank you also in the name of these poor lost souls. I will send the charm to a priest who is able to release them. ...",
			"Tell the Yalahari that the charm was destroyed by the energy it contained.",
		},
		when = function(player)
			return player:carries(CHARM) > 0
		end,
		to = 38,
		sets = { Mission06 = 4 },
		helps = PALIMUTH,
		run = function(player)
			player:take(CHARM, 1)
		end,
	}),
	yalahar.step({
		from = 40,
		says = {
			"The quara are indeed a threat. Yet, they are numerous and reproduce quickly. Slaying some of them will only enrage them even more. ...",
			"The quara have been there for many generations. They have never threatened anyone who stayed out of their watery realm. ...",
			"It would be much more useful to find out what the quara are so upset about. Better avoid slaying their leaders as this will only further the animosities.",
		},
		to = 41,
		sets = { DoorToQuara = 1, Mission07 = 2 },
	}),
	yalahar.step({
		from = 42,
		says = "Oh no! So that's the reason for the quara attacks! I will do my best to close these sewage pipes. We will have to use other drains.",
		when = function(player)
			return true
		end,
		to = 43,
		sets = { Mission07 = 5 },
		helps = PALIMUTH,
	}),
	yalahar.step({
		from = 44,
		says = {
			"The constant unrest in the city is to a great extent caused by the lack of food. Weapons will only serve to suppress the poor. ...",
			"The factory you were sent to was once used for the production of food. Somewhere in the factory you might find an old pattern crystal for the production of food. ...",
			"If you use it on the controls instead of the weapon pattern, you will ensure that our people are supplied with the desperately needed food. ...",
		},
		to = 45,
		sets = { DoorToMatrix = 1, Mission08 = 2 },
	}),
	yalahar.step({
		from = 46,
		says = "You can be proud of your decision, my friend.",
		when = function(player)
			return yalahar.get(player, "MatrixState") == 1
		end,
	}),
	yalahar.step({
		from = 48,
		says = {
			"Listen, I know you have worked for Azerus and his friends, but it is not too late to change your mind! I beg you to rethink your loyalties. ...",
			"The fate of the whole city might depend on your decision! Think about your options carefully.",
		},
		to = 49,
	}),
	yalahar.step({
		from = { 48, 49 },
		says = "So do you want to side with me?",
		yes = {
			text = "You have no idea how much I hoped to hear that, my friend! But I have an urgent mission for you!",
			reset = true,
			action = function(player)
				yalahar.choose(player:own(), PALIMUTH)
			end,
		},
	}),
	yalahar.step({
		from = 50,
		says = {
			"I cannot tell you how we acquired this information, but we have heard that a circle of Yalahari is planning some kind of ritual. ...",
			"They plan to create a portal for some powerful demons and to unleash them in the city to 'purge' it once and for all. ...",
			"I doubt those poor fools will be able to control such entities. I can't figure out how they came up with such an insane idea, but they have to be stopped. ...",
			"The entrance to their inner sanctum has been opened for you. Please hurry and stop them before it's too late. Be prepared for a HARD battle! Better gather some friends to assist you.",
		},
		when = function(player)
			return yalahar.get(player, "SideDecision") == 1
		end,
		to = 51,
		sets = { DoorToLastFight = 1, Mission10 = 2 },
	}),
	yalahar.step({
		from = 52,
		says = {
			"So the Yalahari that opposed us are dead or fled from the city. This should bring us more stability and perhaps a true chance to rebuild the city. ...",
			"Still, I wonder from where they gained some of the Yalahari secrets. Did they find some source of knowledge? ...",
			"And if so, is this source still around so that we can use it for the benefit of our city? What really troubles me is that none of those false Yalahari had the personality of a great leader. ...",
			"Quite the opposite, they were opportunistic and not exactly bold. Perhaps they were led by some greater power which stayed behind the scenes. ...",
			"I'm afraid we have not seen the last chapter of Yalahar's drama. But anyhow, I wish to thank you for putting your life at stake for our cause. ...",
			"I allow you to enter the Yalaharian treasure room. I'm sure that you can put what you find inside to better use than them. Choose one chest, but think before taking one! ...",
			"Also, take this Yalaharian outfit. Depending on which side you chose previously, you can also acquire one specific addon. Thank you again for your help.",
		},
		to = 53,
		sets = { DoorToReward = 1, Mission10 = 4 },
		run = yalahar.dress,
	}),
})
