-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Fire-Feathered Serpent below Oramond. It dreams once a thousand of the
-- Seacrest Serpents are slain, and wakes at two thousand: then the renegade
-- quaras take the place of the others, until as many of them have fallen. Unlike
-- the other world changes, this one does not wait for the next day.
local changes = include("world_changes")
local gathering = include("events/gathering")

local DREAMS, WAKES, SLEEPS = 1000, 2000, 2000

local slain = changes.counter("sea_serpent.slain")
local renegades = changes.counter("sea_serpent.renegades")
local awake = changes.counter("sea_serpent.awake")

local grounds = world.region({ areas = { { 33330, 31590, 33640, 31890, 13, 15 } } })
local KINDS = { "Constrictor", "Hydromancer", "Mantassin", "Pincher", "Predator" }
local serpents = { ["sea serpent"] = true, ["young sea serpent"] = true, ["seacrest serpent"] = true }

local function apply()
	local renegade = awake.get() == 1
	grounds:change_births(function(name, nth)
		if not renegade then
			return nil
		elseif serpents[name] then
			return "Renegade Quara " .. KINDS[nth % #KINDS + 1]
		end
		local quara = name:match("^quara (%a+)$")
		return quara and "Renegade Quara " .. quara or nil
	end)
end

on.startup(apply)

on.death({
	monster = "Seacrest Serpent",
	run = function()
		if awake.get() == 1 then
			return
		end
		local count = slain.add()
		if count == DREAMS then
			gathering.announce("Sleeping beneath the Oramond sea, the Fire-Feathered Serpent twitches and dreams of calling its children back.")
		elseif count >= WAKES then
			slain.set(0)
			renegades.set(0)
			awake.set(1)
			gathering.announce("The Fire-Feathered Serpent has awoken! Renegade Quara attack the sunken lands of Oramond!")
			after(1000, apply)
		end
	end,
})

local renegade_names = {}
for index, kind in ipairs(KINDS) do
	renegade_names[index] = "Renegade Quara " .. kind
end

on.death({
	monster = renegade_names,
	run = function()
		if awake.get() == 1 and renegades.add() >= SLEEPS then
			renegades.set(0)
			awake.set(0)
			gathering.announce("The Fire-Feathered Serpent goes back to sleep, beseeched by the blood of the Renegade Quara.")
			after(1000, apply)
		end
	end,
})

changes.tell("Sea Serpent", function()
	if awake.get() == 1 then
		return "The Fire-Feathered Serpent is awake. Renegade Quara control the sunken regions of Oramond."
	elseif slain.get() >= DREAMS then
		return "The Fire-Feathered Serpent dreams and the earth is bleeding lava."
	end
	return "The Fire-Feathered Serpent is fast asleep."
end)
