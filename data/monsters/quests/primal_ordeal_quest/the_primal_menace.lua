local thePrimalMenaceConfig = {
	Storage = {
		Initialized = 1,
		SpawnPos = 2,
		NextPodSpawn = 3,
		NextMonsterSpawn = 4,
		PrimalBeasts = 5, -- List of monsters and when they were created in order to turn them into fungosaurus {monster, created}
	},

	-- Spawn area
	SpawnRadius = 5,

	-- Monster spawn time
	MonsterConfig = {
		IntervalBase = 30,
		IntervalReductionPer10PercentHp = 0.98,
		IntervalReductionPerHazard = 0.985,

		CountBase = 4,
		CountVarianceRate = 0.5,
		CountGrowthPerHazard = 1.05,
		CountMax = 6,

		MonsterPool = {
			"Emerald Tortoise (Primal)",
			"Gore Horn (Primal)",
			"Gorerilla (Primal)",
			"Headpecker (Primal)",
			"Hulking Prehemoth (Primal)",
			"Mantosaurus (Primal)",
			"Nighthunter (Primal)",
			"Noxious Ripptor (Primal)",
			"Sabretooth (Primal)",
			"Stalking Stalk (Primal)",
			"Sulphider (Primal)",
		},
	},

	PodConfig = {
		IntervalBase = 30,
		IntervalReductionPer10PercentHp = 0.98,
		IntervalReductionPerHazard = 0.985,

		CountBase = 2,
		CountVarianceRate = 0.5,
		CountGrowthPerHazard = 1.1,
		CountMax = 4,
	},
}

local function initialize(monster)
	if monster:getStorageValue(thePrimalMenaceConfig.Storage.Initialized) == true then
		return
	end

	monster:setStorageValue(thePrimalMenaceConfig.Storage.SpawnPos, monster:getPosition())
	monster:setStorageValue(thePrimalMenaceConfig.Storage.NextPodSpawn, os.time() + 20)
	monster:setStorageValue(thePrimalMenaceConfig.Storage.NextMonsterSpawn, os.time() + 10)
	monster:setStorageValue(thePrimalMenaceConfig.Storage.PrimalBeasts, {})

	monster:setStorageValue(thePrimalMenaceConfig.Storage.Initialized, true)
end

local function getHazardPoints(monster)
	local hazard = Hazard.getByName("hazard.gnomprona-gardens")
	if not hazard then
		return 0
	end

	local _, hazardPoints = hazard:getHazardPlayerAndPoints(monster:getDamageMap())
	return hazardPoints
end

local function setNextTimeToSpawn(monster, spawnStorageValue, spawnConfig, hazardPoints)
	local intervalBase = spawnConfig.IntervalBase
	local intervalReductionPer10PercentHp = spawnConfig.IntervalReductionPer10PercentHp
	local intervalReductionPerHazard = spawnConfig.IntervalReductionPerHazard

	local maxHealth = monster:getMaxHealth()
	local currentHealth = monster:getHealth()
	local count10PercentHpMissing = math.floor((maxHealth - currentHealth) / maxHealth * 10)

	local interval = intervalBase * (intervalReductionPer10PercentHp ^ count10PercentHpMissing) * (intervalReductionPerHazard ^ hazardPoints)

	local nextTimeToSpawn = os.time() + interval
	monster:setStorageValue(spawnStorageValue, nextTimeToSpawn)
end

local function spawnCount(spawnConfig, hazardPoints)
	local countBase = spawnConfig.CountBase
	local countVarianceRate = spawnConfig.CountVarianceRate
	local countGrowthPerHazard = spawnConfig.CountGrowthPerHazard
	local countMax = spawnConfig.CountMax

	local directions = { -1, 1 }
	local variance = math.random() * countVarianceRate * directions[math.random(#directions)]
	local count = math.floor(countBase * (countGrowthPerHazard ^ hazardPoints) + variance)

	return math.min(count, countMax)
end

local function getSpawnPosition(monster)
	local attempts = 6
	local attempt = 0
	local spawnPosition = nil
	local radius = thePrimalMenaceConfig.SpawnRadius
	local centerPos = monster:getStorageValue(thePrimalMenaceConfig.Storage.SpawnPos)

	while not spawnPosition and attempt < attempts do
		local centerX = centerPos.x
		local centerY = centerPos.y

		local directions = { -1, 1 }
		local xCoord = centerX + math.ceil(math.random() * radius) * directions[math.random(#directions)]
		local yCoord = centerY + math.ceil(math.random() * radius) * directions[math.random(#directions)]

		local positionAttempt = Position(xCoord, yCoord, centerPos.z)
		local spawnTile = Tile(positionAttempt)
		if spawnTile and spawnTile:getCreatureCount() == 0 and not spawnTile:hasProperty(CONST_PROP_IMMOVABLEBLOCKSOLID) then
			spawnPosition = positionAttempt
		end
		attempt = attempt + 1
	end

	-- Fallback
	if not spawnPosition then
		spawnPosition = centerPos
	end

	return spawnPosition
end

local function spawnTimer(monsterId, spawnPosition, spawnCallback)
	local time_to_spawn = 3
	for i = 1, time_to_spawn do
		addEvent(function()
			spawnPosition:sendMagicEffect(CONST_ME_TELEPORT)
		end, i * 1000)
	end
	addEvent(function()
		spawnCallback(monsterId, spawnPosition)
	end, time_to_spawn * 1000)
end

local function spawnPod(monsterId, position)
	createPrimalPod(position)
end

local function spawnPods(monster, hazardPoints)
	local count = spawnCount(thePrimalMenaceConfig.PodConfig, hazardPoints)
	for i = 1, count do
		local spawnPosition = getSpawnPosition(monster)
		spawnTimer(monster:getId(), spawnPosition, spawnPod)
	end
end

local function handlePodSpawn(monster, hazardPoints)
	local nextSpawn = monster:getStorageValue(thePrimalMenaceConfig.Storage.NextPodSpawn)
	if nextSpawn - os.time() < 0 then
		spawnPods(monster, hazardPoints)

		setNextTimeToSpawn(monster, thePrimalMenaceConfig.Storage.NextPodSpawn, thePrimalMenaceConfig.PodConfig, hazardPoints)
	end
end

local function spawnMonster(monsterId, spawnPosition)
	local monster = Monster(monsterId)
	if not monster then
		return
	end

	local randomMonsterIndex = math.random(#thePrimalMenaceConfig.MonsterConfig.MonsterPool)
	local primalMonster = Game.createMonster(thePrimalMenaceConfig.MonsterConfig.MonsterPool[randomMonsterIndex], spawnPosition)
	if not primalMonster then
		logger.error("Cannot create primal monster {}", thePrimalMenaceConfig.MonsterConfig.MonsterPool[randomMonsterIndex])
		return
	end
	local primalBeastEntry = {
		MonsterId = primalMonster:getId(),
		Created = os.time(),
	}

	local primalBeasts = monster:getStorageValue(thePrimalMenaceConfig.Storage.PrimalBeasts)
	table.insert(primalBeasts, primalBeastEntry)
	monster:setStorageValue(thePrimalMenaceConfig.Storage.PrimalBeasts, primalBeasts)
end

local function spawnMonsters(monster, hazardPoints)
	local count = spawnCount(thePrimalMenaceConfig.MonsterConfig, hazardPoints)
	for i = 1, count do
		local spawnPosition = getSpawnPosition(monster)
		spawnTimer(monster:getId(), spawnPosition, spawnMonster)
	end
end

local function handleMonsterSpawn(monster, hazardPoints)
	local nextSpawn = monster:getStorageValue(thePrimalMenaceConfig.Storage.NextMonsterSpawn)
	if nextSpawn - os.time() < 0 then
		spawnMonsters(monster, hazardPoints)

		setNextTimeToSpawn(monster, thePrimalMenaceConfig.Storage.NextMonsterSpawn, thePrimalMenaceConfig.MonsterConfig, hazardPoints)
	end
end

local function handlePrimalBeasts(monster)
	local primalBeasts = monster:getStorageValue(thePrimalMenaceConfig.Storage.PrimalBeasts)
	local indexesToRemove = {}

	for index, beastData in pairs(primalBeasts) do
		local primalMonster = Monster(beastData.MonsterId)
		local created = beastData.Created
		if not primalMonster or not primalMonster:getHealth() or primalMonster:getHealth() == 0 then
			table.insert(indexesToRemove, index)
		elseif os.time() - created > 20 and primalMonster:getHealth() > 0 then
			local position = primalMonster:getPosition()
			primalMonster:remove()
			table.insert(indexesToRemove, index)
			if position then
				Game.createMonster("Fungosaurus", position)
			end
		end
	end

	for i = #indexesToRemove, 1, -1 do
		local indexToRemove = indexesToRemove[i]
		table.remove(primalBeasts, indexToRemove)
	end

	monster:setStorageValue(thePrimalMenaceConfig.Storage.PrimalBeasts, primalBeasts)
end

monster("The Primal Menace", {
	description = "The Primal Menace",
	health = 400000, experience = 0, speed = 180,
	outfit = { look = 1566 },
	corpse = 39530,
	reward_boss = true,

	retarget = { every = 2, chance = 10 },
	prefers = {},
	steady = 95,
	events = { "ThePrimalMenaceDeath", "ThePrimeOrdealBossDeath" },

	resists = { energy = -5, earth = 100, fire = 5, ice = 50, holy = 40 },
	immune = { "paralysis", "invisibility", "drunkenness" },

	attacks = {
		{ "melee", damage = { 0, 763 } },
		{ element = "earth", damage = { 1500, 2200 }, every = 4, chance = 25, length = 10, spread = 3, effect = "biting plant" },
		{ element = "fire", damage = { 700, 1000 }, every = 2.5, chance = 35, length = 10, spread = 3, effect = "burning" },
		{ "big death wave", damage = { 250, 300 }, every = 3.5, chance = 25 },
		{ element = "energy", damage = { 1200, 1300 }, every = 5, chance = 25, range = 4, effect = "energy hit" },
		{ element = "earth", damage = { 600, 1800 }, every = 2.7, chance = 35, range = 4, effect = "red fireworks", missile = "poison" },
	},

	armor = 100, defense = 80, mitigation = 3.72,

	-- Functions for the fight
	on_spawn = function(monster, spawnPosition)
		initialize(monster)
	end,

	on_think = function(monster, interval)
		if monster:getStorageValue(thePrimalMenaceConfig.Storage.Initialized) == -1 then
			initialize(monster)
		end

		local hazardPoints = getHazardPoints(monster)
		handleMonsterSpawn(monster, hazardPoints)
		handlePodSpawn(monster, hazardPoints)
		handlePrimalBeasts(monster)
	end,
})
