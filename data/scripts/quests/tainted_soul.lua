-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Tainted Souls: fresh star herb makes a talisman out of an antler, and holy
-- water a sacred one. It frees the souls of the caves in the Green Claw Swamp;
-- who freed a hundred may go to the witch that tainted them.
-- ASSUMED(15.40): what is told as a soul is freed, where the flame leads
-- exactly, and that Ekatrix is there as someone comes who may fight her.
local passages = include("quests/passages")
local at = world.position

local STAR_HERB, ANTLERS, TALISMAN = 3736, 10297, 22008

on.use({
	type = STAR_HERB,
	run = function(use)
		local antlers = use.target
		if not antlers or not antlers:is_item() or antlers:type() ~= ANTLERS or not use.item:remove(1) then
			return false
		end
		antlers:become(TALISMAN)
		use.player:message("You entwine the antler with fresh star herb.")
		world.effect(use.player:position(), "green magic")
	end,
})

local SACRED, SOULS, REDEEMED_FOR = 22009, 100, 30 -- seconds
local FREED, WITCH_WAIT, WITCH_AGAIN = "quests.tainted_souls", "ekatrix", 20 * 3600
local being_freed = {}

on.use({
	type = SACRED,
	run = function(use)
		local soul, player = use.target, use.player
		if not soul or soul:is_item() or soul:is_player() or soul:name():lower() ~= "tainted soul" then
			return false
		end
		for other in pairs(being_freed) do
			if other == soul then
				return
			end
		end
		local place = soul:position()
		being_freed[soul] = true
		-- One more turn to kill the tainted one.
		after(2000, function()
			being_freed[soul] = nil
			if soul:exists() and soul:health() > 0 then
				soul:vanish()
			end
		end)
		local redeemed = world.monster("Redeemed Soul", place)
		if redeemed then
			after(REDEEMED_FOR * 1000, function()
				if redeemed:exists() and redeemed:health() > 0 then
					world.effect(redeemed:position(), "poff")
					redeemed:vanish()
				end
			end)
		end
		world.effect(place, "holy area")
		local freed = math.min((player:data(FREED) or 0) + 1, SOULS)
		player:set_data(FREED, freed)
		player:message(freed < SOULS and ("You have freed %d of %d souls."):format(freed, SOULS)
			or "You have freed enough souls to face the witch who tainted them.")
	end,
})

local LAIR, WITCH_AT = at(32704, 31819, 12), at(32704, 31814, 12)
local ekatrix

passages.open({
	position = at(32708, 31859, 11),
	to = LAIR,
	may = function(player)
		if (player:data(FREED) or 0) < SOULS then
			return false, ("You have to free %d souls before you may enter."):format(SOULS)
		elseif player:wait_left(WITCH_WAIT) > 0 then
			return false, "You have to wait before you can face Ekatrix again."
		end
		return true
	end,
	passed = function(player)
		player:set_data(FREED, nil)
		player:start_wait(WITCH_WAIT, WITCH_AGAIN)
		if not (ekatrix and ekatrix:exists() and ekatrix:health() > 0) then
			ekatrix = world.monster("Ekatrix", WITCH_AT)
		end
	end,
})
passages.open({ position = at(32699, 31820, 12), to = at(32709, 31861, 11) })
