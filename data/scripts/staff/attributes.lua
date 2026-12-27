-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- "/attr what, value" corrects what is in front of you: an item, or a creature.
local TEXT, NUMBER = "text", "number"
local MOST = 2 ^ 31 - 1

local items = {
	action_id = NUMBER, unique_id = NUMBER, attack = NUMBER, defense = NUMBER, extra_defense = NUMBER, armor = NUMBER,
	charges = NUMBER, tier = NUMBER, name = TEXT, description = TEXT,
}

-- How each fact of a creature changes, and whether only players have it.
local creatures = {
	health = { run = function(it, value) return it:set_health(math.max(1, value)) end },
	speed = { run = function(it, value) return it:set_speed(math.min(value, 5000)) end },
	max_health = { run = function(it, value) return it:set_max_health(math.max(1, value)) end },
	mana = { player = true, run = function(it, value) return it:set_mana(value) end },
	max_mana = { player = true, run = function(it, value) return it:set_max_mana(value) end },
	stamina = { player = true, run = function(it, value) return it:set_stamina(math.min(value, 42 * 60)) end },
	vocation = { player = true, run = function(it, value) return value <= 10 and it:set_vocation(value) end },
	town = { player = true, run = function(it, value) return it:set_town(value) end },
}

local names = {}
for name in pairs(items) do
	names[#names + 1] = name
end
for name in pairs(creatures) do
	names[#names + 1] = name
end
table.sort(names)

on.say({
	words = "/attr",
	access = "god",
	about = "Changes something of the item or creature in front of you.",
	takes = { { "what", "choice", of = names }, { "value", "text", longest = 200 } },
	run = function(player, given)
		local at = player:position():ahead(player:direction())
		local tile = world.tile(at)
		local value = given.value
		if items[given.what] ~= TEXT then
			value = tonumber(value:match("^%d+$"))
			if not value or value > (items[given.what] and 65535 or MOST) then
				return player:refuse("The value must be a whole number.")
			end
		end
		local target, done
		if items[given.what] then
			target = tile and tile:top_item()
			done = target and target:set_fact(given.what, value)
		else
			local how = creatures[given.what]
			target = tile and tile:creatures()[1]
			if target and how.player and not target:is_player() then
				return player:refuse("Only players have that.")
			end
			done = target and how.run(target, value)
		end
		if not target then
			return player:refuse(items[given.what] and "There is no item there." or "There is nobody there.")
		elseif done == false then
			return player:refuse("That value cannot be there.")
		end
		world.effect(at, "green magic")
	end,
})
