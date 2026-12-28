local deathEvent = CreatureEvent("EnergizedRagingMageDeath")
function deathEvent.onDeath(creature)
	if Game.getStorageValue(673003) < 2000 then
		return true
	end

	local position = creature:getPosition()
	Game.createMonster("Raging Mage", position)

	-- Those far away hear it as well.
	for _, player in ipairs(Game.getSpectators(position, false, true, 35, 35, 71, 71)) do
		player:say("GNAAAAAHRRRG!! WHAT? WHAT DID YOU DO TO ME!! I... I feel the energies crawling away... from me... DIE!!!", TALKTYPE_MONSTER_SAY, false, player, position)
	end
	Game.setStorageValue(673003, 0)

	return true
end

deathEvent:register()
