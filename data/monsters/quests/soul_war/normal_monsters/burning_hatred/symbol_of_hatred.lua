local intervalBetweenExecutions = 3000

monster("Symbol of Hatred", {
	health = 14000, experience = 0, speed = 0,
	outfit = { item = 11427 },
	race = "undead",
	corpse = 33792,
	mana = 100,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	immune = { "paralysis" },

	armor = 55, defense = 55,

	on_think = function(monsterCallback, interval)
		monsterCallback:onThinkGoshnarTormentCounter(interval, 30, intervalBetweenExecutions, SoulWarQuest.levers.goshnarsHatred.boss.position, "Goshnar's Hatred")
	end,
})
