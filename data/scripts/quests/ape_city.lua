-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Ape City.
local tools, quests, places = include("tools/common"), include("tools/quests"), include("quests/places")
local passages = include("quests/passages")
local at = world.position

local APES = "U7_6.TheApeCity."
local QUESTLINE = APES .. "Questline"

-- Mission 4: the writing on a wall that no one reads twice the same.
on.step_in({
	position = at(33305, 32861, 13),
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		if player:quest(QUESTLINE) == 7 and player:quest(APES .. "ParchmentDecyphering") ~= 1 then
			player:set_quest(APES .. "ParchmentDecyphering", 1)
		end
		player:say("!-! -O- I_I (/( --I Morgathla")
	end,
})

-- Mission 7: three casks of the lizards' temple are broken.
local BLAST, SPARKS = 5, 15
local CASK, REMAINS, BACK_AFTER = 4848, 3134, 3 * 60
local CASKS, ENOUGH = APES .. "Casks", 3

quests.want("crowbar", {
	action_id = 40041,
	run = function(use, cask, tile)
		local broken = use.player:quest(CASKS)
		if cask:type() ~= CASK or broken >= ENOUGH then
			return false
		end
		local at = tile.position
		if tools.change_for(BACK_AFTER, cask, REMAINS) then
			use.player:set_quest(CASKS, broken + 1)
			world.effect(at, BLAST)
			after(BACK_AFTER * 1000, function()
				world.effect(at, SPARKS)
			end)
		end
	end,
})

-- Mission 9: the deepest catacomb. Breaking the four large amphoras opens the
-- way for five minutes, and the statue of the snake god is what waits there.
local SNAKE_DESTROYER, AMPHORA, SHARDS, STATUE, HEADLESS = 4835, 4995, 4996, 4850, 4851
local statue, DESTROYED = at(32858, 32526, 11), APES .. "SnakeDestroyer"
local BROKEN_AT, OPEN_FOR = APES .. "TheLargeAmphorasCooldown", 5 * 60
local amphoras = {
	{ at(32792, 32527, 10), APES .. "TheLargeAmphoras1" },
	{ at(32823, 32525, 10), APES .. "TheLargeAmphoras2" },
	{ at(32876, 32584, 10), APES .. "TheLargeAmphoras3" },
	{ at(32744, 32586, 10), APES .. "TheLargeAmphoras4" },
}

local function broke_all(player)
	for _, amphora in ipairs(amphoras) do
		if player:quest(amphora[2]) < 1 then
			return false
		end
	end
	return true
end

on.use({
	type = SNAKE_DESTROYER,
	run = function(use)
		local player, target = use.player, use.target
		if not target or not target:is_item() then
			return false
		end
		if use.at == statue and target:type() == STATUE then
			if player:quest(QUESTLINE) ~= 17 or player:quest(DESTROYED) == 1 or not use.item:remove(1) then
				return false
			end
			player:set_quest(DESTROYED, 1)
			target:become(HEADLESS)
			world.effect(use.at, "poff")
			return
		end
		for _, amphora in ipairs(amphoras) do
			if use.at == amphora[1] and target:type() == AMPHORA and player:quest(amphora[2]) < 1 then
				player:set_quest(amphora[2], 1)
				target:become(SHARDS)
				world.effect(use.at, "poff")
				if broke_all(player) then
					player:set_quest(BROKEN_AT, time())
				end
				return
			end
		end
		return false
	end,
})

passages.open({
	position = at(32839, 32533, 9),
	to = at(32749, 32536, 10),
	may = function(player)
		return player:quest(QUESTLINE) >= 17, "You don't have access to this area."
	end,
})

passages.open({
	position = at(32854, 32544, 10),
	to = at(32885, 32632, 11),
	may = function(player)
		local broken_at = player:quest(BROKEN_AT)
		if broken_at > 0 and time() - broken_at > OPEN_FOR then
			for _, amphora in ipairs(amphoras) do
				player:set_quest(amphora[2], 0)
			end
			player:set_quest(BROKEN_AT, 0)
		end
		return broke_all(player), "You need to break all 4 large amphoras to use this teleporter."
	end,
})

-- Six levers around the catacombs free the one at the gate. The lever inside
-- always works.
local levers, BACK_IN = {
	at(32891, 32590, 11), at(32843, 32649, 11), at(32808, 32613, 11),
	at(32775, 32583, 11), at(32756, 32494, 11), at(32799, 32556, 11),
}, 10 * 60
local GATE, gate, GATE_OPEN_FOR = 1563, at(32864, 32556, 11), 10
local outside, inside = at(32862, 32557, 11), at(32862, 32555, 11)

on.use({
	position = levers,
	run = function(use)
		if use.item:type() ~= places.LEVER then
			use.player:say("It doesn't move.")
		else
			tools.change_for(BACK_IN, use.item, places.PULLED)
		end
	end,
})

on.use({
	position = { outside, inside },
	run = function(use)
		local lever = use.item
		for _, other in ipairs(lever:position() == outside and levers or {}) do
			if not places.find(places.PULLED, other) then
				use.player:say("It doesn't move.")
				return
			end
		end
		if not places.take(GATE, gate) then
			use.player:say("The lever won't budge")
			return
		end
		world.effect(gate, "red magic")
		lever:become(lever:type() == places.LEVER and places.PULLED or places.LEVER)
		after(GATE_OPEN_FOR * 1000, function()
			places.clear(gate, gate:offset(0, 1))
			places.put(GATE, gate)
		end)
	end,
})
