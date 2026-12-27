local moveTimeCount = 0
local stop = false

monster("Soul Sphere", {
	health = 10000, experience = 0, speed = 0,
	outfit = { look = 979 },

	retarget = false,
	prefers = { nearest = 100 },

	resists = { energy = 100, ["life drain"] = 100, drown = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 500, 1000 } },
	},

	armor = 90, defense = 80, mitigation = 0.51,

	on_think = function(monster, interval)
		if stop then
			return
		end

		moveTimeCount = moveTimeCount + interval
		if moveTimeCount >= 3000 then
			local currentPos = monster:getPosition()
			local newPos = Position(currentPos.x - 1, currentPos.y, currentPos.z)

			local nextTile = Tile(newPos)
			if nextTile then
				for _, creatureId in pairs(nextTile:getCreatures()) do
					local tileMonster = Monster(creatureId)
					if tileMonster and tileMonster:getName() == "Goshnar's Greed" then
						tileMonster:setHealth(tileMonster:getMaxHealth())
						stop = true
						return
					end
				end
			end

			if not stop then
				monster:teleportTo(newPos, true)
				moveTimeCount = 0
			end
		end
	end,

	on_spawn = function(monster)
		moveTimeCount = 0
		stop = false
	end,
})
