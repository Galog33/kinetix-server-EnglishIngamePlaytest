-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Thieves Guild Quest.
local places, quests = include("quests/places"), include("tools/quests")
local at = world.position

local GUILD = "U8_2.TheThievesGuildQuest."

-- Mission 3: the vines of the theatre, up and down.
for _, vine in ipairs({
	{ at(32337, 31814, 7), to = at(32336, 31813, 6) },
	{ at(32337, 31814, 6), to = at(32337, 31815, 7) },
}) do
	on.use({
		position = vine[1],
		run = function(use)
			local may, reason = use.player:may_go(vine.to)
			if may then
				use.player:teleport(vine.to)
			else
				use.player:refuse(reason)
				world.effect(use.player:position(), "poff")
			end
		end,
	})
end

-- Mission 5: looking like a dwarf.
local KIT, GEOMANCER, DISGUISED_FOR = 7865, 66, 5 * 60

on.use({
	type = KIT,
	run = function(use)
		if use.item:remove(1) then
			use.player:disguise_as(GEOMANCER, DISGUISED_FOR)
		end
	end,
})

-- Mission 6: the fish of Theodore Loveless. The key breaks on the way in, and
-- the door lets out who has it.
local FISH = GUILD .. "Mission06"
local KEY, door = 7934, at(32359, 32787, 6)

on.use({
	type = KEY,
	run = function(use)
		local player = use.player
		if use.at ~= door or player:quest(FISH) ~= 2 or not use.item:remove(1) then
			return false
		end
		player:say("In your haste you break the key while slipping in.")
		player:teleport(door:offset(0, 1))
	end,
})

on.use({
	position = door,
	run = function(use)
		if use.player:quest(FISH) == 3 then
			use.player:say("You slip through the door")
			use.player:teleport(door:offset(0, -1))
		else
			use.player:message("It is locked.")
		end
	end,
})

-- Mission 8: the forged note for the smugglers.
local FORGED, NOTE, STAYS_FOR, wall = 7873, 7872, 5 * 60, at(32598, 32381, 10)

on.use({
	type = FORGED,
	run = function(use)
		local player = use.player
		if use.at ~= wall or player:quest(GUILD .. "Mission08") ~= 1 or not use.item:remove(1) then
			return false
		end
		player:set_quest(GUILD .. "Mission08", 2)
		if not places.find(NOTE, wall) and places.put(NOTE, wall) then
			after(STAYS_FOR * 1000, function()
				places.take(NOTE, wall)
			end)
		end
	end,
})

-- Mission 2: the chest whose lock needs picking.
local CHEST, VASE, OPENS = 12503, 227, 30 -- times in a hundred

quests.want("lock pick", {
	action_id = CHEST,
	run = function(use)
		local player = use.player
		if player:quest(GUILD .. "Mission02") ~= 1 then
			return false
		elseif math.random(100) > OPENS then
			use.item:remove(1)
			player:message("Your lock pick broke.")
		elseif player:give(VASE) then
			player:set_quest(GUILD .. "Mission02", 2)
			player:message("Your lock pick opened this chest!")
		else
			player:refuse("You have no room for what is inside.")
		end
	end,
})
