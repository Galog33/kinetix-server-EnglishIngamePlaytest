local hunting, talk = include("quests/hunting_tasks"), include("quests/hunting_talk")

local npcHandler = npc("Budrik", {
	job = "trader",
	outfit = { look = 160, head = 94, body = 95, legs = 58, feet = 114 },
	messages = {
		walkaway = "Bye, bye.",
		farewell = "Bye, bye.",
		greet = "Hiho, hiho |PLAYERNAME|. Why do you {disturb} me?",
	},
	answers = {
		{ "disturb", also = { "job", "shop" }, text = "I'm the foreman of this {mine}." },
		{ "dwarfs", text = "We understand the ways of the earth like nobody else." },
		{ "help", text = "I'm a miner, not your mother. Go ask someone else." },
		{ "hideout", text = "The hideout of the Horned Fox is probably a dangerous if not lethal place for inexperienced adventurers. It is the source of all the {trouble} around here." },
		{ "horned fox", text = "He is a minotaur who was kicked out of Mintwallin. He must have some kind of {hideout} nearby." },
		{ "mine", also = { "dungeon" }, text = "This is not an amusement park! Leave the miners and their drilling-worms alone and get out! We've already got enough {trouble} without you." },
		{ "monster", text = "We occasionally come across nasty beasts in the deepest mines." },
		{ "name", text = "My name is Budrik Deepdigger, Son of Earth, from the Molten Rock." },
		{ "time", text = "Precisely " .. getFormattedWorldTime() .. ", young one." },
		{ "trouble", text = "The {Horned Fox} is leading his bandits in sneak attacks and raids on us." },
		{
			"shearton softbeard",
			text = {
				"Yes, I remember him well. It was a tragedy. An earthquake led to a cave-in and many of our brave miners died. ...",
				"Their ghosts still haunt the Grothmok tunnel in which they died, so we had to seal it off.",
			},
		},
		{ "grothmok", text = "You may enter the tunnel." },
		{ "deeper mines", text = "This is no funhouse. Leave the miners and their drilling-worms alone and get out! We have already enough trouble without you." },
	},
})

local fox = include("quests/storyline").new("U8_1.ToOutfoxAFoxQuest.")
local TALES = "U8_1.TibiaTales.DefaultStart"
local MINING_HELMET, MINERS_HELMET = 139, 875
local HIDEOUT, CROSS = Position(32450, 31987, 9), 4
local ASK = { "quest", "task" }

npcHandler:answers({
	fox.step({
		from = 0, also = ASK,
		says = {
			"Funny that you are asking me for a mission! There is indeed something you can do for me. Ever heard about The Horned Fox? Anyway, yesterday his gang has stolen my mining helmet during a raid. ...",
			"It belonged to my father and before that to my grandfather. That helmet is at least 600 years old! I need it back. Are you willing to help me?",
		},
		yes = {
			reset = true,
			text = "I knew you have the guts for that task! We presume the hideout of The Horned Fox somewhere in the south-west near the coast. Good luck!",
			action = fox.moves({
				to = 1,
				run = function(player)
					if player:quest(TALES) == 0 then
						player:set_quest(TALES, 1)
					end
				end,
			}),
		},
		no = "Then no.",
	}),
	fox.step({
		from = 1, also = ASK,
		when = function(player)
			return player:carries(MINING_HELMET) == 0
		end,
		says = "We presume the hideout of The Horned Fox is somewhere in the south-west near the coast, good luck finding my mining helmet!",
	}),
	fox.step({
		from = 1, also = ASK,
		says = "As I was just saying to the others, 'this brave fellow will bring me my mining helmet back' and here you are with it!! Here take my spare helmet, I don't need it anymore!",
		run = function(player)
			if player:take(MINING_HELMET, 1) then
				player:hand(MINERS_HELMET)
				fox.set(player, { Questline = 2 })
			end
		end,
	}),
})

npcHandler:answers(talk.about(hunting.others.minotaurs, {
	word = "mission", also = ASK,
	may = function(player)
		return fox.at(player) >= 2
	end,
	asks = {
		"I am so angry I could spit grit! That damn {Horned Fox} and his attacks! Let's show those bull-heads that they have messed with the wrong people....",
		"I want you to kill 5000 minotaurs - no matter where - for me and all the dwarfs of Kazordoon! Are you willing to do that?",
	},
	agrees = "Hussah! Let's bring war to those hoof-legged, dirt-necked, bull-headed minotaurs!! Come back to me when you are done with your {mission}.",
	declines = "Then no.",
	busy = "Come back when you have slain {5000 minotaurs!}",
	done = {
		"By all that is holy! You are a truly great warrior! With much patience! I have just found out the location the hideout of The Horned Fox! I have marked the spot on your map so you can find it. Go there and slay him!! ...",
		"BUT, you will have only this ONE chance to catch him! Good luck!",
	},
	to = 1,
	ran = function(player)
		player:mark_map(HIDEOUT, CROSS, "The Horned Fox")
	end,
}))

-- What is left: they were in the lair, or are too strong to begin.
npcHandler:answers({
	{
		"mission", also = ASK, reset = true,
		text = function(player)
			player = player:own()
			local task = hunting.others.minotaurs
			if hunting.get(player, task.quest) == 2 then
				return "It was very decent of you to help me, and I am thankful, really I am, but now I have to get back to my duties as a foreman."
			elseif not hunting.has_begun(player, task.quest) then
				return "Well, I could need help with that damn Horned Fox and his gang, but I guess since you are rather experienced, killing minotaurs would bore you to death. I'll wait for someone else. But thanks!"
			end
			return "The hideout of the {Horned Fox} is marked on your map. Go there and slay him!"
		end,
	},
	{ "yes", text = "Zzz..." },
})
