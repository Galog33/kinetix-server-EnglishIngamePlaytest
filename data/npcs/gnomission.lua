local bigfoots = include("quests/bigfoots")

local KILLS_TO_TRADE = 20

-- The spoils that open a warzone for good. A warzone is only open to who beat
-- the one before it, and `WarzoneStatus` is one more than those beaten.
local SPOILS = {
	{ "snippet", 16136, "one", "a Deathstrike's snippet" },
	{ "hat", 16205, "two", "a Gnomevil's hat" },
	{ "lash", 16206, "three", "an Abyssador's lash" },
}

local function access(warzone)
	return ("Warzone%dAccess"):format(warzone)
end

local function has_rank(player)
	return bigfoots.rank(player:own()) >= 4
end

local function trades_spoil(warzone)
	local word, kind, number, called = unpack(SPOILS[warzone])
	local function row(when, text, action)
		return { word, when = when, text = text, action = action, reset = true }
	end
	return {
		row(function(player)
			return not has_rank(player)
		end, "It seems you did not even set one big foot into the warzone, I am sorry."),
		row(function(player)
			return bigfoots.get(player:own(), access(warzone)) > 0
		end, "We've already talked about that."),
		row(function(player)
			return bigfoots.get(player:own(), "WarzoneStatus") < warzone
		end, "You need to defeat the boss of the warzone before that one first."),
		row(function(player)
			return player:own():carries(kind) > 0
		end, ("As a war hero you are allowed to use the warzone teleporter %s for free!"):format(number), function(player)
			if player:own():take(kind, 1) then
				bigfoots.set(player:own(), { [access(warzone)] = 2 })
			end
		end),
		row(nil, ("I can't let you enter the warzone teleporter %s for free, unless you hand me %s. But you can still always use a red teleport crystal."):format(number, called)),
	}
end

local spoils = {}
for warzone = 1, #SPOILS do
	for _, row in ipairs(trades_spoil(warzone)) do
		spoils[#spoils + 1] = row
	end
end

local npcHandler = npc("Gnomission", {
	outfit = { look = 493, head = 41, body = 115, legs = 100, feet = 95 },
	shop = {
		{ "arbalest", sell = 42000 },
		{ "arcane staff", sell = 42000 },
		{ "baby seal doll", sell = 20000 },
		{ "bejeweled ship's telescope", sell = 20000 },
		{ "blade of corruption", sell = 60000 },
		{ "bloody edge", sell = 30000 },
		{ "blue legs", sell = 15000 },
		{ "blue rose", sell = 250 },
		{ "bright sword", sell = 6000 },
		{ "ceremonial ankh", sell = 20000 },
		{ "claw of 'the noxious spawn'", id = 9392, sell = 15000 },
		{ "claw of 'The Noxious Spawn'", id = 9393, sell = 15000 },
		{ "claw of 'The Noxious Spawn'", id = 9394, sell = 15000 },
		{ "claw of 'The Noxious Spawn'", id = 9395, sell = 15000 },
		{ "claw of 'The Noxious Spawn'", id = 9397, sell = 15000 },
		{ "claw of 'The Noxious Spawn'", id = 9398, sell = 15000 },
		{ "crystal wand", sell = 10000 },
		{ "demon helmet", sell = 40000 },
		{ "dragon robe", sell = 50000 },
		{ "dwarven axe", sell = 1500 },
		{ "dwarven legs", sell = 40000 },
		{ "egg of the many", id = 9606, sell = 15000 },
		{ "executioner", sell = 55000 },
		{ "frozen starlight", sell = 20000 },
		{ "golden amulet", sell = 2000 },
		{ "golden fafnar trophy", id = 9626, sell = 10000 },
		{ "golden sickle", sell = 1000 },
		{ "greenwood coat", sell = 50000 },
		{ "marlin trophy", sell = 5000 },
		{ "modified crossbow", sell = 10000 },
		{ "mucus plug", sell = 500 },
		{ "mushroom pie", buy = 150 },
		{ "orichalcum pearl", sell = 40 },
		{ "ornamented shield", sell = 1500 },
		{ "panda teddy", sell = 30000 },
		{ "pet pig", sell = 1500 },
		{ "purple tome", sell = 2000 },
		{ "red tome", sell = 2000 },
		{ "runed sword", sell = 45000 },
		{ "sea serpent trophy", sell = 10000 },
		{ "silkweaver bow", sell = 12000 },
		{ "silver fafnar trophy", id = 9627, sell = 1000 },
		{ "silver rune emblem explosion", id = 11607, sell = 5000 },
		{ "silver rune emblem heavy magic missile", id = 11605, sell = 5000 },
		{ "silver rune emblem sudden death", id = 11609, sell = 5000 },
		{ "silver rune emblem ultimate healing", id = 11603, sell = 5000 },
		{ "souleater trophy", sell = 7500 },
		{ "star amulet", sell = 500 },
		{ "statue of abyssador", id = 16232, sell = 4000 },
		{ "statue of deathstrike", id = 16236, sell = 3000 },
		{ "statue of devovorga", id = 4065, sell = 1500 },
		{ "statue of gnomevil", id = 16240, sell = 2000 },
		{ "stuffed dragon", sell = 6000 },
		{ "the avenger", sell = 42000 },
		{ "the ironworker", sell = 50000 },
		{ "trophy of jaul", id = 14224, sell = 4000 },
		{ "trophy of obujos", id = 14222, sell = 3000 },
		{ "trophy of tanjis", id = 14223, sell = 2000 },
		{ "unholy book", sell = 30000 },
		{ "windborn colossus armor", sell = 50000 },
	},
	messages = {
		greet = "Hello |PLAYERNAME|. You are probably eager to enter the {warzones}.",
	},
})

npcHandler:answers({
	{
		"warzones",
		text = {
			"There are three warzones. In each warzone you will find fearsome foes. At the end you'll find their mean master. The masters is well protected though. ...",
			"Make sure to talk to our gnomish agent in there for specifics of its' protection. ...",
			"Oh, and to be able to enter the second warzone you have to best the first. To enter the third you have to best the second. ...",
			"And you can enter each one only once every twenty hours. Your normal teleport crystals won't work on these teleporters. You will have to get {mission} crystals from Gnomally.",
		},
	},
	{
		"job",
		text = "I am responsible for our war {missions}, to {trade} with seasoned soldiers and rewarding war {heroes}. You have to be rank 4 to enter the {warzones}.",
	},
	{
		"hero",
		text = {
			"You can trade special spoils of war to get a permission to use the war teleporters to the area of the corresponding boss without need of mission crystals. ...",
			"Which one would you like to trade: the deathstrike's {snippet}, gnomevil's {hat} or the abyssador {lash}?",
		},
		answers = spoils,
	},
	{
		"mission",
		when = function(player)
			return not has_rank(player)
		end,
		text = "Sorry, you have not yet earned enough renown that we would risk your life in such a dangerous mission.",
	},
	{
		"mission",
		when = function(player)
			return bigfoots.get(player:own(), "WarzoneStatus") < 1
		end,
		text = "Fine, I grant you the permission to enter the warzones. Be warned though, this will be not a picnic. Better bring some friends with you. Bringing a lot of them sounds like a good idea.",
		action = bigfoots.moves({ sets = { WarzoneStatus = 1 } }),
	},
	{ "mission", text = "You have already accepted this mission." },
})

npcHandler:setCallback(CALLBACK_ON_TRADE_REQUEST, function(npc, player)
	if bigfoots.get(player:own(), "BossKills") >= KILLS_TO_TRADE then
		return true
	end
	npcHandler:say(("Only if you have killed %d of our major enemies in the warzones I am allowed to trade with you."):format(KILLS_TO_TRADE), npc, player)
	return false
end)
