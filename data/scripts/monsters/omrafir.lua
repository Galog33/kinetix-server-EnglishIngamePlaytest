-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Omrafir, as players tell on TibiaWiki: from half of his health on, once one
-- of his flames was killed he bursts into nine hellfire fighters, and comes
-- back in the middle of the room when all of them fell. Up to three times.
-- ASSUMED(15.40): he comes back with the health he had, and what he says.
local at = world.position

local FIGHTER, FIGHTERS = "Hellfire Fighter", 9
local BURSTS, BELOW = 3, 0.5
local MIDDLE = at(33587, 32378, 12)
local LASTS = 4 * 3600 -- as long as his raid
local room = world.region({ areas = { { 33581, 32370, 33597, 32387, 12 } } })

local fights = {} -- by the number of the Omrafir of now

local follow

local function comes_back(fight)
	local boss = world.monster("Omrafir", MIDDLE)
	if not boss then
		return
	end
	boss:set_health(fight.health)
	-- Whoever hurt him before is still rewarded.
	for _, wound in ipairs(fight.wounds) do
		if wound.by:exists() then
			boss:credit(wound.by, wound.damage)
		end
	end
	follow(boss, fight)
	boss:say("OMRAFIR REFORMS HIMSELF WITH NEW STRENGTH!")
	world.effect(MIDDLE, "fire attack")
end

local function burst(boss, fight)
	fights[boss:number()] = nil
	fight.bursts, fight.flames_fell = fight.bursts + 1, false
	fight.health, fight.wounds = boss:health(), boss:wounds()
	boss:say("OMRAFIR EXPLODES INTO FLAMES!")
	world.effect(boss:position(), "fire attack")
	local flames = boss:summons()
	boss:vanish()
	for _, flame in ipairs(flames) do
		if flame:exists() then
			flame:vanish()
		end
	end

	local left = {}
	fight.fighters = left
	for _, place in ipairs(room:places(FIGHTERS)) do
		local fighter = world.monster(FIGHTER, place)
		if fighter then
			local number = fighter:number()
			left[number] = fighter
			fighter:when("death", function()
				left[number] = nil
				if not next(left) and not fight.over then
					after(0, comes_back, fight)
				end
			end)
		end
	end
	if not next(left) then
		after(0, comes_back, fight)
	end
end

local function look_at(boss)
	local fight = fights[boss:number()]
	if fight and fight.flames_fell and fight.bursts < BURSTS and boss:health() > 0
		and boss:health() <= boss:max_health() * BELOW then
		burst(boss, fight)
	end
end

function follow(boss, fight)
	fights[boss:number()], fight.boss = fight, boss
	boss:when("hurt", function(event)
		if fight.flames_fell and event.damage > 0 then
			after(0, function()
				if boss:exists() then
					look_at(boss)
				end
			end)
		end
	end)
	boss:when("death", function(event)
		fights[event.creature:number()] = nil
	end)
end

on.born({
	monster = "Omrafir",
	run = function(boss)
		-- What stays of a fight that nobody ended goes with the raid.
		local fight = { bursts = 0, flames_fell = false }
		follow(boss, fight)
		after(LASTS * 1000, function()
			fight.over = true
			if fight.boss:exists() and fights[fight.boss:number()] == fight then
				fights[fight.boss:number()] = nil
				fight.boss:vanish()
			end
			for _, fighter in pairs(fight.fighters or {}) do
				if fighter:exists() then
					fighter:vanish()
				end
			end
		end)
	end,
})

on.death({
	monster = "Flame of Omrafir",
	run = function(event)
		local boss = event.creature:master()
		local fight = boss and fights[boss:number()]
		if fight then
			fight.flames_fell = true
			after(0, function()
				if boss:exists() then
					look_at(boss)
				end
			end)
		end
	end,
})
