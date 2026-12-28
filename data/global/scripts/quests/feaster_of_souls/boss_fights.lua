-- The Unwelcome and Brother Worm, who comes 20 seconds after it, have one life
Game.onBossFight("The Unwelcome", function(theUnwelcome)
	local id = os.time()
	theUnwelcome:beginSharedLife(id)
	theUnwelcome:registerEvent("SharedLife")
	local unwelcomeId = theUnwelcome:getId()
	addEvent(function()
		if not Monster(unwelcomeId) then
			return
		end
		local brotherWorm = Game.createMonster("Brother Worm", Position(33705, 31539, 14))
		if brotherWorm then
			brotherWorm:beginSharedLife(id)
			brotherWorm:registerEvent("SharedLife")
			brotherWorm:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		end
	end, 20000)
end)
