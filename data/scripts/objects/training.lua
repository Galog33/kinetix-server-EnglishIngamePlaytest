-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Exercise weapons, used on a dummy inside a protection zone.
local COOLDOWN = 30 -- seconds, from the start. ASSUMED(15.40): told by players
local PACE = 2000 -- milliseconds between hits
local MANA = 600 -- that each charge of a wand or rod is worth

-- What a charge is worth against a hit in a fight. ASSUMED(15.40): counted by
-- players (tibiaplan.com); the weapons they need for each level agree with it.
local tries = { fist = 7.2, club = 7.2, sword = 7.2, axe = 7.2, distance = 4.32, shielding = 14.4 }

local weapons = {
	{ skill = "fist", types = { 50292, 50293, 50294, 50295 } },
	{ skill = "sword", types = { 28540, 28552, 35279, 35285 } },
	{ skill = "axe", types = { 28541, 28553, 35280, 35286 } },
	{ skill = "club", types = { 28542, 28554, 35281, 35287 } },
	{ skill = "shielding", types = { 44064, 44065, 44066, 44067 } },
	{ skill = "distance", types = { 28543, 28555, 35282, 35288 }, missile = "simple arrow" },
	{ skill = "magic", types = { 28544, 28556, 35283, 35289 }, missile = "small ice" }, -- rods
	{ skill = "magic", types = { 28545, 28557, 35284, 35290 }, missile = "fire" }, -- wands
}

-- Those who train, by name: { player, weapon, dummy, at, kind, rest }.
local training = {}
local dummies = world.dummies() -- by type, 100 for the common one

local function stop(name, text, kind_of_text)
	local own = training[name]
	training[name] = nil
	if own and own.player:exists() then
		own.player:set_training(false)
		if text then
			own.player:message(text, kind_of_text or "failure")
		end
	end
end

local function teach(own)
	local rate = dummies[own.dummy:type()] / 100
	if own.kind.skill == "magic" then
		return own.player:train("magic", math.floor(MANA * rate))
	end
	-- What does not make a whole try counts for the next hits.
	local earned = tries[own.kind.skill] * rate + own.rest
	local whole = math.floor(earned + 1e-6)
	own.rest = earned - whole
	own.player:train(own.kind.skill, whole)
end

local function hit(name, own)
	-- Another training may have begun meanwhile.
	if training[name] ~= own then
		return
	end
	local player, weapon = own.player, own.weapon
	if not player:exists() then
		return stop(name)
	elseif not own.dummy:exists() or own.dummy:position() ~= own.at then
		return stop(name, "Someone has moved the dummy, the training has stopped.")
	elseif not player:is_training() then
		return stop(name, "You have stopped training.")
	elseif not world.tile(player:position()):is_protected() then
		return stop(name, "You are no longer in a protection zone, the training has stopped.")
	elseif not weapon:exists() or weapon:carrier() ~= player then
		return stop(name, "You need the training weapon in the backpack, the training has stopped.")
	end
	local left = weapon:wear_out()
	player:note_training()
	teach(own)
	world.effect(own.at, "hit area")
	if own.kind.missile then
		world.missile(player:position(), own.at, own.kind.missile)
	end
	if left == 0 then
		return stop(name, "Your training weapon has disappeared.", "event")
	end
	local pace = PACE / setting("rateExerciseTrainingSpeed")
	after(math.max(1, math.floor(world.event_bonus("fast_exercise") and pace / 2 or pace)), hit, name, own)
end

local function count_at(place)
	local count = 0
	for _, own in pairs(training) do
		if own.at == place and own.player:exists() and own.player:is_training() then
			count = count + 1
		end
	end
	return count
end

local function start(use, weapon_kind)
	local player, dummy = use.player, use.target
	if not dummy or not dummy:is_item() or (dummies[dummy:type()] or 0) == 0 then
		return false
	end
	local name, here, there = player:name(), player:position(), dummy:position()
	-- What it did since then, such as using this, ended the last training.
	if training[name] and not player:is_training() then
		stop(name)
	end
	if training[name] then
		return player:refuse("You are already training!")
	elseif not weapon_kind.missile and (here:distance(there) or 2) > 1 then
		return player:refuse("Get closer to the dummy.")
	elseif not world.tile(here):is_protected() then
		return player:refuse("You need to be in a protection zone.")
	end
	local house = world.tile(there):house()
	if house and world.tile(here):house() ~= house then
		return player:message("You must be inside the house to use this dummy.")
	elseif house and count_at(there) >= setting("maxAllowedOnADummy") then
		return player:refuse("That exercise dummy is busy.")
	elseif player:wait_left("training-exhaustion") > 0 then
		return player:refuse(("This exercise dummy can only be used after a %d seconds cooldown."):format(COOLDOWN))
	end
	local own = { player = player, weapon = use.item, dummy = dummy, at = there, kind = weapon_kind, rest = 0 }
	training[name] = own
	player:set_training(true)
	player:start_wait("training-exhaustion", COOLDOWN)
	player:message("You have started training on an exercise dummy.")
	after(0, hit, name, own)
end

for _, weapon_kind in ipairs(weapons) do
	on.use({
		type = weapon_kind.types,
		far = weapon_kind.missile ~= nil,
		run = function(use)
			return start(use, weapon_kind)
		end,
	})
end
