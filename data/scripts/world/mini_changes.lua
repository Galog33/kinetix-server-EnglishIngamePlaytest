-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Mini world changes of monsters: the camps of the nomads, the spider nest, the stampede of the
-- elephants and who holds the caves of the poachers. What the board and the
-- criers tell, and the places, are those on TibiaWiki.
local mini_changes = include("mini_changes")
local gathering = include("events/gathering")
local hunts = include("quests/hunts")
local at = world.position

-- Those who were killed come back as long as the change is there.
local COME_BACK, fills = 5 * 60, {}

on.every(COME_BACK, function()
	for _, fill in ipairs(fills) do
		fill()
	end
end)

--------------------------------------------------------------------- the nomads

-- ASSUMED(15.40): where exactly each stands. The chest is good for one time
-- each day that a camp is there.
local CHEST, FUR_BAG = 2472, 7343
local TREASURES = 3
local nomads = {
	board = "Nomads travel the eternal sands of Ankrahmun's desert. There must be a camp somewhere.",
	cry = "Hear ye! Hear ye! Ankrahmun's desert is the nomads' land. Find their camp in the golden sand, and a treasure may be close at hand!",
}
local camps = {
	{ name = "Shadow Tomb", at = at(33298, 32777, 7), people = { ["Nomad Blue"] = 5, Dog = 1 }, treasure = { { 3578, 50 } } }, -- fish
	{ name = "Tarpit Tomb", at = at(33231, 32740, 7), people = { ["Nomad Blue"] = 4 } },
	{
		name = "Ancient Ruins", at = at(33201, 32617, 7), people = { ["Nomad Female"] = 4 },
		bag = { { 3032, 3 }, { 3027, 1 }, { 9057, 1 }, { 3054, 1 } }, -- small emeralds, black pearl, small topaz, silver amulet
	},
	{ name = "Northeast of the Ruins", at = at(33236, 32570, 7), people = { ["Nomad Blue"] = 3 }, treasure = { { 3582, 10 } } }, -- ham
}
for _, camp in ipairs(camps) do
	camp.board, camp.cry = nomads.board, nomads.cry
end

local open_camp, chest_at

on.use({
	type = CHEST,
	run = function(use)
		if not chest_at or use.item:position() ~= chest_at then
			return false
		end
		local player, wait = use.player, "nomads_chest"
		if player:wait_left(wait) > 0 then
			return player:message("The chest is empty.")
		end
		local given, reason
		if open_camp.bag then
			given, reason = player:give_filled(FUR_BAG, open_camp.bag)
		else
			given = player:give(open_camp.treasure[1][1], open_camp.treasure[1][2])
			reason = "You have no room for it."
		end
		if not given then
			return player:refuse(reason)
		end
		player:start_wait(wait, include("events/days").LONG)
		player:message("You have found a treasure of the nomads.")
		player:collect_toward("Chest Robber", open_camp.name, TREASURES)
	end,
})

mini_changes.add("nomads", {
	choices = camps,
	opens = function(camp)
		open_camp = camp
		if camp.treasure or camp.bag then
			local chest = world.create(CHEST, 1, camp.at)
			chest_at = chest and camp.at
		end
		local people = {}
		local function fill()
			for name, amount in pairs(camp.people) do
				people[name] = gathering.left(people[name] or {})
				for _, one in ipairs(gathering.monsters(name, camp.at, amount - #people[name], 4)) do
					table.insert(people[name], one)
				end
			end
		end
		fill()
		fills[#fills + 1] = fill
	end,
})

------------------------------------------------------------------- the stampede

local ELEPHANTS, RUN_AT = 16, at(32856, 32673, 7)

mini_changes.add("stampede", {
	choices = { {
		name = "Tiquanda",
		board = "Stampede! The Ape God has stirred up Tiquanda's elephants again!",
		cry = "Hear ye! Hear ye! Tiquanda's elephants are terrified, the Ape God's footsteps are a scary sight. So hunt for their tusks while they are filled with fright!",
	} },
	opens = function()
		local herd = {}
		local function fill()
			herd = gathering.left(herd)
			for _, one in ipairs(gathering.monsters("Terrified Elephant", RUN_AT, ELEPHANTS - #herd, 14)) do
				herd[#herd + 1] = one
			end
		end
		fill()
		fills[#fills + 1] = fill
	end,
})

on.death({
	monster = "Terrified Elephant",
	run = function(event)
		local killer = event.worst or event.killer
		killer = killer and (killer:master() or killer)
		if killer and killer:is_player() then
			killer:count_toward("Trail of the Ape God", 5)
		end
	end,
})

------------------------------------------------------- the caves of the poachers

-- ASSUMED(15.40): that it is drawn each day; the deeds of players weigh in it.
local caves = world.region({ areas = { { 32760, 31890, 32815, 31995, 8, 11 } } })
local wolves = { ["gloom wolf"] = true, ["ghost wolf"] = true }

mini_changes.add("poacher_caves", {
	choices = {
		{
			name = "Game", who = { "Wolf", "Bear", "Boar", "War Wolf" },
			board = "The wild animals north of the Green Claw Swamp clearly dominate the area. But poachers come here to hunt them.",
			cry = "Wild animals roam beneath the loam of the Orc Lands. The hunters need some helping hands!",
		},
		{
			name = "Poachers", who = { "Poacher", "Hunter", "Poacher", "Wolf" },
			board = "Poachers are ravaging the wildlife north of the Green Claw Swamp. But the animals seem to fight back!",
			cry = "Poachers roam beneath the loam of the Orc Lands. The animals need vengeful pals!",
		},
		{
			name = "Gloomy",
			board = "Poachers have slaughtered nearly all wild animals north of the Green Claw Swamp. But vengeful spirits show up there now!",
			cry = "Ghostly animals roam beneath the loam of the Orc Lands. Poaching is stunted, hunters are hunted!",
		},
	},
	opens = function(choice)
		local place = 0
		caves:change_births(function(name)
			if choice.who and wolves[name] then
				place = place + 1
				return choice.who[place % #choice.who + 1]
			end
		end)
	end,
})

------------------------------------------------------------- the nest of spiders

-- Mamma Longlegs, three times at most for each player.
-- ASSUMED(15.40): how many spiders there are and that she is back with them.
local NEST, NEST_REACH, MAMMA, TIMES = at(32750, 32105, 7), 2, "Mamma Longlegs", 3
local MAMMA_KILLS = "world.spider_nest.kills"
local nest = world.region({ areas = { {
	NEST.x - NEST_REACH, NEST.y - NEST_REACH, NEST.x + NEST_REACH, NEST.y + NEST_REACH, NEST.z,
} } })
local mamma

mini_changes.add("spider_nest", {
	choices = { {
		name = "Venore",
		board = "A whole nest of spiders needs to be exterminated as Mamma Longlegs is on the loose.",
		cry = "Hear ye! Hear ye! Mamma Longlegs will not rest while she guards her cosy nest. Exterminate its kin in there to finally get rid of her.",
	} },
	opens = function()
		local kin = {}
		local function fill()
			kin = gathering.left(kin)
			for _, one in ipairs(gathering.monsters("Poison Spider", NEST, 6 - #kin, 7)) do
				kin[#kin + 1] = one
			end
			if not (mamma and mamma:exists() and mamma:health() > 0) then
				mamma = world.monster(MAMMA, NEST)
			end
		end
		fill()
		fills[#fills + 1] = fill
	end,
})

hunts.each({
	monster = MAMMA,
	run = function(player)
		local kills = math.min(TIMES, (player:data(MAMMA_KILLS) or 0) + 1)
		player:set_data(MAMMA_KILLS, kills)
		if kills == TIMES then
			player:achieve("Nestling")
		end
	end,
})

nest:on_enter(function(creature)
	if mini_changes.now("spider_nest") and creature:is_player() and (creature:data(MAMMA_KILLS) or 0) >= TIMES then
		creature:message("You have cleansed this nest already.")
		creature:teleport(NEST:offset(NEST_REACH + 2, 0))
	end
end)
