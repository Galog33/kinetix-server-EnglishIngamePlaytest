-- What the five fights before the World Devourer begin with
local state = GlobalStorage.HeartOfDestruction

-- The vortex of the room is closed, and what enters it is counted again.
local function closeVortex(position, actionId)
	local tile = Tile(position)
	local vortex = tile and tile:getItemById(23482)
	if vortex then
		vortex:transform(23483)
		vortex:setActionId(actionId)
	end
end

Game.onBossFight("Anomaly", function()
	Game.setStorageValue(state.ChargedAnomaly, 0)
	closeVortex(Position(32261, 31250, 14), 14324)
end)

Game.onBossFight("Eradicator", function()
	Game.setStorageValue(state.EradicatorReleaseT, -1)
	Game.setStorageValue(state.EradicatorWeak, -1)
	-- One that a fight before left would release this one too early.
	stopEvent(eradicatorEvent)
	eradicatorEvent = addEvent(function()
		Game.setStorageValue(state.EradicatorReleaseT, 1)
	end, 74000)
	closeVortex(Position(32318, 31284, 14), 14348)
end)

Game.onBossFight("Foreshock", function(_, players)
	Game.setStorageValue(state.ForeshockHealth, 105000)
	Game.setStorageValue(state.AftershockHealth, 105000)
	Game.setStorageValue(state.ForeshockStage, -1)
	Game.setStorageValue(state.AftershockStage, -1)
	for _, player in ipairs(players) do
		player:setBossCooldown("Realityquake", os.time() + configManager.getNumber(configKeys.BOSS_DEFAULT_TIME_TO_FIGHT_AGAIN))
	end
	closeVortex(Position(32199, 31248, 14), 14345)
end)

Game.onBossFight("Outburst", function()
	Game.setStorageValue(state.OutburstStage, 0)
	Game.setStorageValue(state.OutburstHealth, 290000)
	closeVortex(Position(32225, 31285, 14), 14350)
end)

Game.onBossFight("Rupture", function()
	Game.setStorageValue(state.RuptureResonanceStage, -1)
	Game.setStorageValue(state.RuptureResonanceActive, -1)
	closeVortex(Position(32326, 31250, 14), 14343)
end)
