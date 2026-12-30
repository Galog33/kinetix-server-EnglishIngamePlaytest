-- At about 3/4, 1/2 and 1/4 of the health he calls five creatures. The players are powerless until all of them die; if one
-- is still alive after 15 seconds, everybody gets the Intense Hex for one minute and he recovers.
-- ASSUMED(15.40): the mix of the five creatures, the size of the arena and how much he heals.
local PHASES = { 75, 50, 25 }
local MINIONS = { "Cheeky Sugar Cube", "Mint Drop", "Truffle Worker" }
local MINION_COUNT = 5
local MINION_TIME = 15 * 1000
local ARENA_RANGE = 10
local FAIL_HEAL_PERCENT = 10

local powerless = Condition(CONDITION_POWERLESS)
powerless:setParameter(CONDITION_PARAM_TICKS, MINION_TIME)

local intenseHex = Condition(CONDITION_INTENSEHEX)
intenseHex:setParameter(CONDITION_PARAM_BUFF_HEALINGRECEIVED, 50)
intenseHex:setParameter(CONDITION_PARAM_BUFF_DAMAGEDEALT, 50)
intenseHex:setParameter(CONDITION_PARAM_TICKS, 60 * 1000)

local fights = {}

local function startPhase(boss, fight)
	fight.phase = fight.phase + 1
	fight.elapsed = 0
	fight.minions = {}
	fight.players = {}
	for _ = 1, MINION_COUNT do
		local position = boss:getPosition()
		position.x = position.x + math.random(-3, 3)
		position.y = position.y + math.random(-3, 3)
		position = boss:getClosestFreePosition(position, 2, true)
		if position.x == 0 then
			position = boss:getPosition()
		end
		local minion = Game.createMonster(MINIONS[math.random(#MINIONS)], position, true, true)
		if minion then
			fight.minions[#fight.minions + 1] = minion:getId()
		end
	end
	for _, player in ipairs(Game.getSpectators(boss:getPosition(), false, true, ARENA_RANGE, ARENA_RANGE, ARENA_RANGE, ARENA_RANGE)) do
		if player:addCondition(powerless) then
			fight.players[#fight.players + 1] = player:getId()
		end
	end
end

local function endPhase(fight)
	for _, id in ipairs(fight.minions) do
		local minion = Creature(id)
		if minion then
			minion:remove()
		end
	end
	for _, id in ipairs(fight.players) do
		local player = Player(id)
		if player then
			player:removeCondition(CONDITION_POWERLESS)
		end
	end
	fight.minions = nil
end

monster("Sugar Daddy", {
	description = "Sugar Daddy",
	health = 9500, experience = 15550, speed = 250,
	outfit = { look = 1764, addons = 2 },
	corpse = 48416,
	reward_boss = true,

	boss = { number = 2562, rank = "bane" },

	retarget = { every = 2, chance = 20 },
	steady = 98,

	says = {
		"SUGAR!!!",
		"Sweet vengeance!",
		"Let me have a bite!",
		"YOU HAVE BAD BREATH, TAKE A MINT!!!",
		"I LOOOOOOVE CHOCOLATE TRUFFLES!!!",
		"Yummy!",
	},

	loot = {
		{ "small sapphire" },
		{ "gold coin", count = 95 },
		{ "platinum coin", count = 11 },
		{ 3039, chance = 94.465 }, -- red gem
		{ 48249, chance = 54.465 }, -- milk chocolate coin
		{ 48250, chance = 46.555 }, -- dark chocolate coin
		{ "wafer paper flower", chance = 33.5 },
		{ "lime tart", chance = 23 },
		{ "beijinho", chance = 15.8 },
		{ 48252, chance = 15.3 }, -- beijinho
		{ 45642, chance = 14.65 }, -- brigadeiro
		{ 48254, chance = 11.655 }, -- churro heart
		{ 45642, chance = 7.65 }, -- ring of temptation
		{ "white gem", chance = 5.6 },
		{ 48256, chance = 2.367 }, -- pastry dragon
		{ 45641, chance = 2.3 }, -- candy necklace
		{ 45644, chance = 1.009 }, -- candy-coated quiver
		{ 48114, chance = 1 }, -- peppermint backpack
		{ 45643, chance = 0.555 }, -- biscuit barrier
		{ 45639, chance = 0.555 }, -- cocoa grimoire
		{ 45640, chance = 0.555 }, -- creamy grimoire
	},

	resists = { energy = 25, earth = 20, fire = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 }, chance = 20 },
		{ element = "death", damage = { 300, 500 }, chance = 20, range = 6, effect = "death area" },
		{ element = "energy", damage = { 200, 300 }, chance = 18, radius = 12, effect = "pixie explosion" },
		{ element = "earth", damage = { 250, 410 }, chance = 18, radius = 12, effect = "hearts" },
	},

	armor = 55, defense = 65,
	defenses = {
		{ heals = { 400, 1500 }, every = 3, chance = 25, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
	},

	on_think = function(boss, interval)
		local id = boss:getId()
		local fight = fights[id]
		if not fight then
			fight = { phase = 0 }
			fights[id] = fight
		end

		if not fight.minions then
			local threshold = PHASES[fight.phase + 1]
			if threshold and boss:getHealth() * 100 <= boss:getMaxHealth() * threshold then
				startPhase(boss, fight)
			end
			return
		end

		local alive = false
		for _, minionId in ipairs(fight.minions) do
			if Creature(minionId) then
				alive = true
				break
			end
		end
		fight.elapsed = fight.elapsed + interval
		if not alive then
			endPhase(fight)
		elseif fight.elapsed >= MINION_TIME then
			local players = fight.players
			endPhase(fight)
			for _, playerId in ipairs(players) do
				local player = Player(playerId)
				if player and player:getPosition():getDistance(boss:getPosition()) <= ARENA_RANGE then
					player:addCondition(intenseHex)
					player:getPosition():sendMagicEffect(CONST_ME_STUN)
				end
			end
			boss:addHealth(math.floor(boss:getMaxHealth() * FAIL_HEAL_PERCENT / 100))
			boss:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		end
	end,

	on_remove = function(boss)
		local fight = fights[boss:getId()]
		if fight then
			if fight.minions then
				endPhase(fight)
			end
			fights[boss:getId()] = nil
		end
	end,
})
