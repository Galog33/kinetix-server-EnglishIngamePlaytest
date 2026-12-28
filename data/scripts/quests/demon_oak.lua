-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Demon Oak, locked up in the Plains of Havoc. One at a time may go in, and
-- each of its four parts takes ten blows of the hallowed axe of Oldrak.
-- ASSUMED(15.40): as players tell on TibiaWiki; how one gets out again and how
-- often the roots and the bonebeasts come are ours.
local findings = include("quests/findings")

local at = world.position
local QUEST = "U8_2.TheDemonOak."
local DONE, PROGRESS = QUEST .. "Done", QUEST .. "Progress"
local KILLED, TOLD, REWARDED = 1, 2, 3 -- how far `Done` is
local HOLY_ICON, HALLOWED_AXE = 9388, 919
local LEVEL = 120

local OAK, OUTSIDE, INSIDE = at(32716, 32351, 7), at(32716, 32340, 7), at(32716, 32347, 7)
local ground = world.region({ areas = { { 32704, 32345, 32728, 32360, 7 } } })

------------------------------------------------------------- the way in and out

local function may_enter(player)
	if player:quest(DONE) >= KILLED or #ground:players() > 0 then
		return false
	elseif player:level() < LEVEL then
		player:say("LEAVE LITTLE FISH, YOU ARE NOT WORTH IT!", OAK, player)
		return false
	end
	return player:quest(PROGRESS) >= 1 or player:carries(HOLY_ICON) > 0
end

on.step_in({
	unique_id = 9000,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		elseif not may_enter(player) then
			player:teleport(OUTSIDE)
			return world.effect(OUTSIDE, "teleport")
		end
		if player:quest(PROGRESS) < 1 then
			player:take(HOLY_ICON)
			player:set_quest(PROGRESS, 1)
			player:message("It seems that you have discovered an 'Ultimate Challenge'.")
		end
		-- What someone else left behind is not theirs to face.
		ground:remove_monsters()
		player:teleport(INSIDE)
		world.effect(INSIDE, "teleport")
		player:say("I AWAITED YOU! COME HERE AND GET YOUR REWARD!", OAK, player)
	end,
})

local PARTS = {
	[914] = { -- the bird
		blows = QUEST .. "AxeBlowsBird",
		fifth = { "Lich", "Lich", "Lich" }, tenth = { "Dark Torturer", "Blightwalker" },
	},
	[915] = { -- the left spiked ball
		blows = QUEST .. "AxeBlowsLeft",
		fifth = { "Braindeath", "Braindeath", "Braindeath", "Bonebeast" }, tenth = { "Betrayed Wraith", "Betrayed Wraith" },
	},
	[916] = { -- the right one
		blows = QUEST .. "AxeBlowsRight",
		fifth = { "Banshee", "Banshee", "Banshee" }, tenth = { "Grim Reaper" },
	},
	[917] = { -- the face
		blows = QUEST .. "AxeBlowsFace",
		fifth = { "Giant Spider", "Giant Spider", "Lich" }, tenth = { "Undead Dragon", "Hand of Cursed Fate" },
	},
}
local BLOWS = 10 -- that each part takes

local function is_dead(player)
	for _, part in pairs(PARTS) do
		if player:quest(part.blows) < BLOWS then
			return false
		end
	end
	return true
end

local function leave(player)
	player:teleport(OUTSIDE)
	world.effect(OUTSIDE, "teleport")
	if is_dead(player) and player:quest(DONE) < KILLED then
		player:set_quest(DONE, KILLED)
		player:set_quest(PROGRESS, 3)
		player:message("Tell Oldrak about your great victory against the demon oak.")
	end
end

-- No path leads out of there: whoever gives up climbs over the dead tree by
-- which they came in, and whoever won may strike the oak once more.
on.use({
	position = at(32716, 32345, 7),
	run = function(use)
		if not ground:contains(use.player:position()) or #ground:monsters() > 0 then
			return false
		end
		leave(use.player)
	end,
})

-------------------------------------------------------------------- the blows

local COMES_AT = {
	at(32714, 32348, 7), at(32712, 32349, 7), at(32711, 32351, 7), at(32713, 32354, 7),
	at(32716, 32354, 7), at(32719, 32354, 7), at(32721, 32351, 7), at(32719, 32348, 7),
}
local BONEBEASTS, BONEBEAST_CHANCE = { "Bonebeast", "Bonebeast", "Bonebeast", "Bonebeast" }, 10
local CURSES = {
	"MY ROOTS ARE SHARP AS A SCYTHE! FEEL IT?!?", "CURSE YOU!", "RISE, MINIONS, RISE FROM THE DEAD!!!!",
	"AHHHH! YOUR BLOOD MAKES ME STRONG!", "GET THE BONES, HELLHOUND! GET THEM!!", "GET THERE WHERE I CAN REACH YOU!!!",
	"ETERNAL PAIN AWAITS YOU! NICE REWARD, HUH?!?!", "YOU ARE GOING TO PAY FOR EACH HIT WITH DECADES OF TORTURE!!",
	"ARGG! TORTURE IT!! KILL IT SLOWLY MY MINION!!",
}

local function summon(names)
	for _, name in ipairs(names) do
		world.monster(name, COMES_AT[math.random(#COMES_AT)])
	end
end

on.use({
	type = HALLOWED_AXE,
	run = function(use)
		local player, part = use.player, use.target and use.target:is_item() and PARTS[use.target:type()]
		if not part or not ground:contains(player:position()) then
			return false
		end
		local place, blows = use.target:position(), player:quest(part.blows)
		if blows >= BLOWS then
			if is_dead(player) and #ground:monsters() == 0 then
				return leave(player)
			end
			return world.effect(place, "poff")
		end
		blows = blows + 1
		player:set_quest(part.blows, blows)
		local curse = CURSES[math.random(#CURSES)]
		if is_dead(player) then
			curse = "HOW IS THAT POSSIBLE?!? MY MASTER WILL CRUSH YOU!! AHRRGGG!"
			summon({ "Demon" })
		elseif blows == BLOWS then
			summon(part.tenth)
		elseif blows == BLOWS / 2 then
			summon(part.fifth)
		elseif math.random(100) <= BONEBEAST_CHANCE then
			summon(BONEBEASTS)
		end
		world.effect(place, "blood")
		player:say(curse, OAK)
		player:say("-krrrrak-", place)
		player:wound({ element = "earth", from = 300, effect = "big plants" })
	end,
})

-- Its roots, under the ground around it.
local ROOTS, ROOTS_CHANCE = 918, 24 -- one step in so many
on.step_in({
	type = ROOTS,
	run = function(step)
		local player = step.creature
		if player:is_player() and math.random(ROOTS_CHANCE) == 1 then
			player:wound({ element = "earth", from = 270, to = 310, effect = "big plants" })
		end
	end,
})

------------------------------------------------------------------ what it calls

local LURES = {
	"Release me and you will be rewarded greatefully!",
	"What is this? Demon Legs lying here? Someone might have lost them.",
	"I'm trapped, come here and free me fast!!",
	"I can bring your beloved back from the dead, just release me!",
	"What a nice shiny golden armor. Come to me and you can have it!",
	"Find a way in here and release me! Pleeeease hurry!",
	"You can have my demon set, if you help me get out of here!",
}
local around = world.region({ areas = { { 32701, 32336, 32731, 32366, 7 } } })

-- To whoever is near, as long as nobody fights it.
local function lure(player)
	if #ground:players() == 0 then
		player:say(LURES[math.random(#LURES)], OAK, player)
	end
end

on.every(15, function()
	for _, player in ipairs(around:players()) do
		lure(player)
	end
end)

on.step_in({
	unique_id = { 9001, 9002, 9003, 9004, 9005 },
	run = function(step)
		if step.creature:is_player() then
			lure(step.creature)
		end
	end,
})

------------------------------------------------------------------- the reward

-- The grave of Yesim Adeit, for whoever Oldrak told about it.
on.use({
	unique_id = 1001,
	run = function(use)
		if use.player:quest(DONE) < TOLD then
			return false
		end
		use.player:teleport(at(32714, 32398, 8))
		world.effect(use.player:position(), "teleport")
	end,
})

for chest, reward in pairs({
	[1002] = { 3389, "demon legs" },
	[1003] = { 8077, "a rainbow shield" },
	[1004] = { 14768, "a thorn spitter" },
	[1005] = { 14769, "a spellbook of ancient arcana" },
}) do
	findings.add({
		unique_id = chest, quest = DONE, from = TOLD, to = REWARDED,
		gives = { { reward[1], 1 } }, found = ("You have found %s."):format(reward[2]), empty = "It's empty.",
	})
end
