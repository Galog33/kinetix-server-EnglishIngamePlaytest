-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Feroxa, once a month under Grimvale. As the moon comes out of the clouds the
-- temple changes, and once it is whole the way to her opens for those who helped
-- the people of the island.
--
-- She fights as a woman until half of her health is gone, then as a werewolf
-- that only silvered traps and drained life can hurt, then as one that everything
-- hurts, and at last in a weak form. The last two leave something each.
-- ASSUMED(15.40): the forms, the day and the damage of the traps were told by
-- players (TibiaWiki); the times and the words come from Canary.
local places, grimvale = include("quests/places"), include("quests/grimvale")
local at = world.position
local MINUTE, HOUR = 60, 3600

local DAY, WITHIN = 13, 12 * HOUR -- the day of the month, and how long she may take
local STAYS = 2 * HOUR -- for how long she can be fought

local TEMPLE = world.region({ areas = { { 33415, 31522, 33445, 31554, 11 } } })
local ARENA = world.region({ areas = { { 33360, 31510, 33420, 31570, 11 } } })
local GATE, LAIR, HER_PLACE = at(33430, 31537, 11), at(33419, 31539, 10), at(33380, 31537, 11)
local PORTAL, VORTEX = 1949, 22761
local MOONS = "world/world_changes/full_moon/"

local HALF_IMMUNE, WEREWOLF, WEAK = "Feroxa2", "Feroxa5", { "Feroxa3", "Feroxa4" }

local fight -- the boss as she is now, her form and the traps, while it goes on

------------------------------------------------------------------- the traps

local CLOSED_TRAP, OPEN_TRAP, TRAP_HURTS = 22074, 22059, 1000

on.use({
	type = CLOSED_TRAP,
	run = function(use)
		local player, place = use.player, use.item:position()
		if use.item:carrier() or not place then
			player:message("Use it on the ground to set the trap.")
		elseif not ARENA:contains(place) then
			player:message("You may use it in the Feroxa's room.")
		elseif use.item:become(OPEN_TRAP) then
			world.effect(place, "poff")
			player:message("The silvered trap has been set and cannot be removed from its current position.")
			if fight then
				fight.traps[#fight.traps + 1] = use.item
			end
		end
	end,
})

on.step_in({
	type = OPEN_TRAP,
	run = function(step)
		if fight and step.creature == fight.boss then
			step.item:remove()
			if fight.form == HALF_IMMUNE then
				fight.boss:wound({ element = "life drain", from = TRAP_HURTS, effect = "blood" })
			end
		end
	end,
})

------------------------------------------------------------------- the fight

local function finish()
	if not fight then
		return
	end
	cancel(fight.timer)
	for _, trap in ipairs(fight.traps) do
		if trap:exists() then
			trap:remove()
		end
	end
	fight = nil
	places.take(VORTEX, GATE)
	-- The portal comes back, and only that.
	world.lay_map(MOONS .. "final.otbm", { area = { GATE.x, GATE.y, GATE.x, GATE.y } })
end

local function watch()
	local boss = fight and fight.boss
	if not boss then
		return
	elseif boss:exists() and boss:health() > 0 then
		local into = fight.form == "Feroxa" and HALF_IMMUNE or fight.form == HALF_IMMUNE and WEREWOLF
		if into and boss:health() <= boss:max_health() / 2 then
			world.effect(boss:position(), "poff")
			boss:become(into)
			fight.form = into
		end
	end
	after(500, watch)
end

local function begin()
	local boss = world.monster("Feroxa", HER_PLACE)
	if not boss then
		log.warn("Feroxa found no place in her lair")
		return
	end
	fight = { boss = boss, form = "Feroxa", traps = {} }
	fight.timer = after(STAYS * 1000, function()
		if fight and fight.boss and fight.boss:exists() then
			world.effect(fight.boss:position(), "poff")
			fight.boss:vanish()
		end
		finish()
	end)
	watch()
end

on.death({
	monster = WEREWOLF,
	run = function(event)
		local form, place = WEAK[math.random(#WEAK)], event.position
		local ours = fight
		if ours then
			ours.boss = nil
		end
		after(1000, function()
			local boss = world.monster(form, place)
			if fight and fight == ours then
				fight.boss, fight.form = boss, form
			end
		end)
	end,
})

on.death({ monster = WEAK, run = finish })

---------------------------------------------------------------- the full moon

local function open_the_way()
	if fight then
		return
	end
	places.take(PORTAL, GATE)
	places.put(VORTEX, GATE)
	begin()
	for _, player in ipairs(TEMPLE:players()) do
		if grimvale.is_contender(player) then
			player:teleport(LAIR)
			grimvale.break_moon(player)
			player:message("You are the contenders. This is your only chance to break the Curse of The Full Moon. Make it count!")
		end
	end
end

on.step_in({
	position = GATE,
	run = function(step)
		local player = step.creature
		if not player:is_player() or not places.find(VORTEX, GATE) then
			return
		elseif not grimvale.is_contender(player) then
			player:teleport(step.from)
			player:message("Only who helped the people of Grimvale may pass.") -- ASSUMED(15.40): the words
			return
		end
		player:teleport(LAIR)
		world.effect(LAIR, "teleport")
		grimvale.break_moon(player)
	end,
})

-- From the first cloud to the open way: { seconds, what happens }.
local NIGHT = {
	{ 0, function()
		world.announce("Grimvale drowns in werecreatures as the full moon reaches its apex and ancient evil returns.")
	end },
	{ 30 * MINUTE, function()
		world.lay_map(MOONS .. "middle.otbm")
		world.announce("Half of the current full moon is visible now, there are still a lot of clouds in front of it.")
	end },
	{ 60 * MINUTE, function()
		world.lay_map(MOONS .. "final.otbm")
		world.announce("The full moon is completely exposed: Feroxa awaits!")
	end },
	{ 75 * MINUTE, open_the_way },
}

local ON_DAY, COMES_AT = "feroxa.day", "feroxa.comes_at"
local is_set = false

-- The moment is drawn once and kept, so that a restart neither brings her
-- twice nor keeps her from coming.
on.every(MINUTE, function()
	local now = date("*t")
	if now.day ~= DAY then
		is_set = false
		return
	elseif is_set then
		return
	end
	is_set = true
	local today = now.year * 10000 + now.month * 100 + now.day
	if world.data(ON_DAY) ~= today then
		world.set_data(ON_DAY, today)
		world.set_data(COMES_AT, time() + math.random(0, WITHIN))
	end
	local comes_in = world.data(COMES_AT) - time()
	if comes_in >= 0 then
		for _, part in ipairs(NIGHT) do
			after((comes_in + part[1]) * 1000, part[2])
		end
	end
end)
