-- The Sandking vanishes and comes back; how often is counted from the start
Game.onBossFight("The Sandking", function(_, _, _, zone)
	Game.setStorageValue("sandking", 1)
	for _, sandking in ipairs(zone:getMonstersByName("The Sandking")) do
		sandking:registerEvent("SandkingThink")
	end
end)
