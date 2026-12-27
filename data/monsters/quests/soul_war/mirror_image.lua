monster("Mirror Image", {
	health = 35000, experience = 27000, speed = 117,
	outfit = { look = 136, head = 76, body = 114, legs = 76, feet = 76 },
	pushes_creatures = false,

	retarget = false,
	distance = 4,
	events = { "MirrorImageTransform" },

	says = {
		"Delusional!",
		"I'll be your worst nightmare",
		"The mirrors can't contain the night.",
		"What a lovely reflection.",
	},

	resists = { physical = 1, fire = -1, ice = 1, holy = 1, death = -1 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 700 } },
		{ element = "ice", damage = { 800, 1100 }, chance = 20, range = 7, radius = 4, effect = "big clouds", missile = "ice", aim = "target" },
		{ element = "holy", damage = { 950, 1400 }, chance = 17, radius = 4, effect = "holy area" },
		{ element = "holy", damage = { 1080, 1350 }, chance = 20, range = 7, effect = "holy", missile = "holy" },
		{ "ice chain", damage = { 900, 1300 }, chance = 15, range = 7 },
	},

	defense = 75,

	on_attacked = function(monster, attackerPlayer)
		logger.info("Player {}, attacking monster {}", attackerPlayer:getName(), monster:getName())

		local apparitionType = ""

		local sameVocationProbability = 70 -- 70% chance for create monster of first player attack vocation
		if attackerPlayer:isDruid() then
			apparitionType = "Druid's Apparition"
		elseif attackerPlayer:isKnight() then
			apparitionType = "Knight's Apparition"
		elseif attackerPlayer:isPaladin() then
			apparitionType = "Paladin's Apparition"
		elseif attackerPlayer:isSorcerer() then
			apparitionType = "Sorcerer's Apparition"
		elseif attackerPlayer:isMonk() then
			apparitionType = "Monk's Apparition"
		end

		if math.random(100) > sameVocationProbability then
			repeat
				local randomIndex = math.random(#SoulWarQuest.apparitionNames)
				if SoulWarQuest.apparitionNames[randomIndex] ~= apparitionType then
					apparitionType = SoulWarQuest.apparitionNames[randomIndex]
					break
				end
			until false
		end

		Game.createMonster(apparitionType, monster:getPosition(), true, true)
		monster:remove()
	end,
})
