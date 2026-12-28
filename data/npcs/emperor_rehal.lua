local npcHandler = npc("Emperor Rehal", {
	outfit = { look = 66 },
})

local BEREGAR = "U8_4.TheHiddenCityOfBeregar."

local function at(quest, step)
	return function(player)
		return player:own():quest(BEREGAR .. quest) == step
	end
end

local function goes_to(quest, step, starts)
	return function(player)
		player:own():set_quest(BEREGAR .. quest, step)
		if starts then
			player:own():set_quest(BEREGAR .. "DefaultStart", 1)
		end
	end
end

local function is_new(quest)
	return function(player)
		return player:own():quest(BEREGAR .. quest) < 1
	end
end

local errands = include("quests/errands")
local RING, DWARVEN_LEGS = 8777, 3398

npcHandler:answers({
	{ "hail emperor", text = "May Fire and Earth bless you, stranger. What leads you to Beregar, the dwarven city?", greets = true },
	{
		"nokmir", when = at("JusticeForAll", 1),
		text = "I always liked him and I still can't believe that he really stole that ring.",
		answers = { {
			"grombur", text = "He's very ambitious and always volunteers for the long shifts.",
			action = goes_to("JusticeForAll", 2), reset = true,
		} },
	},
	{
		"nokmir",
		when = function(player)
			return at("JusticeForAll", 4)(player) and errands.carries(player, { { RING, 1 } })
		end,
		text = {
			"Interesting. The fact that you have the ring means that Nokmir can't have stolen it. Combined with the information Grombur gave you, the case appears in a completely different light. ...",
			"Let there be justice for all. Nokmir is innocent and acquitted from all charges! And Rerun... I want him in prison for this malicious act!",
		},
		action = function(player)
			errands.take(player, { { RING, 1 } })
			goes_to("JusticeForAll", 5)(player)
		end,
	},
	{
		"mission",
		when = function(player)
			return is_new("RoyalRescue")(player) and player:own():quest(BEREGAR .. "JusticeForAll") > 4
		end,
		text = "As you have proven yourself trustworthy I'm going to assign you a special mission. Are you interested?",
		yes = {
			text = {
				"Splendid! My son Rehon set off on an expedition to the deeper mines. He and a group of dwarfs were to search for new veins of crystal. Unfortunately they have been missing for 2 weeks now. ...",
				"Find my son and if he's alive bring him back. You will find a reactivated ore wagon tunnel at the entrance of the great citadel which leades to the deeper mines. If you encounter problems within the tunnel go ask Xorlosh, he can help you.",
			},
			action = goes_to("RoyalRescue", 1), reset = true,
		},
		no = "Alright then, come back when you are ready.",
	},
	{
		"mission", when = at("RoyalRescue", 7),
		text = "My son was captured by trolls? Doesn't sound like him, but if you say so. Now you want a reward, huh? ...",
		yes = {
			text = "Look at these dwarven legs. They were forged years ago by a dwarf who was rather tall for our kind. I want you to have them. Thank you for rescuing my son |PLAYERNAME|.",
			action = function(player)
				goes_to("RoyalRescue", 8)(player)
				player:own():hand(DWARVEN_LEGS, 1)
			end,
			reset = true,
		},
	},
	{
		"promot",
		text = "I can promote you for 20000 gold coins. Do you want me to promote you?",
		yes = { run = StdModule.promotePlayer, with = { monk = true, cost = 20000, level = 20, text = "Congratulations! You are now promoted." } },
		no = "Alright then, come back when you are ready.",
	},
})
