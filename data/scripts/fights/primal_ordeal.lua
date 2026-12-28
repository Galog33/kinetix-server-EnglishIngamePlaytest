-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Primal Menace, of the Primal Ordeal. The Magma Bubble has a file of its
-- own.
--
-- Beasts come in packs, and one that lives for twenty seconds becomes a
-- Fungosaurus; so does a primal pod nobody steps on. The less health is left
-- to the boss and the higher the hazard, the more often they come.
local at = world.position

local BEAST_LIVES, WARNED = 20, 3 -- seconds
-- ASSUMED(15.40): how many and how often are as in Canary.
local BEASTS = { first = 10, every = 30, amount = 4, grows = 1.05, most = 6 }
local PODS = { first = 20, every = 30, amount = 2, grows = 1.1, most = 4 }
local SOONER_BY_TENTH, SOONER_BY_HAZARD = 0.98, 0.985
local PACK = {
	"Emerald Tortoise", "Gore Horn", "Gorerilla", "Headpecker", "Hulking Prehemoth", "Mantosaurus", "Nighthunter",
	"Noxious Ripptor", "Sabretooth", "Stalking Stalk", "Sulphider",
}

-- The lowest of the team, for all of the fight.
local function hazard_of(team)
	local lowest
	for _, player in ipairs(team) do
		local level = player:hazard_level()
		if level > 0 and (not lowest or level < lowest) then
			lowest = level
		end
	end
	return lowest or 0
end

local function bring_beast(room, place)
	local beast = room:bring(PACK[math.random(#PACK)] .. " (Primal)", place)
	room:later(BEAST_LIVES, function()
		if beast and beast:exists() and beast:health() > 0 then
			local where = beast:position()
			beast:vanish()
			room:bring("Fungosaurus", where)
		end
	end)
end

-- What comes does so again and again, for as long as the boss stands.
local function keeps_coming(room, what, hazard, run)
	local boss = room.fight.boss
	local function come()
		if room.fight.won or not boss:exists() then
			return
		end
		local amount = math.floor(what.amount * what.grows ^ hazard + math.random() - 0.5)
		for _, place in ipairs(room.region:places(math.min(amount, what.most))) do
			for second = 0, WARNED - 1 do
				room:later(second, function() world.effect(place, "teleport") end)
			end
			room:later(WARNED, function()
				if not room.fight.won then
					run(place)
				end
			end)
		end
		local tenths = math.floor((1 - boss:health() / boss:max_health()) * 10)
		room:later(what.every * SOONER_BY_TENTH ^ tenths * SOONER_BY_HAZARD ^ hazard, come)
	end
	room:later(what.first, come)
end

world.boss_room({
	boss = "The Primal Menace", at = at(33558, 32759, 15),
	lever = at(33547, 32752, 14),
	places = world.between(at(33548, 32752, 14), at(33552, 32752, 14)),
	arrives = at(33565, 32758, 15),
	area = { 33547, 32749, 33570, 32769, 15 }, exit = at(33520, 32871, 15),
	level = 500,
	began = function(room, _, team)
		local hazard = hazard_of(team)
		keeps_coming(room, BEASTS, hazard, function(place) bring_beast(room, place) end)
		keeps_coming(room, PODS, hazard, world.grow_pod)
	end,
	-- What it called goes with it; pods do not.
	fell = function(room)
		room:clear()
	end,
})
