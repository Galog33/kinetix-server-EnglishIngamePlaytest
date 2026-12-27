-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spells for who lives in a house. The client does not list them, so they have
-- no number. How to write one: scripts/spells/README.md.

local function house_spell(name, words, given)
	given.id, given.words, given.group = false, words, "support"
	given.vocations, given.level, given.mana = { "druid", "knight", "monk", "paladin", "sorcerer" }, 8, 0
	given.cooldown, given.aim = 2, "self"
	spell(name, given)
end

local function edits(list)
	return {
		cast = function(cast)
			if not cast.player:edit_house_list(list) then
				return cast:refuse("Sorry, not possible.")
			end
		end,
	}
end

house_spell("House Guest List", "aleta sio", edits("guests"))
house_spell("House Subowner List", "aleta som", edits("subowners"))
house_spell("House Door List", "aleta grav", edits("door"))

-- Without a name, or with its own, the player itself goes out.
house_spell("House Kick", "alana sio", {
	text = true,
	cast = function(cast)
		local player = cast.player
		local other = world.player_named(cast.text or "") or player
		local from, done = player:position(), nil
		if other:name() == player:name() then
			done = player:leave_house()
			if done then
				world.effect(from, "poff")
				world.effect(player:position(), "teleport")
			end
		else
			done = player:kick_from_house(other)
		end
		if not done then
			return cast:refuse("Sorry, not possible.")
		end
	end,
})
