-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What monsters heal themselves with.
-- How to write one: README.md in this folder.

-- Once in a while, when little health is left: { below = part of its health,
-- wait = seconds until it can again, after = seconds, health = { least, most } }.
local function last_breath(told)
	return function(cast)
		local caster = cast.caster
		if caster:health() >= caster:max_health() * told.below or not cast:ready(told.wait) then
			return false
		end
		if told.says then
			caster:say(told.says[1])
		end
		after(math.max(1, (told.after or 0) * 1000), function()
			if caster:exists() and caster:health() > 0 then
				caster:recover(math.random(told.health[1], told.health[2]))
				world.effect(caster:position(), "blue magic")
				if told.says then
					caster:say(told.says[2])
				end
			end
		end)
	end
end

monster_spell("glooth fairy healing", {
	cast = last_breath({ below = 0.1, wait = 30, after = 10, health = { 7500, 8000 } }),
})

monster_spell("lisa heal", {
	cast = last_breath({
		below = 0.07, wait = 6, after = 6, health = { 18000, 23000 },
		says = { "Lisa takes a final breath before she's healing up!", "Lisa healed up!" },
	}),
})

monster_spell("tyrn heal", { cast = last_breath({ below = 0.2, wait = 15 * 60, health = { 5000, 7500 } }) })

local FIRE = { 2118, 2119, 2120, 2123, 2124, 2125, 21465 }

monster_spell("omrafir healing 2", {
	cast = function(cast)
		local caster, tile = cast.caster, world.tile(cast.at)
		if caster:health() >= caster:max_health() then
			return false
		end
		for _, kind in ipairs(FIRE) do
			if tile and tile:item(kind) then
				caster:recover(math.random(7500, 9000))
				world.effect(cast.at, "blue magic")
				caster:say("Omrafir gains new strength from the fire")
				return
			end
		end
		return false
	end,
})

local BRAIN_HEAD = { x = 31954, y = 32325, z = 10 }

monster_spell("heal brain head", {
	cast = function(cast)
		local tile = world.tile(BRAIN_HEAD)
		if not tile then
			return false
		end
		world.missile(cast.at, BRAIN_HEAD, "holy")
		world.effect(BRAIN_HEAD, "blue magic")
		for _, creature in ipairs(tile:creatures()) do
			if creature:name():lower() == "brain head" then
				creature:recover(math.random(300, 500))
			end
		end
	end,
})

-- It devours one of its own.
local EATEN = { egg = "poison hit", ["spawn of the welter"] = "blood" }

monster_spell("the welter heal", {
	cast = function(cast)
		for _, other in ipairs(world.around(cast.at, 10)) do
			local effect = other:is_monster() and EATEN[other:name():lower()]
			if effect then
				world.effect(other:position(), effect)
				other:vanish()
				cast.caster:say("<the welter devours his spawn and heals himself>")
				cast.caster:recover(25000)
				world.effect(cast.at, "blue magic")
				return
			end
		end
		return false
	end,
})
