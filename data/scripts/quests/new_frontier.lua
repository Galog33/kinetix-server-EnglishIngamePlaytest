-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The New Frontier: the ways of Farmine and Zao, the bait of the beavers, the
-- trial of the Mooh'Tah master and the prison of the lizards. The arena is in
-- `scripts/fights` and who sends the player around in `npcs`.
local places, hunts = include("quests/places"), include("quests/hunts")
local passages, findings = include("quests/passages"), include("quests/findings")
local farmine = include("quests/farmine")

local at = world.position

-------------------------------------------------------------- the way outside

for _, y in ipairs({ 31532, 31533 }) do
	on.step_in({
		position = at(33082, y, 7),
		run = function(step)
			local player = step.creature
			if player:is_player() and farmine.at(player) == 1 then
				farmine.set(player, { Questline = 2, Mission01 = 2 })
				player:say("You have found the passage through the mountains and can report about your success.")
			end
		end,
	})
end

----------------------------------------------------------------- the elevators

-- Whoever stands on a switch goes to the other end of its shaft. The city and
-- the mines have three stages, and each player sees the one they brought about.
local OUTSIDE, CARPET_BELOW, CARPET_ABOVE = at(32993, 31547, 4), at(32991, 31539, 4), at(32991, 31539, 1)
local MINES = at(33065, 31489, 15)
local CITY = { at(33061, 31527, 14), at(33061, 31527, 12), at(33061, 31527, 10) }
local MINE_LIFT = { at(33055, 31527, 14), at(33055, 31527, 12), at(33055, 31527, 10) }

local function stage(player)
	local questline = farmine.at(player)
	return questline >= 19 and 3 or questline >= 9 and 2 or 1
end

local shafts = {
	{ OUTSIDE, function(player) return CITY[stage(player)] end },
	{ MINES, function(player) return MINE_LIFT[stage(player)] end },
	{ CARPET_BELOW, CARPET_ABOVE },
	{ CARPET_ABOVE, CARPET_BELOW },
}
for floor = 1, 3 do
	shafts[#shafts + 1] = { CITY[floor], OUTSIDE }
	shafts[#shafts + 1] = { MINE_LIFT[floor], MINES }
end

local function other_end(player)
	local here = player:position()
	for _, shaft in ipairs(shafts) do
		if shaft[1] == here then
			return type(shaft[2]) == "function" and shaft[2](player) or shaft[2]
		end
	end
end

on.use({
	action_id = 30002,
	run = function(use)
		local lever, player = use.item, use.player
		if lever:type() == places.PULLED then
			return lever:become(places.LEVER)
		end
		lever:become(places.PULLED)
		local to = other_end(player)
		if not to then
			return world.effect(use.at, "poff")
		end
		world.effect(player:position(), "teleport")
		player:teleport(to)
		world.effect(to, "teleport")
	end,
})

------------------------------------------------------------- the beaver bait

local BAIT = 9843
local trees = {
	{
		at = at(32474, 31947, 7), mark = "Mission02.Beaver2", brings = { { "Thieving Squirrel", 1 } }, steals = true,
		says = "You've marked the tree, but its former inhabitant has stolen your bait! Get it before it runs away!",
	},
	{
		at = at(32515, 31927, 7), mark = "Mission02.Beaver1", brings = { { "War Wolf", 1 }, { "Wolf", 4 } },
		says = "You have marked the tree but it seems someone marked it already! He is not happy with your actions and he brought friends!",
	},
	{
		at = at(32458, 31997, 7), mark = "Mission02.Beaver3", brings = { { "Enraged Squirrel", 4 } },
		says = "You have marked the tree, but you also angered the squirrel family who lived on it!",
	},
}

local function mark(player, bait, tree)
	if farmine.at(player) ~= 5 or farmine.get(player, tree.mark) > 0 then
		return
	end
	farmine.set(player, { [tree.mark] = 1 })
	player:say(tree.says)
	for _, row in ipairs(tree.brings) do
		for _ = 1, row[2] do
			local monster = world.monster(row[1], tree.at)
			if monster then
				world.effect(monster:position(), "teleport")
			end
		end
	end
	if tree.steals then
		bait:remove()
	end
end

on.use({
	type = BAIT,
	run = function(use)
		for _, tree in ipairs(trees) do
			if use.at == tree.at then
				return mark(use.player, use.item, tree)
			end
		end
		return false
	end,
})

------------------------------------------------------- the tribe and the mine

-- The vines between the mountain side and the camp of the tribe.
for from, to in pairs({ [at(33021, 31536, 4)] = at(33022, 31536, 6), [at(33021, 31536, 6)] = at(33021, 31536, 4) }) do
	on.use({
		position = from,
		run = function(use)
			use.player:teleport(to)
			world.effect(to, "poff")
		end,
	})
end

hunts.advance({ monster = "Shard of Corruption", quest = farmine.QUEST .. "Questline", from = 11, to = 12 })

-- Two ways that the tomes of knowledge open, see Cael.
on.step_in({
	position = at(33345, 31116, 7),
	run = function(step)
		if step.creature:is_player() and farmine.get(step.creature, "CorruptionHole") < 1 then
			step.creature:teleport(step.from)
			world.effect(step.from, "teleport")
		end
	end,
})
for _, x in ipairs({ 33004, 33005 }) do
	passages.open({
		position = at(x, 31540, 0),
		to = at(33197, 31347, 6),
		may = function(player) return farmine.get(player, "SnakeHeadTeleport") == 1 end,
	})
end

--------------------------------------------- the trial of the Mooh'Tah master

-- Who stays alive with him for two minutes passes. One at a time.
local MASTER, TRIAL = "Mooh'Tah Master", 2 * 60
local RING, MIDDLE = world.region({ areas = { { 33147, 31411, 33160, 31421, 7 } } }), at(33154, 31415, 7)
local BESIDE_THE_RING = at(33145, 31419, 7)

local tried -- { number, timer } of who is in there

local function passes(player)
	tried = nil
	player:teleport(BESIDE_THE_RING)
	farmine.set(player, { Questline = 18, Mission06 = 3 })
	player:say("You have braved the trial of the Mooh'Tah master.")
end

passages.open({
	position = at(33146, 31413, 6),
	to = MIDDLE,
	may = function(player)
		if farmine.at(player) ~= 17 then
			return false, "You don't have access to this area."
		end
		return not tried, "Someone else is being tested right now."
	end,
	passed = function(player)
		if #RING:monsters(MASTER) == 0 then
			world.monster(MASTER, at(33154, 31413, 7))
		end
		tried = { player:number(), (after(TRIAL * 1000, passes, player)) }
	end,
})
RING:on_leave(function(creature)
	if tried and creature:is_player() and creature:number() == tried[1] then
		cancel(tried[2])
		tried = nil
	end
end)
on.login(function(player)
	if RING:contains(player:position()) then
		player:teleport(BESIDE_THE_RING)
	end
end)

----------------------------------------------------- the prison of the lizards

local CELL = at(33170, 31253, 11)
for x = 33169, 33171 do
	passages.open({
		position = at(x, 31253, 10),
		to = CELL,
		effect = "poff",
		passed = function(player)
			if farmine.at(player) == 21 then
				farmine.set(player, { Questline = 22, ["Mission07.1"] = 2, Mission08 = 1 })
				player:say("So far for the negotiating peace. Now you have other problems to handle.")
			end
		end,
	})
end

findings.add({
	position = at(33165, 31249, 11),
	quest = farmine.QUEST .. "Mission07.HiddenNote",
	gives = { { 8747, 1 } },
	found = "You have found a piece of paper.",
	taken = function(_, items)
		items[1]:set_attribute("text", "Go to the secret door to the north")
	end,
})
on.use({
	position = at(33170, 31248, 11),
	run = function(use)
		local player, behind = use.player, at(33170, 31247, 11)
		if farmine.get(player, "Mission07.HiddenNote") ~= 1 then
			return false
		end
		player:teleport(behind)
		world.effect(behind, "poff")
		if farmine.at(player) == 22 then
			farmine.set(player, { Questline = 23 })
		end
	end,
})

-- Out only for who has a deal with the master of Ztiss.
passages.open({
	position = at(33163, 31227, 11),
	to = at(33145, 31247, 6),
	may = function(player)
		return farmine.get(player, "Mission08") >= 2, "You don't have access to this area."
	end,
})

-------------------------------------------------------- the ancient armor

on.use({
	position = at(33053, 31020, 7),
	run = function(use)
		local player = use.player
		if farmine.at(player) ~= 26 then
			return player:message("You have already taken the outfit. Ask Chrak about your mission.")
		end
		player:give_outfit("Warmaster", 0)
		farmine.set(player, { Questline = 27, ["Mission09.RewardDoor"] = 1 })
		player:message("You have gained your new outfit and may leave the reward room now!")
	end,
})
