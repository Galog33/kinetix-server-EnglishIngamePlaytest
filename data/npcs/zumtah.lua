local emperor = include("quests/emperor")

-- What gets through to him, in this order: what the player says and what he
-- answers. He sets them free with the last one.
local talk = {
	{ "exit", "You are searching for the way out? Do you want to go home? Are you homesick, nostalgic, allergic? I am sorry. You will stay. Muhahahaha. Haha. Are you giving up then?" },
	{ "no", "I've already told you that you can't get out. What's the problem? Do you even see an exit?" },
	{ "yes", "Muhahaha. Where? I can only see a dark cave with nothing than bones and a djinn in it. You mean that small hole there? Muhahaha." },
	{ "exit", "A what? I don't even know what you're talking about, human. If you aren't just giving up - will you kindly change the topic please?" },
	{ "no", "You are starting to get on my nerves. Is this the only topic you know?" },
	{ "yes", "Pesky, persistent human." },
	{ "exit", "I'm not sure, there is an entry, though. Muhahaha. And isn't that enough after all?" },
	{ "no", "But there is no escape, I said NO. You've already asked several times and my answer will stay the same. What is this? Are you trying to test me?" },
	{ "yes", "Muhahaha. Then I will give you a test. How many years do you think have I been here? {89}, {164} or {278}?" },
	{ "278", "Correct human, and that is not nearly how high you would need to count to tell all the lost souls I've seen dying here. I AM PERPETUAL. Muahahaha." },
	{ "exit", "Oh, you mean - if I have ever been out of here in those 278 years? Well, I - I can't remember. No, I can't remember. Sorry." },
	{ "exit", "No, I really can't remember. I enjoyed my stay here so much that I forgot how it looks outside of this hole. Outside. The air, the sky, the light. Oh well... well." },
	{ "exit", {
		"Oh yes, yes. I... I never really thought about how you creatures feel in here I guess. I... just watched all these beings die here. ...",
		"I... enjoyed this torture so much that I forgot time and everything around me. ...",
		"I feel - sorry. Yes, sorry.",
	} },
	{ "exit", {
		"Oh, excuse me of course, you... wanted to go. Like all... the others. I am sorry, so sorry. You... you can leave. Yes. You can go. You are free. I shall stay here and help every poor soul which ever gets thrown in here from this day onward. ...",
		"Yes, I will redeem myself. Maybe in another 278 years. ...",
		"If you want to go, just ask for an {exit} and I will transform you into a creature small enough to fit through that hole over there.",
	} },
	{ "exit", {
		"Alright, as I said you are free now. There will not be an outside for the next three centuries, but you - go. ...",
		"Oh and I recovered the strange crate you where hiding in, it will wait for you at the exit since you can't carry it as... a beetle, muhaha. Yes, you shall now crawl through the passage as a beetle. There you go.",
	} },
}

-- Each turn waits for the next one; another word leaves it where it is.
local function turn(number)
	local word, text = talk[number][1], talk[number][2]
	if number == #talk then
		return { { word, text = text, reset = true, action = function(player) emperor.sets_free(player:own()) end } }
	end
	local answers = turn(number + 1)
	if talk[number + 1][1] == "278" then
		table.insert(answers, { "164", also = { "89" }, text = "Wrong answer human! Muahahaha.", reset = true })
	end
	return { { word, text = text, answers = answers } }
end

npc("Zumtah", {
	job = "sailor",
	outfit = { look = 51 },
	messages = {
		greet = "Another visitor to this constricted, cosy, calm realm, perfect except for an {exit}. Muhaha.",
		farewell = "Muhahaha.",
	},
	answers = {
		{ "job", text = "I wait. I wait for someone like you to come here. I wait for them to grow disconsolate. I wait for them to despair. And I wait for them to die. Muhahaha." },
		{ "name", also = { "djinn", "zumtah" }, text = "I am Zumtah, Zumtah the impeccable, Zumtah the marvellous, Zumtah the... the... eternal." },
		{ "zao", text = "The land you are currently dwelling in, human. Don't you have any sense of your surroundings?" },
		{ "humans", text = "I have seen many of them. I have seen many of them die. In here, with me. Perhaps you will be pleased to meet them. Not long and you will join their ranks. Muhaha." },
		{ "lizard", text = "Pesky creatures. Many of them have been brought here, many of them died here. Humans, lizards, beasts, they all die the same. Down here, with me. Muhahaha." },
		{ "zalamon", text = "What? What do you mean by that?" },
		{ "emperor", text = "Hmm, an old one. I don't care much about politics or power, as here, he has none. Here, only I have power. Muhaha." },
		{ "resistance", text = "What are you talking about, such things do not matter down here. Down here alone, isolated and broken. Muhaha." },
	},
}):answers({
	{
		"exit",
		text = "It's you, why did they throw you in here again? Anyway, I will just transform you once more. I also recovered your crate which will wait for you at the exit. There, feel free to go.",
		when = function(player) return emperor.get(player:own(), "ZumtahStatus") == 1 end,
		action = function(player) emperor.sets_free(player:own()) end,
	},
	turn(1)[1],
})
