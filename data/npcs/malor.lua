local hunting, talk = include("quests/hunting_tasks"), include("quests/hunting_talk")

local function endConversationWithDelay(npcHandler, npc, creature)
	addEvent(function()
		npcHandler:unGreet(npc, creature)
	end, 1000)
end

local npcHandler = npc("Malor", {
	job = "trader",
	outfit = { look = 103 },
	messages = {
		farewell = "Farewell, human. When I have taken my rightful place I shall remember those who served me well. Even if they are only humans.",
		walkaway = "Farewell, human.",
	},
})

local function greetCallback(npc, creature, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not MsgContains(message, "djanni'hah") and player:getStorageValue(Storage.Quest.U7_4.DjinnWar.Faction.Greeting) < 0 then
		npcHandler:say("Shove off, little one! Humans are not welcome here, |PLAYERNAME|!", npc, creature)
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.MaridFaction.Start) == 1 then
		npcHandler:say({
			"Hahahaha! ...",
			"|PLAYERNAME|, that almost sounded like the word of greeting. Humans - cute they are!",
		}, npc, creature)
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	npcHandler:say("Greetings, human |PLAYERNAME|. My patience with your kind is limited, so speak quickly and choose your words well.", npc, creature)
	npcHandler:setInteraction(npc, creature)

	return true
end

local story = include("quests/storyline").new("U7_4.DjinnWar.EfreetFaction.", "Mission03")

local MISSION = {
	"Well, listen. We are trying to acquire the ultimate weapon to defeat Gabel: Fa'hradin's lamp! ...",
	"At the moment it is still in the possession of that good old friend of mine, the Orc King, who kindly released me from it. ...",
	"However, for some reason he is not as friendly as he used to be. You better watch out, human, because I don't think you will get the lamp without a fight. ...",
	"Once you have found the lamp you must enter Ashta'daramai again. Sneak into Gabel's personal chambers and exchange his sleeping lamp with Fa'hradin's lamp! ...",
	"If you succeed, the war could be over one night later!",
}

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:answers({
	{ "djanni'hah", run = greetCallback },
	story.step({
		from = { 0, 3 },
		when = function(player)
			return story.get(player, "Mission02") ~= 3
		end,
		says = {
			"So you would like to fight for us. Hmm. ...",
			"You show true courage, human, but I will not accept your offer at this point of time.",
		},
	}),
	story.step({
		from = 0,
		says = {
			"I guess this is the first time I entrust a human with a mission. And such an important mission, too. But well, we live in hard times, and I am a bit short of adequate staff. ...",
			"Besides, Baa'leal told me you have distinguished yourself well in previous missions, so I think you might be the right person for the job. ...",
			"But think carefully, human, for this mission will bring you close to certain death. Are you prepared to embark on this mission?",
		},
		yes = { reset = true, text = MISSION, action = story.moves({ to = 1 }) },
		no = "Your choice.",
	}),
	story.step({
		from = 1, says = "You haven't finished your final mission yet. Shall I explain it again to you?",
		yes = { reset = true, text = MISSION },
		no = "Your choice.",
	}),
	story.step({
		from = 2, says = "Have you found Fa'hradin's lamp and placed it in Gabel's personal chambers?",
		yes = {
			reset = true,
			text = {
				"Well well, human. So you really have made it - you have smuggled the modified lamp into Gabel's bedroom! ...",
				"I never thought I would say this to a human, but I must confess I am impressed. ...",
				"Perhaps I have underestimated you and your kind after all. ...",
				"I guess I will take this as a lesson to keep in mind when I meet you on the battlefield. ...",
				"But that's in the future. For now, I will confine myself to give you the permission to trade with my people whenever you want to. ...",
				"Farewell, human!",
			},
			action = story.moves({
				to = 3, sets = { DoorToMaridTerritory = 1 },
				run = function(player)
					player:achieve("Efreet Ally")
				end,
			}),
		},
		no = "Just do it!",
	}),
	story.step({ from = 3, says = "There's no mission left for you, friend of the Efreet. However, I have a {task} for you." }),
})

npcHandler:answers(talk.about(hunting.others.blue_djinns, {
	may = function(player)
		return story.at(player) == 3
	end,
	from = { talk.NEVER, 3 },
	asks = "There are still blue djinns everywhere! We can't let a single one of them live. I guess a start would be for you to kill 500 blue djinns and Marid. Will you assist us?",
	agrees = "Good, then show those pathetic Marid what you're made of.",
	busy = "Come back when you kill 500 blue djinns and Marid.",
	done = {
		"Well well, human. Not bad. I'm not surprised, since you have done acceptably well in the past. So I suppose I can ask you for another thing. ...",
		"Seek out Fahim the Wise. A name which is utter mockery, since he's one of the stupidest Marid I've ever seen. He hides somewhere in Yalahar, probably afraid to come anywhere near Mal'ouquah. ...",
		"I suggest you teach that joke of a djinn a lesson he won't forget.",
	},
	to = 1, pays = "done",
	back = {
		"You've met Fahim the Wise? That's good. I'm pretty sure it was easy to give him a nice beating. ...",
		"If you should feel like killing blue djinns in our service again, just talk to me about that task.",
	},
}))
