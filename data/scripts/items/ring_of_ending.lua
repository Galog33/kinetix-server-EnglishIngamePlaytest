-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The string of mending on the broken ring of ending, while it is worn. For a
-- minute and a half the ring is unstable; then it is whole again, or it kills
-- who wears it. Taking it off in time gives both parts back.
local STRING, BROKEN, UNSTABLE, WHOLE = 20208, 12737, 20209, 20182
local SURVIVES = 50 -- times in a hundred
local RING = 9 -- the place on the body

-- When, in seconds, with what effect and words.
local stages = {
	{ 1, "poff", "The ring feels quite heavy now. Nothing else happens." },
	{ 10, "green magic", "The ring grows heavier still, but some strength flows into you." },
	{ 20, "yellow fireworks", "You are full of energy, and the ring closes tighter around your finger." },
	{ 30, "blood", "The ring cuts into your flesh, while a fire seems to burn within you." },
	{ 40, "energy hit", "Your blood runs down the ring and vanishes in it. You feel mighty." },
	{ 50, "energy area", "Sparks jump from the ring. You can hardly hold still any more." },
	{ 60, "death area", "Your strength begins to fade. Something in the ring is feeding on it." },
	{ 70, "death area", "The world around you grows dark and all sounds are far away." },
	{ 80, "death area", "Only a thread still holds you here. This is the end, or almost." },
	{ 90 },
}

-- Back to what it was made of.
local function separate(player, ring)
	if ring:exists() and ring:type() == UNSTABLE and ring:become(BROKEN) then
		player:hand(STRING)
	end
end

local function finish(player, ring)
	local at = player:position()
	if math.random(100) <= SURVIVES then
		if ring:become(WHOLE) then
			world.effect(at, "green magic")
			player:message("The ring closes. It feels cool now. With the ring restored, you have returned.")
		end
	elseif ring:remove() then
		world.effect(at, "explosion hit")
		player:message("A bright explosion bursts from inside the ring. You die.")
		player:hurt(player:health() + player:mana())
	end
end

local function pass(player, ring, number)
	local stage = stages[number]
	after((stage[1] - (number > 1 and stages[number - 1][1] or 0)) * 1000, function()
		if not player:exists() or not ring:exists() or ring:type() ~= UNSTABLE then
			return
		elseif player:worn(RING) ~= ring then
			return separate(player, ring)
		elseif not stages[number + 1] then
			return finish(player, ring)
		end
		world.effect(player:position(), stage[2])
		player:message(stage[3])
		pass(player, ring, number + 1)
	end)
end

on.use({
	type = STRING,
	run = function(use)
		local player, ring = use.player, use.target
		if not ring or not ring:is_item() or ring:type() ~= BROKEN then
			return false
		elseif player:worn(RING) ~= ring then
			return player:refuse("You have to wear the ring.")
		elseif not use.item:remove(1) or not ring:become(UNSTABLE) then
			return
		end
		player:message("The smooth string of mending coils around your whole arm as if it was to devour it.")
		pass(player, ring, 1)
	end,
})

on.taken_off({
	type = UNSTABLE,
	run = function(event)
		after(1, function()
			if event.player:exists() then
				separate(event.player, event.item)
			end
		end)
	end,
})

-- Who left the game in the middle of it starts again.
on.login(function(player)
	local ring = player:worn(RING)
	if ring and ring:type() == UNSTABLE then
		separate(player, ring)
	end
end)
