-- Called by Sugar Daddy, only runs around and does not fight.
-- ASSUMED(15.40): the hit points (reports say that the second tick of a fire field kills it), the outfit and the resistances.
monster("Mint Drop", {
	health = 30, experience = 0, speed = 240,
	outfit = { look = 1754 },
	race = "undead",
	pushes_items = false, pushes_creatures = false,

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 30,

	immune = { "invisibility" },

	-- Now and then it shows up next to a player
	on_think = function(monster, interval)
		if math.random(100) > 15 then
			return
		end
		local players = Game.getSpectators(monster:getPosition(), false, true, 7, 7, 7, 7)
		if #players == 0 then
			return
		end
		local from = monster:getPosition()
		local position = monster:getClosestFreePosition(players[math.random(#players)]:getPosition(), 1, true)
		if position.x ~= 0 and monster:teleportTo(position) then
			from:sendMagicEffect(CONST_ME_POFF)
			monster:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		end
	end,
})
