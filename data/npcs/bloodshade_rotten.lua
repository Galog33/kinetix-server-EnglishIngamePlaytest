local bakragore = include("quests/bakragore")

local ACCESS = "rotten_blood.access"

local function was_told(player)
	return (player:own():data(ACCESS) or 0) >= 5
end

local function is_pure(player)
	local level, final = bakragore:level(player:own())
	return level == 0 and not final
end

local function still_waits(player)
	return bakragore:wait_left(player:own()) > 0
end

local function has_both(player)
	local level, final = bakragore:level(player:own())
	return final and level > 0
end

local function clear_all(player)
	bakragore:clear(player:own(), true)
end

local gone, kept = "So be it. The taints are gone.", "Then keep them."

local npcHandler = npc("Bloodshade Rotten", {
	name = "A Bloodshade",
	outfit = { look = 1414 },
	still = true,
	messages = {
		greet = "Mortal! If you are on a {quest} to serve the blood god, my master - be greeted!",
		walkaway = "Bye.",
		farewell = "Bye, |PLAYERNAME|.",
	},
})

-- ASSUMED(15.40): that it takes the taints, all or only the regular ones, after
-- 68 hours is known; its sentences are not.
npcHandler:answers({
	{ "taint", when = is_pure, text = "You do not bear any taint of Bakragore, mortal." },
	{ "taint", when = still_waits, text = "Your last taint is still too fresh. Come back when 68 hours have passed since you received it." },
	{
		"taint", when = has_both, text = "Do you want to lose {all} taints or only the {regular} ones?",
		answers = {
			{ "regular", text = gone, action = function(player) bakragore:clear(player:own()) end },
			{ "all", text = gone, action = clear_all },
			{ "no", text = kept },
		},
	},
	{ "taint", text = "Do you want me to take your taints from you?", yes = { text = gone, action = clear_all }, no = kept },
	{ "quest", when = was_told, text = "You already have started this quest." },
	{
		"quest", action = function(player) player:own():set_data(ACCESS, 5) end,
		text = {
			"First you must fight the two pairs of evil twins that lurk in the realm beyond here. ...",
			"Only when you are victorious over all four of them, your path to the source of vileness, the path to Bakragore will be opened. ...",
			"And even this victory will only be the beginning.",
		},
	},
})
