-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Newhaven: the choice of the vocation, the way into the village and the door
-- to the ferry.
local newhaven, passages = include("newhaven"), include("quests/passages")
local at = world.position

local CHOICE = 2 -- the lesson that ends with the window of the vocations
local SHOWN_AFTER = 1000 -- milliseconds: the client hears no lesson before it is in the game
local QUIVER, SIMPLE_ARROW, ARROWS = 35562, 21470, 100
local HEALTH_POTION, MANA_POTION = 266, 268
local CLOTHES = { 3355, 3562, 3559, 3552 } -- leather helmet, coat, leather legs and boots

-- By vocation: what comes with it, and the lesson of how it fights.
-- ASSUMED(15.40): the clothes and how many potions. The weapons are those of
-- beginners that the shop of the island sells, as the official client tells,
-- to who lost them; those of the knight are the ones of Dawnport.
local vocations = {
	[1] = { lesson = 5, weapons = { 21348, 21400 }, health = 2, mana = 10 }, -- scorcher, spellbook of the novice
	[2] = { lesson = 6, weapons = { 21350, 21400 }, health = 2, mana = 10 }, -- chiller, spellbook of the novice
	[3] = { lesson = 4, weapons = { 3350, QUIVER }, health = 7, mana = 5 }, -- bow
	[4] = { lesson = 3, weapons = { 3267, 3412 }, health = 10, mana = 2 }, -- dagger, wooden shield
	[9] = { lesson = 11, weapons = { 50166 }, health = 7, mana = 5 }, -- light jo staff
}

-- Each goes where it is worn, and the rest goes into the backpack.
local function equip(player, chosen)
	local gear = {}
	for _, list in ipairs({ chosen.weapons, CLOTHES }) do
		for _, kind in ipairs(list) do
			gear[#gear + 1] = { kind, 1 }
		end
	end
	gear[#gear + 1] = { HEALTH_POTION, chosen.health }
	gear[#gear + 1] = { MANA_POTION, chosen.mana }
	for _, item in ipairs(gear) do
		local given, reason = player:give({ item })
		if not given then
			log.error(("%s did not get %d of its vocation: %s"):format(player:name(), item[1], tostring(reason)))
		end
	end
	local quiver = player:find(QUIVER)
	if quiver then
		quiver:put_inside(SIMPLE_ARROW, ARROWS)
	end
end

on.login(function(player)
	if player:town() ~= newhaven.TOWN then
		return
	end
	newhaven.limit_magic(player)
	after(SHOWN_AFTER, function()
		if player:exists() and newhaven.may_choose(player) then
			player:show_lesson(CHOICE)
		end
	end)
end)

-- The client may tell of a choice at any time: only the first one counts, and
-- only there.
on.choose_vocation(function(player, vocation)
	local chosen = vocations[vocation]
	if not chosen or not newhaven.may_choose(player) then
		return
	end
	player:retrain(vocation)
	newhaven.limit_magic(player)
	player:set_quest(newhaven.QUEST, 1)
	equip(player, chosen)
	world.effect(player:position(), "blue magic")
	player:show_lesson(chosen.lesson)
	player:save()
end)

-- The force field of the islet. ASSUMED(15.40): where it leads, the shore
-- right across the water.
passages.open({
	position = at(32538, 32514, 7),
	to = at(32544, 32514, 7),
	may = function(player)
		if player:vocation() == 0 then
			player:show_lesson(CHOICE)
			return false, "Choose your vocation first."
		end
		return true
	end,
})

-- The Gate of Expertise of the ferry house. It never stays open: each walks
-- through by itself.
for _, y in ipairs({ 32497, 32498 }) do
	local gate = at(32556, y, 7)
	on.use({
		position = gate,
		run = function(use)
			local player = use.player
			if player:level() < newhaven.LEAVES_AT then
				player:message("Only the worthy may pass.")
				return
			end
			local comes_from_inside = player:position().x < gate.x
			player:teleport(gate:offset(comes_from_inside and 1 or -1, 0))
		end,
	})
end

on.advance(function(event)
	local player = event.player
	if event.skill == "level" and player:town() == newhaven.TOWN
		and event.from < newhaven.LEAVES_AT and event.to >= newhaven.LEAVES_AT then
		player:show_new_shores()
	end
end)
