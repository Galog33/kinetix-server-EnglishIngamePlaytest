-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Cursed Crystal: an ointment that unpetrifies, and wax for the ears.
local tools, findings, passages = include("tools/common"), include("quests/findings"), include("quests/passages")
local wanted = include("tools/quests")
local places = include("quests/places")
local at = world.position

local CRYSTAL = "U10_70.TheCursedCrystal."
local QUESTLINE, JOE = CRYSTAL .. "Questline", CRYSTAL .. "Oneeyedjoe"

local function is(target, kind)
	return target ~= nil and target:is_item() and target:type() == kind
end

-- The stairs between the levels of the cave.
for _, way in ipairs({
	{ at(31973, 32905, 11), at(31971, 32904, 10) },
	{ at(31973, 32905, 10), at(31975, 32911, 9) },
	{ at(32009, 32928, 9), at(32009, 32929, 10) },
	{ at(32009, 32928, 10), at(32009, 32929, 9) },
}) do
	passages.open({ position = way[1], to = way[2] })
end

on.step_in({
	position = { at(32017, 32917, 10), at(32017, 32918, 10) },
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		if player:quest(QUESTLINE) == 0 then
			player:set_quest(QUESTLINE, 1)
		end
		player:message("This small room could once have been a shrine of some kind. You discover an old inscription between two ornate stone walls.")
		player:message(
			"The text is partly crumbled: 'Take ... vial of emb... fl... and mix ... a medusa's bl.... Then .. the dust "
				.. "of ... crystal, so ... will get the Medusa's Ointm... powerful ... able to unpetrify ...")
	end,
})

------------------------------------------------- those who were there before

local PAPER, BELL = 2820, 21554
local LETTER = "I did it! I reached the crystal gardens! What beauty and splendor I have seen down there. Even more: "
	.. "I discovered a small subterranean lake - but Harry was there before me. And he did something strange: "
	.. "He ringed a small, transparent looking bell and immediately a big whirl appeared in the water. I suppose "
	.. "this is the mysterious way deeper into the caves we sought after for so long. But Harry, the coward, "
	.. "didn't dare to dive into the water. Instead he left the caverns and headed back to the surface. "
	.. "I must have this bell!"

local function before_the_blood(player)
	return player:quest(JOE) < 1
end

findings.add({
	position = at(31974, 32907, 8),
	quest = CRYSTAL .. "SheetOfPaper",
	may = before_the_blood,
	gives = { { PAPER, 1 } },
	found = "You have found a sheet of paper.",
	empty = "The pile of bones is empty.",
	taken = function(_, items)
		items[1]:set_attribute("text", LETTER)
	end,
})

findings.add({
	position = at(32031, 32914, 8),
	quest = CRYSTAL .. "SmallCrystalBell",
	may = before_the_blood,
	gives = { { BELL, 1 } },
	found = "You have found a small crystal bell.",
	empty = "The pile of bones is empty.",
})

-- The bell opens a whirl in the shallow water of the lake.
local VORTEX, WHIRLS_FOR = 7804, 10
local shallow = { 4809, 4810, 4811, 4812, 4813 }
local lake = world.region({ areas = { { 31957, 32935, 31966, 32942, 9 } } })
local whirls = false

on.use({
	type = BELL,
	run = function(use)
		local player, here = use.player, use.player:position()
		local in_water = false
		for _, kind in ipairs(shallow) do
			in_water = in_water or places.find(kind, here) ~= nil
		end
		if not lake:contains(here) or not in_water then
			return false
		elseif whirls then
			player:message("A vortex already exists in this area.")
			return
		end
		whirls = places.put(VORTEX, here) ~= nil
		if not whirls then
			return
		end
		world.effect(here, "white sound")
		player:message("As you use the small bell, an unearthly sound rings out sweetly. At the same moment, the lake's waters begin to whirl.")
		after(WHIRLS_FOR * 1000, function()
			places.take(VORTEX, here)
			whirls = false
		end)
	end,
})

on.step_in({
	type = VORTEX,
	run = function(step)
		if step.creature:is_player() and lake:contains(step.position) then
			step.creature:teleport(at(31961, 32938, 10))
			world.effect(step.creature:position(), "teleport")
		end
	end,
})

---------------------------------------------------------------- the ointment

local BLOOD, FLUID, MIXTURE, DUST, OINTMENT = 21504, 11466, 21505, 21507, 21506

findings.add({
	position = at(32022, 32918, 10),
	quest = JOE,
	may = function(player)
		return player:quest(CRYSTAL .. "SheetOfPaper") > 0
			and player:quest(CRYSTAL .. "SmallCrystalBell") > 0
			and player:quest(CRYSTAL .. "Time") < time()
	end,
	gives = { { BLOOD, 1 } },
	found = "You take some blood out of the hollow crystal. Hopefully it is actually a medusa's blood.",
	taken = function()
		world.effect(at(32022, 32918, 10), "red magic")
	end,
})

local function mix(one, other, into, text, done)
	for _, pair in ipairs({ { one, other }, { other, one } }) do
		on.use({
			type = pair[1],
			run = function(use)
				local player = use.player
				if not is(use.target, pair[2]) then
					player:refuse("Sorry, not possible.")
				elseif use.item:remove(1) and use.target:remove(1) then
					player:hand(into)
					player:message(text)
					if done then
						done(player)
					end
				end
			end,
		})
	end
end

mix(BLOOD, FLUID, MIXTURE, "You mixed the first ingredients to create a special ointment. But it isn't complete yet.")
mix(
	MIXTURE,
	DUST,
	OINTMENT,
	"You mixed the proper ingredients to create a special ointment. With this salve you may unpetrify a petrified object.",
	function(player)
		if player:quest(QUESTLINE) < 2 then
			player:set_quest(QUESTLINE, 2)
		end
	end
)

------------------------------------------------------- the wax and the scream

local HONEYCOMB, WAX, ovens = 5902, 9106, tools.set(2535, 2537, 2539, 2541)
local SCREAM, EVIL, SHATTERED, BACK_AFTER, crystal, NEAR = 10420, 10797, 10870, 5, at(31942, 32936, 10), 4

on.use({
	type = HONEYCOMB,
	run = function(use)
		local oven = use.target
		if not oven or not oven:is_item() or not ovens[oven:type()] or not use.item:remove(1) then
			return false
		end
		use.player:hand(WAX)
	end,
})

local function is_near(player)
	local here = player:position()
	return here.z == crystal.z and here:distance(crystal) <= NEAR
end

on.use({
	type = WAX,
	run = function(use)
		local player = use.player
		local on_itself = use.target and use.target:is_player() and use.target:number() == player:number()
		if not on_itself or player:quest(JOE) ~= 1 or not is_near(player) or not use.item:remove(1) then
			return false
		end
		player:set_quest(JOE, 2)
		player:message("You use the molten wax to plug your ears.")
		world.effect(player:position(), "yellow smoke")
	end,
})

on.use({
	type = OINTMENT,
	run = function(use)
		-- Others want something unpetrified too.
		if wanted.serve("ointment", use) then
			return
		end
		local player, scream = use.player, use.target
		if not is(scream, SCREAM) or player:quest(JOE) ~= 2 or not is_near(player) then
			return false
		end
		if not use.item:remove(1) or not scream:remove(1) then
			return
		end
		player:set_quest(QUESTLINE, 3)
		player:set_quest(JOE, 3)
		player:message("You unpetrify a banshee's scream near the evil crystal, your ears protected by wax. Thus the baleful artefact is destroyed.")
		local evil = places.find(EVIL, crystal)
		if evil then
			world.effect(crystal, "poff")
			tools.change_for(BACK_AFTER, evil, SHATTERED)
		end
	end,
})
