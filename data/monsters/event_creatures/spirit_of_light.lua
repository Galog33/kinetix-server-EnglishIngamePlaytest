-- Spirit of Light: wanders around the cities on the day after The Lightbearer was won and heals everybody near it.
-- Nothing can hurt it. It looks like a wisp (wiki).
-- a small mass healing, up to 50 hitpoints
local INTERVAL, RADIUS, HEALING = 2000, 3, 50
local waited = {}

monster("Spirit of Light", {
	health = 100, experience = 0, speed = 81,
	outfit = { look = 294 },
	race = "undead",
	light = { level = 4, color = 215 },
	attackable = false, hostile = false, pushes_items = false, pushes_creatures = false,

	prefers = { nearest = 100 },

	immune = { "paralysis", "outfit", "invisibility", "bleeding" },

	on_think = function(monster, interval)
		local id = monster:getId()
		waited[id] = (waited[id] or 0) + interval
		if waited[id] < INTERVAL then
			return
		end
		waited[id] = 0
		local position = monster:getPosition()
		local hurt = false
		for _, player in ipairs(Game.getSpectators(position, false, true, RADIUS, RADIUS, RADIUS, RADIUS)) do
			if player:getHealth() < player:getMaxHealth() then
				player:addHealth(math.random(HEALING))
				hurt = true
			end
		end
		if hurt then
			position:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		end
	end,

	on_remove = function(monster)
		waited[monster:getId()] = nil
	end,
})
