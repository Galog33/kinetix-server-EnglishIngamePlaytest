local errands = include("quests/errands")

local npcHandler = npc("Oldrak", {
	health = 150,
	job = "banker",
	outfit = { look = 57, head = 115, body = 113, legs = 31, feet = 38, addons = 3 },
	messages = {
		greet = "Welcome |PLAYERNAME|! Only rarely I can welcome {visitors} these days.",
		walkaway = "Take care, it's dangerous out there.",
		farewell = "Good Bye, |PLAYERNAME|",
	},
	answers = {
		{ "job", also = { "visitors" }, text = "I guard this humble temple as a monument for the order of the {nightmare knights}." },
		{ "name", text = "My name is Oldrak." },
		{ "monster", text = "These plains are not safe for ordinary travellers. It will take heroes to survive here." },
		{ "help", text = "I can't help you, sorry!" },
		{ "goshnar", text = "The greatest necromant who ever cursed our land with the steps of his feet. He was defeated by the nightmare knights." },
		{ "nightmare", text = "This ancient order was created by a circle of wise humans who were called 'The {Dreamers}'. The order became {extinct} a long time ago." },
		{ "extinct", text = "Many perished in their battles against evil, some went mad, not able to stand their nightmares any longer. Others were seduced by the darkness." },
		{ "dreamers", text = "They learned the ancient art of {dreamwalking} from some elves they befriended." },
		{ "dreamwalking", text = "While the dreamwalkers of the elves experienenced the brightest dreams of pleasure, the humans strangely had dreams of {dark omen}." },
		{ "omen", text = "They dreamed of doom, destruction, talked to dead, tormented souls, and gained unwanted insight into the {schemes of darkness}." },
		{ "schemes of darkness", text = "They figured out how to interpret their dark dreams and so could foresee the plans of the dark gods and their minions." },
		{ "plan", text = "Using this knowledge they formed an order to thwart these plans, and because they battled their nightmares as brave as knights, they named their order accordingly." },
		{ "necromant", text = "It is rumoured to open the entrance to the pits of inferno, also called the nightmare pits. Even if I knew about this secret I wouldn't tell you." },
		{ "havok", text = "Before the battles raged across them, they were called the fair plains." },
		{ "tibia", text = "That's where we are. The world of Tibia." },
		{ "god", text = "They created Tibia and all life on it ... and unlife, too." },
		{ "unlife", text = "Beware the foul undead!" },
		{ "undead", text = "Beware the foul undead!" },
		{ "excalibug", text = "A weapon of myth and legend. It was lost in ancient times ... perhaps lost forever." },
		{ "yenny the gentle", text = "Yenny, known as the Gentle, was one of the most powerful wielders of magic in ancient times. She was known throughout the world for her mercy and kindness." },
		{ "hugo", text = "Ah, the curse of the Plains of Havoc, the hidden beast, the unbeatable foe. I've been living here for years and I'm sure this is only a myth." },
		{ "offer", text = "I can offer you the holy tible for a small fee." },
		{ "trade", text = "I can offer you the holy tible for a small fee." },
		{ "sell", text = "I can offer you the holy tible for a small fee." },
		{ "buy", text = "I can offer you the holy tible for a small fee." },
		{ "have", text = "I can offer you the holy tible for a small fee." },
		{ "time", text = "Now, it is |TIME|." },
	},
})

local OAK = "U8_2.TheDemonOak."
local DONE, PROGRESS = OAK .. "Done", OAK .. "Progress"
-- How far `Progress` is: was in there once, may have axes blessed.
local ENTERED, BLESSES = 1, 2
local AXE, HALLOWED_AXE, HOLY_TIBLE = 3274, 919, 2836
local HUGO = "U7_24.TheParadoxTower."

local function done(step)
	return function(player)
		return player:own():quest(DONE) == step
	end
end

local function progress(step)
	return function(player)
		return player:own():quest(DONE) < 1 and player:own():quest(PROGRESS) == step
	end
end

npcHandler:answers({
	{
		"mission",
		also = { "demon oak" },
		when = done(1),
		text = {
			"You chopped down the demon oak?!? Unbelievable!! Let's hope it doesn't come back. As long as evil is still existent in the soil of the plains, it won't be over. Still, the demons suffered a setback, that's for sure. ...",
			"For your brave action, I tell you a secret which has been kept for many many years. There is an old house south of the location where you found the demon oak. There should be a grave with the name 'Yesim Adeit' somewhere close by. ...",
			"It belongs to a Daramian nobleman named 'Teme Saiyid'. I knew him well and he told me -almost augured- that someone will come who is worthy to obtain his treasure. I'm sure this 'someone' is you. Good luck in finding it!",
		},
		reset = true,
		action = function(player)
			player:own():set_quest(DONE, 2)
		end,
	},
	{ "mission", also = { "demon oak" }, when = progress(BLESSES), text = "You better don't return here until you've defeated the Demon Oak." },
	{
		"mission",
		also = { "demon oak" },
		when = function(player)
			return player:own():quest(DONE) < 1
		end,
		text = "How do you know? Did you go into the infested area?",
		answers = {
			{
				"yes",
				when = progress(ENTERED),
				text = "A demon oak?!? <mumbles some blessings> May the gods be on our side. You'll need a {hallowed axe} to harm that tree. Bring me a simple {axe} and I'll prepare it for you.",
				reset = true,
				action = function(player)
					player:own():set_quest(PROGRESS, BLESSES)
				end,
			},
			{ "yes", text = "I don't believe a word of it! How rude to lie to a monk!", reset = true },
			{
				"no",
				text = "What a pity! Let me know when you managed to get in there. Maybe I can help you when we know what we are dealing with.",
				reset = true,
			},
		},
	},
	{
		"axe",
		when = progress(BLESSES),
		text = "Ahh, you've got an axe. Very good. I can make a hallowed axe out of it. It will cost you... er... a donation of 1,000 gold. Alright?",
		answers = errands.deal({
			price = 1000, takes = { { AXE, 1 } }, gives = { { HALLOWED_AXE, 1 } },
			thanks = "Let's see....<mumbles a prayer>....here we go. The blessing on this axe will be absorbed by all the demonic energy around here. I presume it will not last very long, so better hurry. Actually, I can refresh the blessing as often as you like.",
			missing = "There is no axe with you.", poor = "There is not enough of money with you.", refuses = "No then.",
			action = function(player)
				player:getPosition():sendMagicEffect(CONST_ME_YELLOWENERGY)
			end,
		}),
	},
	{ "axe", text = "You have to first talk about {demon oak} or the {mission} before we continue." },
	{
		"myth",
		text = "There are many tales about the fearsome Hugo. It's said it's an abnormality, accidentally created by Yenny the Gentle. It's half demon, half something else and people say it's still alive after all these years.",
		action = function(player)
			if player:own():quest(HUGO .. "TheFearedHugo") < 1 then
				player:own():set_quest(HUGO .. "QuestLine", 1)
				player:own():set_quest(HUGO .. "TheFearedHugo", 1)
			end
		end,
	},
	{
		"holy",
		also = { "tible" },
		when = function(player)
			return player:own():quest("U7_9.ThePitsOfInferno.ChestTible") == 1
		end,
		text = "Would you like to buy a The Holy Tible for 1000 gold?",
		answers = errands.deal({
			price = 1000, gives = { { HOLY_TIBLE, 1 } },
			thanks = "Here is your The Holy Tible.", poor = "You do not have enough money.", refuses = "No then.",
		}),
	},
	{ "holy", also = { "tible" }, text = "You need to complete the quest for the book first before you can buy The Holy Tible." },
})
