Dawnport = {
	skillsLimit = {
		[VOCATION.ID.NONE] = {},
		[VOCATION.ID.SORCERER] = {
			[SKILL_MAGLEVEL] = 20,
		},
		[VOCATION.ID.DRUID] = {
			[SKILL_MAGLEVEL] = 20,
		},
		[VOCATION.ID.PALADIN] = {
			[SKILL_MAGLEVEL] = 9,
		},
		[VOCATION.ID.KNIGHT] = {
			[SKILL_MAGLEVEL] = 4,
		},
	},
}

-- Checks if the skill growth is limited for a dawnport player
-- Used in onAdvance to notify and in onGainSkillTries to limit
function isSkillGrowthLimited(player, skillId)
	local town = player:getTown()
	-- Check that resides on dawnport
	if town and town:getId() == TOWNS_LIST.DAWNPORT then
		local vocationId = player:getVocation():getId()
		local skillsLimit = Dawnport.skillsLimit[vocationId]
		-- Check if there is set a skillId limit
		if skillsLimit and skillsLimit[skillId] then
			-- Get current skillId level
			local skillLevel
			if skillId == SKILL_MAGLEVEL then
				skillLevel = player:getBaseMagicLevel()
			else
				skillLevel = player:getSkillLevel(skillId)
			end
			-- Check skillId limit
			if skillLevel >= skillsLimit[skillId] then
				return true
			end
		end
	end
	return false
end
