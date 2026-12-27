monster("Grand Master Oberon", {
	description = "Grand Master Oberon",
	health = 60000, experience = 20000, speed = 115,
	outfit = { look = 1072, head = 21, body = 96, legs = 21, feet = 105, addons = 1 },
	corpse = 28625,
	reward_boss = true,

	boss = { number = 1576, rank = "archfoe" },

	prefers = { nearest = 100 },
	steady = 70,
	events = { "killingLibrary" },

	loot = {
		{ 3115, chance = 30 }, -- bone
		{ "brass shield", chance = 30 },
		{ 28853, chance = 25 }, -- spatial warp almanac
		{ "viking helmet", chance = 23 },
		{ "falcon battleaxe", chance = 0.5 },
		{ "falcon longsword", chance = 0.5 },
		{ "falcon mace", chance = 0.5 },
		{ "grant of arms", chance = 0.5 },
		{ "falcon bow", chance = 0.35 },
		{ 28714, chance = 0.35 }, -- falcon circlet
		{ "falcon coif", chance = 0.35 },
		{ "falcon rod", chance = 0.35 },
		{ "falcon wand", chance = 0.35 },
		{ "falcon sai", chance = 0.3 },
		{ "falcon shield", chance = 0.2 },
		{ "falcon greaves", chance = 0.2 },
		{ "falcon plate", chance = 0.2 },
	},

	resists = { physical = 10, holy = -20, death = 50 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1400 } },
		{ element = "holy", damage = { 800, 1200 }, every = 3, chance = 40, length = 8, effect = "holy area" },
		{ element = "earth", damage = { 500, 1000 }, every = 4.25, chance = 35, radius = 5, effect = "hit area" },
		{ element = "death", damage = { 500, 1000 }, every = 5, chance = 37, range = 7, effect = "death area", missile = "sudden death" },
	},

	armor = 82, defense = 60,
	defenses = {
		{ hastens = { by = 0.18, lasts = 4 }, every = 1, chance = 10, effect = "poff" },
	},

	on_spawn = function(monster, spawnPosition)
		monster:setStorageValue(GrandMasterOberonConfig.Storage.Asking, 1)
		monster:setStorageValue(GrandMasterOberonConfig.Storage.Life, 1)
	end,

	on_think = function(monster, interval)
		if monster:getStorageValue(GrandMasterOberonConfig.Storage.Life) <= GrandMasterOberonConfig.AmountLife then
			local percentageHealth = (monster:getHealth() * 100) / monster:getMaxHealth()
			if percentageHealth <= 20 then
				SendOberonAsking(monster)
			end
		end
	end,

	on_say = function(monster, creature, type, message)
		if type ~= TALKTYPE_SAY then
			return false
		end
		local exhaust = GrandMasterOberonConfig.Storage.Exhaust
		if creature:isPlayer() and monster:getStorageValue(exhaust) <= os.time() then
			message = message:lower()

			monster:setStorageValue(exhaust, os.time() + 1)
			local asking_storage = monster:getStorageValue(GrandMasterOberonConfig.Storage.Asking)
			local oberonMessagesTable = GrandMasterOberonResponses[asking_storage]

			if oberonMessagesTable then
				if message == oberonMessagesTable.msg:lower() or message == oberonMessagesTable.msg2:lower() then
					monster:say("GRRRAAANNGH!", TALKTYPE_MONSTER_SAY)
					monster:unregisterEvent("OberonImmunity")
				else
					monster:say("HAHAHAHA!", TALKTYPE_MONSTER_SAY)
				end
			end
		end
	end,
})
