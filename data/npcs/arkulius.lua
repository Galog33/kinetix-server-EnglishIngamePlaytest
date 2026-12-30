local GREETINGS = {
	"...if the expected constant is higher than... Hmmm, who are you?? What do you want?",
	"...then I could transform a spell to bend... How can anyone expect me to work under these conditions?? What do you want?",
	"...if my calculations are correct, I will be able to revive... Arrgghh!! What do you want?",
}

local QUEST = "U8_2.ElementalSpheres."
local QUESTLINE, SLAIN = QUEST .. "QuestLine", QUEST .. "BossStorage"
local LEVEL, NEUTRAL_MATTER = 80, 954

-- By vocation. ASSUMED(15.40): the sphere of the monks is not on the map, so
-- he has no mission for them yet.
local CALLINGS = {
	[VOCATION.BASE_ID.SORCERER] = {
		gems = "rubies", element = "fire", article = "a", concentrated = "fire or something similar",
		overlord = "Fire", soil = 941, rare = 946, praise = "an ETERNAL FLAME", others = "a knight, a druid, and a paladin", reward = 8039,
	},
	[VOCATION.BASE_ID.DRUID] = {
		gems = "emeralds", element = "earth", article = "an", concentrated = "earth or something similar",
		overlord = "Earth", soil = 940, rare = 947, praise = "MOTHER SOIL", others = "a knight, a paladin, and a sorcerer", reward = 8041,
	},
	[VOCATION.BASE_ID.PALADIN] = {
		gems = "sapphires", element = "ice", article = "an", concentrated = "ice or something similar",
		overlord = "Ice", soil = 944, rare = 942, praise = "a FLAWLESS ICE CRYSTAL", others = "a knight, a druid, and a sorcerer", reward = 8025,
	},
	[VOCATION.BASE_ID.KNIGHT] = {
		gems = "amethysts", element = "energy", article = "an", concentrated = "energy",
		overlord = "Energy", soil = 945, rare = 948, praise = "PURE ENERGY", others = "a druid, a paladin, and a sorcerer", reward = 8055,
	},
}
local ELEMENTAL = { 940, 941, 944, 945, 942, 946, 947, 948 } -- soils and what overlords leave

local npcHandler = npc("Arkulius", {
	outfit = { look = 130, body = 79, legs = 90, feet = 117, addons = 3 },
	says = {
		"...the arithmetical paradox has the same value in a metaphysical way, then...",
		"Oh my! Alverus!! Did you really...?!?! I have to recalculate it to make sure that I made no mistake.",
		"<mumbles>",
		"...the minimum square deviation could cause a dislocation, in a matter of fact...",
		"...it could be possible to bring the sphere to a destination where...",
		"Yes, that's it! The elementary particle are corresponding to the... the ... UNBELIEVEABLE!!!",
	},
	shop = {
		{ "energy soil", sell = 2000 },
		{ "eternal flames", sell = 5000 },
		{ "flawless ice crystal", sell = 5000 },
		{ "glimmering soil", sell = 2000 },
		{ "iced soil", sell = 2000 },
		{ "mother soil", sell = 5000 },
		{ "natural soil", sell = 2000 },
		{ "neutral matter", sell = 5000 },
		{ "pure energy", sell = 5000 },
		{ "reality splinter", sell = 5000 },
		{ "spirited soil", sell = 2000 },
	},
	messages = {
		walkaway = "Good bye and please stay away, okay?",
		farewell = "At last! Good things come to those who wait.",
	},
	answers = {
		{ "job", text = "How dare you asking me this?!? I'm Arkulius - Master of Elements, the HEADMASTER of this academy!!" },
		{ "name", text = "I'm Arkulius - Master of Elements, the headmaster of this academy." },
		{ "help", text = "I have better things to do than helping you. See that ice statue over there? My dear friend Alverus needs to be revived!" },
		{ "time", text = "Time is an illusion and completely irrelevant to me." },
		{ "weapon", text = "Weapons are for those people who aren't able to use their heads or better what's INSIDE their heads. No offence <coughs>." },
		{ "pits of inferno", text = "Yeye, I believe you almost feel like home among all those brainless creatures!" },
	},
})

local function calling(player)
	return CALLINGS[player:getVocation():getBaseId()]
end

local function on_step(step, check)
	return function(player)
		return player:own():quest(QUESTLINE) == step and calling(player) ~= nil and (not check or check(player))
	end
end

local function new_to_it(check)
	return function(player)
		return player:own():quest(QUESTLINE) < 1 and calling(player) ~= nil and (not check or check(player))
	end
end

local function carries_any(player)
	for _, item in ipairs(ELEMENTAL) do
		if player:getItemCount(item) > 0 then
			return true
		end
	end
	return false
end

local function brings_rare(player)
	return player:getItemCount(calling(player).rare) > 0
end

local FAKE = "Where did you get that?? It must be fake. Travel to the elemental sphere, summon an Overlord and try to get some rare elemental matter from him."

npcHandler:setCallback(CALLBACK_GREET, function()
	npcHandler:setMessage(MESSAGE_GREET, GREETINGS[math.random(#GREETINGS)])
	return true
end)

npcHandler:answers({
	{
		"alverus",
		text = {
			"It happened while he carried out an experiment concerning the creation of the elemental {shrines}. I still get goose bumps just by thinking of it. ...",
			"You need to know about the process of creating an elemental shrine to understand it completely, but I don't want to go into detail now. ...",
			"Anyway, his spell had a different outcome than he had planned. He accidentally created an Ice Overlord, pure living elemental ice, who froze him in a blink of an eye.",
		},
	},
	{
		"shrine",
		text = {
			"The creation of the elemental shrines is a really complex matter. They are actually nodes, locations where the matching elemental sphere is very close. ...",
			"The shrine itself is like a portal between our world and the elemental {sphere} and enables us to use the elemental energy emerging from it.",
		},
	},
	{
		"sphere",
		when = function(player)
			return player:getLevel() >= LEVEL
		end,
		text = {
			"There are four spheres we know of: ice, fire, earth and energy. ....<mumbles> Hmmm, should I ask or not?....The heck with it! Now that you know about the spheres ...",
			"I found a way to visit them. It's VERY dangerous and there is a decent chance that you won't come back BUT if you succeed you'll write history!!! Ask me about that {mission} if you're interested.",
		},
	},
	{
		"mission",
		also = { "quest" },
		when = new_to_it(function(player)
			return player:getLevel() < LEVEL
		end),
		text = "I'm sorry this task is highly dangerous and I need experienced people for it.",
	},
	{ "mission", also = { "quest" }, when = new_to_it(carries_any), text = FAKE },
	{
		"mission",
		also = { "quest" },
		when = new_to_it(),
		text = function(player)
			local it = calling(player)
			return {
				("Okay, listen closely: First of all, you need to gather 20 enchanted %s in order to go to the %s sphere. Deep under the academy, one floor below the elemental shrines, there is a machine. Put the gems in there and activate it. ..."):format(it.gems, it.element),
				("Once you got there, find a way to gather elemental %s in any form. You will face %s elementals, that's for sure, but I don't know how the %s is stored. ..."):format(it.element, it.element, it.element),
				("Anyway, there should be a way to use that %s and strengthen one of the elementals. If my calculations are right, you will create %s %s Overlord who hopefully will consist of some sort of 'concentrated' %s. ..."):format(
					it.element == "energy" and "energy" or "elemental " .. it.element, it.article, it.overlord, it.concentrated
				),
				"THAT'S what we need!! Are you in on it?",
			}
		end,
		answers = {
			{
				"yes",
				text = "Good, don't waste time! Come back here when you have the elemental object!",
				reset = true,
				action = function(player)
					player:own():set_quest(QUESTLINE, 1)
				end,
			},
		},
	},
	{
		"mission",
		also = { "quest" },
		when = on_step(1, function(player)
			return not brings_rare(player)
		end),
		text = function(player)
			return ("You need some kind of pure elemental soil from the %s Overlord. Come back when you've got it."):format(calling(player).overlord)
		end,
	},
	{
		"mission",
		also = { "quest" },
		when = on_step(1, function(player)
			return player:own():quest(SLAIN) < 1
		end),
		text = FAKE,
	},
	{
		"mission",
		also = { "quest" },
		when = on_step(1),
		text = function(player)
			local it = calling(player)
			return {
				("Impressive!! Let me take a look.......Ahh, %s! Now you need to find %s who also completed this first task. ..."):format(it.praise, it.others),
				"Go down in the cellar again. I prepared a room under the academy where it should be safe. Your task is to charge the machines with the elemental substances and summon the LORD OF THE ELEMENTS. ...",
				"When you use an obsidian knife on it's corpse you hopefully get some of the precious neutral matter. It's the only way to revive my dear friend Alverus!!",
			}
		end,
		action = function(player)
			player:own():set_quest(QUESTLINE, 2)
		end,
	},
	{
		"mission",
		also = { "quest" },
		when = on_step(2, function(player)
			return player:getItemCount(NEUTRAL_MATTER) > 0
		end),
		text = "AMAZING!! I'm going to start immediately with the research. If it turns out the way I expect it, Alverus will be revived soon!! Here, take this as a reward and try to collect more of this substance. I'll make you a good offer, I promise. ",
		action = function(player)
			if player:removeItem(NEUTRAL_MATTER, 1) then
				player:own():set_quest(QUESTLINE, 3)
				player:own():hand(calling(player).reward, 1)
			end
		end,
	},
})
