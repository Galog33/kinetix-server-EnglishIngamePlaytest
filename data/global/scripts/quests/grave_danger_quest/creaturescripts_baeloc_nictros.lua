local nictrosPosition = Position(33427, 31428, 13)

local healthStates = {
	nictros85 = false,
	baeloc85 = false,
}

-- They talk for a while, and then Nictros comes down for the first battle
Game.onBossFight("Sir Nictros", function(nictros, _, _, zone)
	local baeloc = zone:getMonstersByName("Sir Baeloc")[1]
	if not baeloc then
		return
	end
	healthStates.nictros85, healthStates.baeloc85 = false, false
	baeloc:setMoveLocked(true)
	nictros:registerEvent("BossHealthCheck")
	baeloc:registerEvent("BossHealthCheck")

	-- Only for these two, and not for those of a fight that began meanwhile
	local nictrosId, baelocId = nictros:getId(), baeloc:getId()
	local function later(seconds, id, run)
		addEvent(function()
			local brother = Monster(id)
			if brother then
				run(brother)
			end
		end, seconds * 1000)
	end
	later(4, baelocId, function(brother)
		brother:say("Ah look my Brother! Challengers! After all this time finally a chance to prove our skills!")
	end)
	later(10, nictrosId, function(brother)
		brother:say("Indeed! It has been a while! As the elder one I request the right of the first battle!")
	end)
	later(16, baelocId, function(brother)
		brother:say("Oh, man! You always get the fun!")
	end)
	later(16, nictrosId, function(brother)
		brother:teleportTo(Position(33426, 31437, 13))
	end)
end)

-- Health Trigger Logic
local BossHealthCheck = CreatureEvent("BossHealthCheck")

function BossHealthCheck.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	if not creature or not creature:isMonster() then
		return primaryDamage, primaryType, secondaryDamage, secondaryType
	end

	local name = creature:getName()

	local function getHealthPercentage(creature)
		local health = creature:getHealth()
		local maxHealth = creature:getMaxHealth()
		return (health / maxHealth) * 100
	end

	local healthPercent = getHealthPercentage(creature)

	if name == "Sir Nictros" and not healthStates.nictros85 and healthPercent <= 85 then
		healthStates.nictros85 = true

		creature:say("I'll step back now. Let's see how you handle my brother!")
		creature:teleportTo(nictrosPosition)
		creature:setMoveLocked(true)

		-- Release Baeloc to fight
		local baeloc = Creature("Sir Baeloc")
		if baeloc then
			baeloc:teleportTo(Position(33426, 31435, 13))
			baeloc:setDirection(DIRECTION_SOUTH)
			baeloc:setMoveLocked(false)
			baeloc:say("My turn! Let me show you my skills!")
		end
	elseif name == "Sir Baeloc" and healthStates.nictros85 and not healthStates.baeloc85 and healthPercent <= 85 then
		healthStates.baeloc85 = true

		creature:say("Brother! I need your assistance!")

		-- Release Nictros to join the fight
		local nictros = Creature("Sir Nictros")
		if nictros then
			nictros:setMoveLocked(false)
			nictros:teleportTo(Position(33424, 31435, 13))
			nictros:say("Now we fight together, brother!")
		end
	end

	return primaryDamage, primaryType, secondaryDamage, secondaryType
end

BossHealthCheck:register()
