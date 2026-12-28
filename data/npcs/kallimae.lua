local npcHandler = npc("Kallimae", {
	job = "trader",
	outfit = { look = 1199, head = 95, body = 52, feet = 71, addons = 1 },
	messages = {
		greet = "Greetings. How can I help you?",
		walkaway = "Well, bye then.",
	},
})

local QUEST = "U12_20.KilmareshQuest."
local HELPERS = { "Eighth.Yonan", "Eighth.Narsai", "Eighth.Shimun", "Eighth.Tefrit" }
local OMENS = { "Tem.Bleeds", "Eleven.Basin", "Omens.Goanna" }
local CORDON = 31572 -- blue and golden cordon

local function at(name, step)
	return function(player)
		return player:own():quest(QUEST .. name) == step
	end
end

local function ingredients_brought(player)
	for _, name in ipairs(HELPERS) do
		if player:own():quest(QUEST .. name) ~= 3 then
			return false
		end
	end
	return player:own():quest(QUEST .. "Nine.Owl") == 0
end

local function omens_seen(player)
	for _, name in ipairs(OMENS) do
		if player:own():quest(QUEST .. name) ~= 1 then
			return false
		end
	end
	return player:own():quest(QUEST .. "Nine.Owl") == 2
end

npcHandler:answers({
	{
		"mission",
		text = "Our midnight rituals are at risk, for we are short of ingredients. Would you help us to gather them?",
		when = at("Sixth.Favor", 11),
		yes = {
			text = "Bastesh may bless you! Speak to Yonan, Narsai, Shimun and Tefrit. Each of them will tell you what is missing.",
			reset = true,
			action = function(player)
				player:own():set_quest(QUEST .. "Set.Ritual", 1)
				for _, name in ipairs(HELPERS) do
					player:own():set_quest(QUEST .. name, 1)
				end
				player:own():set_quest(QUEST .. "Sixth.Favor", 12)
			end,
		},
		no = "A pity.",
	},
	{
		"mission",
		text = {
			"The ingredients are complete, thank you! Now undertake the Midnight Pilgrimage and look for the omens once foretold by Bastesh. ...",
			"Seek an owl where no owl lives, in the small temple north of the Nykri Delta. A tree that bleeds, at the western Green Belt. A goanna that bears the sun, far in the east. And a basin filled with blood beneath the city.",
		},
		when = ingredients_brought,
		reset = true,
		action = function(player)
			player:own():set_quest(QUEST .. "Nine.Owl", 1)
		end,
	},
	{
		"mission",
		text = "You have seen all the omens! The visions have come true. Take this blue and golden cordon as a sign of our gratitude. Alyxo, the medusa, may need your help as well.",
		when = omens_seen,
		reset = true,
		action = function(player)
			player:own():set_quest(QUEST .. "Eleven.Basin", 2)
			player:own():set_quest(QUEST .. "Twelve.Boss", 1)
			player:own():hand(CORDON)
		end,
	},
	{
		"mission",
		text = "There are omens you have not seen yet: the owl, the tree that bleeds, the goanna with the sun on its hide and the basin filled with blood.",
		when = function(player)
			return player:own():quest(QUEST .. "Nine.Owl") >= 1 and player:own():quest(QUEST .. "Eleven.Basin") < 2
		end,
	},
})
