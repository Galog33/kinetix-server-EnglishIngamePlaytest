local bigfoots = include("quests/bigfoots")

-- The gnomish aptitude test. Each right answer is worth the same.
local WORTH, TO_PASS = 7, 100
local QUESTIONS = {
	{
		asks = {
			"Imagine, during your travels you come upon a rare and unknown mushroom. Would you {A}) note down its specifics and location and look for a gnome to take care of it. ...",
			"Or would you {B}) smash it to an unrecognisable pulp. Or would you {C}) pluck it to take it with you for further examination. Or would you {D}) try to become friends with the mushroom by singing questionable bar-room songs?",
		},
		right = "a",
		praise = "Indeed an excellent and smart decision for an ungnomish lifeform.",
	},
	{
		asks = {
			"Imagine you wake up one morning and discover you have forgotten how to knot your shoelaces. Would you {A}) admit defeat and go to bed once more. ...",
			"{B}) look for a gnome that can remind you how to do it. {C}) Despite the risk of injuring yourself, try to figure it out on your own. {D}) Use some pottery instead of shoes.",
		},
		right = "c",
		praise = "That's the spirit! Initiative is always a good thing. Well most of the time.",
	},
	{
		asks = {
			"Now let us assume you see a gnome in danger. Would you {A}) not care because you must be imagining things. {B}) Save the gnome despite all odds and risk to your own life. ...",
			"{C}) Inspire the gnome by singing the gnomish national anthem. {D}) Hide and loot his corpse if he dies.",
		},
		right = "b",
		praise = "Although chances are the gnome will end up rescuing you instead, it is the attempt that counts.",
	},
	{
		asks = {
			"Imagine you were participating in a gnome-throwing competition. Would you {A}) do some physical calculations in advance to increase your chances of winning. ...",
			"{B}) throw the gnome as safely as you can to ensure his safety. {C}) Sabotage the throwing gnomes of your competitors. {D}) Never participate in such an abominable competition.",
		},
		right = "d",
		praise = "Of COURSE you wouldn't! NO ONE would!",
	},
	{
		asks = {
			"Now imagine you were given the order to guard a valuable and unique mushroom. You guard it for days and no one shows up to release you and you grow hungry. ...",
			"Would you {A}) eat your boots. {B}) eat the mushroom. {C}) eat a bit of the mushroom. {D}) stick to your duty and continue starving.",
		},
		right = "d",
		praise = "I can only hope that is your honest opinion.",
	},
	{
		asks = "What do you think describes gnomish society best? {A}) Ingenuity {B}) Bravery {C}) Humility {D}) All of the above.",
		right = "d",
		praise = "Oh, you silver tongued devil almost made me blush. But of course you're right.",
	},
	{
		asks = {
			"How many bigfoot does it take to change a light crystal? {A}) Only one since it's a piece of mushroom cake. {B}) Light crystals are delicate products of gnomish science and should only be handled by certified gnomish experts. ...",
			"{C}) Three. One to hold the crystal and two to turn him around. {D}) Five. A light crystal turner, a light crystal picker, a light crystal exchanger, a light crystal changing manager and finally a light crystal changing manager assistant.",
		},
		right = "b",
		praise = "I knew this question was too easy.",
	},
	{
		asks = {
			"What is a pollyfluxed quantumresonator? {A}) Something funny. {B}) Something important. {C}) Something to be destroyed. ...",
			"{D}) Sadly I am not a gnome and lack the intelligence and education to know about even the simplest of gnomish inventions.",
		},
		right = "d",
		praise = "How true. How true. *sigh* But fear not! We gnomes are here to help!",
	},
	{
		asks = {
			"If your mushroom patch is infested with cave worms, would you {A}) place some green light crystals to drive them away. {B}) place some disharmonic crystals to drive them away. ...",
			"{C}) burn everything down. {D}) switch your diet to cave worms.",
		},
		right = "a",
		praise = "A well thought out answer I have to admit.",
	},
	{
		asks = "What is the front part of a spear? Is it {A}) the pointed one. {B}) The blunt one. {C}) Whatever causes the most damage {D}) A spear is no weapon but a fruit that grows on surface trees.",
		right = "a",
		praise = "Ah, we have a true warrior here I guess.",
	},
	{
		asks = {
			"On a military campaign what piece of equipment would you need most? ...",
			"Is it {A}) some tasty mushroom beer to keep the morale high. {B}) A large backpack to carry all the loot. {C}) A mighty weapon to vanquish the foes. {D}) Mushroom earplugs to be spared of the cries of agony of your opponents?",
		},
		right = "c",
		praise = "You have no idea how many answer this question wrong.",
	},
	{
		asks = "What comes first? {A}) safety {B}) I {C}) duty {D}) George",
		right = "c",
		praise = "That's the spirit!",
	},
	{
		asks = "In case of emergency {A}) break glass {B}) break a leg {C}) have a break {D}) call a gnome?",
		right = "d",
		praise = "That's just what I'd do - if I weren't a gnome already, that is.",
	},
	{
		asks = "The greatest disaster I can imagine is ... {A}) to fail the gnomes {B}) a ruined mushroom pie {C}) accidentally hammering my finger {D}) having some work to do",
		right = "a",
		praise = "Fear not. We don't expect too much of you anyway.",
	},
	{
		asks = "What would your favourite pet be? {A}) A Krazzelzak of course. {B}) An Uxmoff to be honest. {C}) Montpiffs were always my favourite. {D}) A Humdrella and nothing else!",
		right = "a",
		praise = "Ha! A Krazzelzak would for sure fit someone like you!",
	},
	{
		asks = "Why do you want to become a bigfoot? {A}) To become rich and famous. {B}) To become famous and rich. {C}) To become rich or famous. {D}) To serve the gnomish community in their struggle?",
		right = "d",
		praise = "Excellent! Well this concludes the test. Now let us see your {results}.",
	},
}

local tests = {} -- by player: the question they are at, whether it was asked, and the points

local function test_of(player)
	return tests[player:getId()]
end

local function at(step, rule)
	return function(player)
		return bigfoots.at(player:own()) == step and (not rule or rule(player)) and true or false
	end
end

local function is_over(player)
	local test = test_of(player)
	return test ~= nil and test.question > #QUESTIONS
end

local function is_asked(player)
	local test = test_of(player)
	return test ~= nil and test.asked == true
end

local function points(player)
	return bigfoots.get(player:own(), "Test")
end

-- What he says to one of the four letters.
local function answers(letter)
	return {
		"^%s*" .. letter .. "%W*$",
		when = at(5, is_asked),
		text = function(player)
			local number = test_of(player).question
			local question, is_last = QUESTIONS[number], number == #QUESTIONS
			if question.right == letter then
				return is_last and question.praise or question.praise .. " But let us continue with the {test}."
			end
			return is_last and "Wrong answer! The test is over, you can ask me for your {results}."
				or "Wrong answer! But let us continue with the {test}."
		end,
		action = function(player)
			local test = test_of(player)
			if QUESTIONS[test.question].right == letter then
				bigfoots.set(player:own(), { Test = points(player) + WORTH })
			end
			test.question, test.asked = test.question + 1, false
		end,
	}
end

local needs_beer = {
	"recruit",
	also = { "test", "result" },
	when = function(player)
		return bigfoots.get(player:own(), "NeedsBeer") == 1
	end,
	text = {
		"I suggest you relax a bit with a fresh mushroom beer and we can talk after that. ...",
		"Gnominus... He is the one you need right now, find him.",
	},
}

local npcHandler = npc("Gnomerik", {
	outfit = { look = 493, head = 3, body = 60, legs = 3, feet = 95 },
	messages = {
		greet = "Hello and welcome in the gnomish {recruitment} office.",
	},
})

npcHandler:answers({
	needs_beer,
	bigfoots.step({
		word = "recruit",
		from = { 1, 4 },
		says = "We are hiring people to fight in our so called Bigfoot company against the foes of gnomekind. Are you interested in joining?",
		to = 3,
		yes = {
			text = "Excellent! Now let us begin with the gnomish aptitude test. Just tell me when you feel ready for the {test}!",
			reset = true,
			action = bigfoots.moves({ to = 5 }),
		},
	}),
	bigfoots.step({
		word = "recruit",
		from = 5,
		says = "Yes... Yes... <sigh>. We already talked about that. I can't remember if you have already tried the {test}, so lets get going.",
	}),
	{ "test", when = at(5, is_over), text = "The test is over, you can ask me for your {results}." },
	{
		"test",
		when = at(5),
		text = function(player)
			local test = test_of(player)
			return QUESTIONS[test and test.question or 1].asks
		end,
		action = function(player)
			if not test_of(player) then
				tests[player:getId()] = { question = 1 }
				bigfoots.set(player:own(), { Test = 0 })
			end
			test_of(player).asked = true
		end,
	},
	answers("a"),
	answers("b"),
	answers("c"),
	answers("d"),
	{
		"result",
		when = at(5, function(player)
			return is_over(player) and points(player) >= TO_PASS
		end),
		text = function(player)
			return ("You have passed the test with %d of %d possible points. Congratulations. You are ready to proceed with the more physical parts of your examination! Go and talk to Gnomespector about it."):format(points(player), #QUESTIONS * WORTH)
		end,
		action = bigfoots.moves({ to = 6 }),
	},
	{
		"result",
		when = at(5, is_over),
		text = function(player)
			return {
				("You have failed the test with %d of %d possible points. You probably were just too nervous. ..."):format(points(player), #QUESTIONS * WORTH),
				"I suggest you relax a bit with a fresh mushroom beer and we'll start over after that. Gnominus sells some beer. You should find him somewhere in the central chamber.",
			}
		end,
		action = function(player)
			tests[player:getId()] = nil
			bigfoots.set(player:own(), { NeedsBeer = 1 })
		end,
	},
	{ "result", when = at(5), text = "There are no results yet. Tell me when you are ready for the {test}." },
})

-- Who leaves in the middle begins again.
npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, function(_, player)
	tests[player:getId()] = nil
end)
